#!/usr/bin/env bash
# Shared payload parsing for the hooks registered in settings.json.
# Fields are read from tool_input only: the raw payload also carries cwd and
# transcript_path, so matching against the whole payload matches the repo's own
# location on every single call.
set -u

# Blank out content/description so a written file body cannot spoof a key name.
_hook_strip_bulk() {
  tr -d '\n' | sed \
    -e 's/"content"[[:space:]]*:[[:space:]]*"\(\\.\|[^"\\]\)*"/"content":""/g' \
    -e 's/"description"[[:space:]]*:[[:space:]]*"\(\\.\|[^"\\]\)*"/"description":""/g'
}

_hook_unescape() { sed -e 's/\\"/"/g' -e 's/\\\\/\\/g'; }

# $1 = raw payload. Echoes tool_input.command, empty when absent.
hook_command() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$1" | jq -r '.tool_input.command // ""' 2>/dev/null && return
  fi
  printf '%s' "$1" | _hook_strip_bulk \
    | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(\(\\.\|[^"\\]\)*\)".*/\1/p' \
    | _hook_unescape
}

# $1 = raw payload. Echoes tool_input.file_path with backslashes normalized.
hook_file_path() {
  local fp
  if command -v jq >/dev/null 2>&1; then
    fp=$(printf '%s' "$1" | jq -r '.tool_input.file_path // ""' 2>/dev/null)
  else
    fp=$(printf '%s' "$1" | _hook_strip_bulk \
      | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\(\(\\.\|[^"\\]\)*\)".*/\1/p' \
      | _hook_unescape)
  fi
  printf '%s' "$fp" | tr '\\' '/' | sed 's#//#/#g'
}

hook_is_windows() {
  case "$(uname -s 2>/dev/null)" in
    MINGW*|MSYS*|CYGWIN*|Windows_NT) return 0 ;;
    *) return 1 ;;
  esac
}

# $1 = raw payload. Echoes the user prompt (UserPromptSubmit), empty when absent.
hook_prompt() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$1" | jq -r '.prompt // ""' 2>/dev/null && return
  fi
  printf '%s' "$1" | tr -d '\n' \
    | sed -n 's/.*"prompt"[[:space:]]*:[[:space:]]*"\(\(\\.\|[^"\\]\)*\)".*/\1/p' \
    | _hook_unescape
}
