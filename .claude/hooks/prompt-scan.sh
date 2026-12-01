#!/usr/bin/env bash
# UserPromptSubmit: stop prompts that contain credentials or financial/national identifiers
# before they are sent to the model. Exit 2 blocks the prompt and shows stderr to the user.
# Names and free text are NOT detected: see docs/data-protection.md section 4.
# Bypass for one session: export BUSINESS_OS_PROMPT_SCAN=off
set -u
[ "${BUSINESS_OS_PROMPT_SCAN:-on}" = "off" ] && exit 0
lib="$(dirname "$0")/_lib.sh"
# shellcheck source=_lib.sh
. "$lib" 2>/dev/null || exit 0

p=$(hook_prompt "$(cat)")
[ -n "$p" ] || exit 0

hit=""
# Private keys and common API key shapes
printf '%s' "$p" | grep -qE 'BEGIN [A-Z ]*PRIVATE KEY' && hit="$hit private-key"
printf '%s' "$p" | grep -qE '\b(sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{30,}|xox[abpr]-[A-Za-z0-9-]{10,})' && hit="$hit api-key"
# IBAN (country code, 2 check digits, 11-30 alphanumerics, spaces allowed)
printf '%s' "$p" | grep -qE '\b[A-Z]{2}[0-9]{2}( ?[A-Z0-9]{4}){2,7}( ?[A-Z0-9]{1,4})?\b' \
  && printf '%s' "$p" | grep -qE '\b(CH|LI|DE|AT|FR|IT|NL|BE|ES|GB|LU)[0-9]{2}' && hit="$hit iban"
# Payment card numbers (13-19 digits, optional spaces/dashes in groups of 4)
printf '%s' "$p" | grep -qE '\b[0-9]{4}([ -]?[0-9]{4}){2}[ -]?[0-9]{1,7}\b' && hit="$hit card-number"
# Swiss social security number (AHV/AVS) 756.XXXX.XXXX.XX
printf '%s' "$p" | grep -qE '\b756[. ]?[0-9]{4}[. ]?[0-9]{4}[. ]?[0-9]{2}\b' && hit="$hit ahv-number"

if [ -n "$hit" ]; then
  echo "BLOCKED by prompt-scan:${hit}. This prompt looks like it contains sensitive data that should not be sent to a cloud model." >&2
  echo "Remove or mask it and resend. Intentional? Run 'export BUSINESS_OS_PROMPT_SCAN=off' before starting Claude Code. Policy: docs/data-protection.md" >&2
  exit 2
fi
exit 0
