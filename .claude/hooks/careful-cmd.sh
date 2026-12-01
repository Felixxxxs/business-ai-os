#!/usr/bin/env bash
# PreToolUse (Bash): block dangerous commands. Exit 2 = block.
# Fails open when _lib.sh is unreachable: this is a safety net over commands the
# user already approves, and a fail-closed parse error locks the machine out of Bash.
set -u
lib="$(dirname "$0")/_lib.sh"
# shellcheck source=_lib.sh
. "$lib" 2>/dev/null || { echo "careful-cmd: cannot source $lib, guards skipped" >&2; exit 0; }

cmd=$(hook_command "$(cat)")
[ -n "$cmd" ] || exit 0

# Restricted material must never reach the model, not even via shell output.
# see docs/data-protection.md
if printf '%s' "$cmd" | grep -qE '(^|[/[:space:]"'"'"'])restricted/|\.restricted\.'; then
  echo "BLOCKED: this command touches restricted data (restricted/ or *.restricted.*), which must not reach the model. Ask the user to handle the file." >&2
  exit 2
fi

# main is shared by the whole team; a force push discards other people's commits.
if printf '%s' "$cmd" | grep -qE '\bpush\b.*(--force|--force-with-lease|(^| )-f($| ))'; then
  echo "BLOCKED: force push is not allowed in this repo. Reconcile with git pull --rebase." >&2
  exit 2
fi

if printf '%s' "$cmd" | grep -qE 'rm[[:space:]]+-[a-zA-Z]*r[a-zA-Z]*f|rm[[:space:]]+-[a-zA-Z]*f[a-zA-Z]*r|Remove-Item.*-Recurse'; then
  if ! printf '%s' "$cmd" | grep -qiE 'communication-drafts|scratchpad|/tmp/|/var/tmp/|AppData.{0,20}Temp|node_modules'; then
    echo "BLOCKED: recursive delete outside communication-drafts/scratchpad/temp. Delete specific files instead, or ask first." >&2
    exit 2
  fi
fi

if printf '%s' "$cmd" | grep -qE 'git[[:space:]]+(reset[[:space:]]+--hard|clean[[:space:]]+-[a-zA-Z]*f)'; then
  echo "BLOCKED: this discards uncommitted business data. Ask the user first." >&2
  exit 2
fi
exit 0
