#!/usr/bin/env bash
# Regression suite for the hooks in this directory. Run after any hook change:
#   bash .claude/hooks/test-hooks.sh
#
# Fixtures always carry a "cwd" field: omitting it hides payload-scoping bugs
# (a guard that matches the repo's own path blocks every call).
# CI runs it twice, with and without jq, because Windows Git Bash ships no jq.
set -u
cd "$(dirname "$0")/../.." || exit 1
HOOKS=".claude/hooks"

pass=0; fail=0
chk() { # $1=expected exit  $2=hook  $3=payload  $4=label
  printf '%s' "$3" | bash "$HOOKS/$2" >/dev/null 2>&1; got=$?
  if [ "$got" = "$1" ]; then pass=$((pass+1)); printf '  ok   exit=%s  %s\n' "$got" "$4"
  else fail=$((fail+1)); printf '  FAIL exit=%s want=%s  %s\n' "$got" "$1" "$4"; fi
}

CWD='"cwd":"'"$PWD"'",'
F='--force'   # assembled at runtime so this file can be run from a shell that guards on it

echo "=== careful-cmd.sh ==="
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"git push $F origin main\"}}"        "force push, flag first"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"git push origin main $F\"}}"        "force push, flag trailing"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"git push -f origin main\"}}"         "force push, -f"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"rm -rf /some/where\"}}"              "recursive delete, unscoped"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"git reset --hard HEAD~1\"}}"          "git reset --hard"
chk 0 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"rm -rf /tmp/scratch\"}}"             "recursive delete under /tmp"
chk 0 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"ls -la\"}}"                          "benign ls"
chk 0 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"git pull --rebase\"}}"               "git pull --rebase"
chk 0 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"ls\",\"description\":\"tidy up with rm -rf old junk\"}}" "description is not scanned"
chk 0 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"grep -rn foo .\"}}"                  "cwd in payload does not block"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"cat notes/people.restricted.csv\"}}" "reading a *.restricted.* file"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"head restricted/outbox/x.md\"}}"       "reading restricted/ folder"
chk 2 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"python3 -c 'open(\\\"leads/x/restricted/t.txt\\\").read()'\"}}" "restricted via python"
chk 0 careful-cmd.sh "{$CWD\"tool_input\":{\"command\":\"grep -rn unrestricted docs\"}}"         "word 'unrestricted' is fine"

echo "=== guard.sh ==="
chk 2 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"/x/.env\",\"content\":\"x\"}}"           "secret .env"
chk 2 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"/x/id.pem\",\"content\":\"x\"}}"         "secret .pem"
chk 0 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"/x/.env.example\",\"content\":\"x\"}}"   ".env.example is allowed"
chk 0 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"/tmp/ok.md\",\"content\":\"hello\"}}"    "benign write"
chk 0 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"/tmp/ok.md\",\"content\":\"sample {\\\"file_path\\\": \\\"/x/.env\\\"}\"}}" "decoy in content ignored"
tmpd=$(mktemp -d); mkdir -p "$tmpd/interactions"; touch "$tmpd/interactions/2026-01-01-call-x.md"
chk 2 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"$tmpd/interactions/2026-01-01-call-x.md\",\"content\":\"x\"}}" "existing interaction is immutable"
chk 0 guard.sh "{$CWD\"tool_input\":{\"file_path\":\"$tmpd/interactions/2026-01-02-call-y.md\",\"content\":\"x\"}}" "new interaction allowed"
rm -r "$tmpd"

echo "=== prompt-scan.sh ==="
chk 2 prompt-scan.sh "{$CWD\"prompt\":\"pay to CH93 0076 2011 6238 5295 7 please\"}"         "IBAN blocked"
chk 2 prompt-scan.sh "{$CWD\"prompt\":\"my card 4111 1111 1111 1111\"}"                       "card number blocked"
chk 2 prompt-scan.sh "{$CWD\"prompt\":\"AHV 756.1234.5678.97\"}"                              "AHV number blocked"
chk 2 prompt-scan.sh "{$CWD\"prompt\":\"use key sk-abcdefghijklmnopqrstuvwxyz123456\"}"       "API key blocked"
chk 0 prompt-scan.sh "{$CWD\"prompt\":\"draft a follow-up to Example Corp for 2026-10-21\"}"   "normal prompt passes"
chk 0 prompt-scan.sh "{$CWD\"prompt\":\"we have 1200 customers and CHF 25000 revenue\"}"      "plain numbers pass"

echo
echo "pass=$pass fail=$fail"
[ "$fail" = 0 ]
