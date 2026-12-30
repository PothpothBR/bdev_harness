#!/usr/bin/env bash
# PreToolUse hook of the dev harness. Blocks two things:
# reading of .env files or keys, and skipping the git hooks.
# A blocked call exits 2 with the rule on stderr, so Claude reads it and does not run the call.
set -u

if ! command -v jq >/dev/null 2>&1; then
  echo 'ERROR bloqueio: jq is not installed, so the dev harness cannot check this call. Install it (macOS: brew install jq).' >&2
  exit 2
fi

input=$(cat)
tool=$(printf '%s' "$input" | jq -r '.tool_name // empty')

block() {
  echo "ERROR bloqueio: $1 The dev harness blocks it (hooks/bloqueio.sh)." >&2
  exit 2
}

case "$tool" in
  Read)
    file=$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')
    name=$(basename "$file")
    case "$name" in
      .env.example) ;;
      .env*) block "Reading $name is not allowed: .env files hold secrets." ;;
      *.pem | *.key) block "Reading $name is not allowed: key files hold secrets." ;;
    esac
    ;;
  Bash)
    cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty')
    if printf '%s' "$cmd" | grep -Eq '(^|[;&|(`[:space:]])(cat|head|tail|less|grep|source)[[:space:]][^;&|]*\.env'; then
      block 'Reading .env files from the shell is not allowed: they hold secrets.'
    fi
    if printf '%s' "$cmd" | grep -Eq -- '--no-verify|git commit -n|LEFTHOOK=0|export LEFTHOOK'; then
      block 'Skipping the git hooks is not allowed.'
    fi
    ;;
esac

exit 0
