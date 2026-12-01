#!/usr/bin/env bash
# PreToolUse (Edit|Write): block secrets edits and overwrites of immutable files. Exit 2 = block.
set -u
lib="$(dirname "$0")/_lib.sh"
# shellcheck source=_lib.sh
. "$lib" 2>/dev/null || { echo "guard: cannot source $lib, checks skipped" >&2; exit 0; }

fp=$(hook_file_path "$(cat)")
[ -n "$fp" ] || exit 0
fpl=$(printf '%s' "$fp" | tr 'A-Z' 'a-z')

case "$fpl" in
  *.env.example) ;;
  *.env|*.env.*|*.pem|*.key)
    echo "BLOCKED: never edit secret/credential files ($fp)." >&2; exit 2 ;;
esac

# Immutable when the target already exists: interaction logs and briefing archives
if [ -f "$fp" ]; then
  case "$fpl" in
    */interactions/*)
      echo "BLOCKED: files in interactions/ are append-only. Create a NEW dated file (a correction is a new internal-note interaction), never edit an existing log." >&2; exit 2 ;;
    */weekly-briefing-log/*|*/monthly-briefing-log/*|*/coach/sessions/2*)
      echo "BLOCKED: archives and session logs are immutable. Write a new file instead." >&2; exit 2 ;;
  esac
fi
exit 0
