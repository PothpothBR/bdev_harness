#!/usr/bin/env bash
# SessionStart hook of the dev harness. Prints the opening instructions; Claude Code adds stdout to the
# session context. Nothing here writes to the project's repository.
set -u

input=$(cat)
source=$(printf '%s' "$input" | sed -n 's/.*"source"[[:space:]]*:[[:space:]]*"\([a-z]*\)".*/\1/p')

root="$HOME/.session_context"
plugin="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"

repo=""
branch=""
if common=$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null); then
  repo=$(basename "$(dirname "$common")")
  branch=$(git branch --show-current 2>/dev/null)
fi

if [ -n "$repo" ]; then
  profile="$root/_projetos/$repo.md"
  if [ -f "$profile" ]; then profile_state="exists"; else profile_state="missing"; fi
  facts="- Repository: $repo
- Branch: ${branch:-(detached)}
- Project profile: $profile ($profile_state)"
else
  profile="$root/_projetos/<repositório>.md"
  facts="- This session is not inside a git repository: ask the user which project the activity belongs to."
fi

if [ "$source" = "resume" ] || [ "$source" = "compact" ]; then
  cat <<EOF
# dev harness: opening (resumed session)

The activity folder found earlier in this conversation still applies. Reread its INDEX.md and the project
profile ($profile) before going on. Keep saving notes and decisions in the activity folder.
EOF
  exit 0
fi

cat <<EOF
# dev harness: opening

Do these steps before anything else in this session, in order. Write every message to the user in
Brazilian Portuguese. Nothing of the harness goes in the project's repository.

Facts found at session start:
$facts

1. **Activity.** Find the activity id in the user's first message or in the branch name; otherwise ask the
   user. Do not guess it.
2. **Activity folder.** Look for $root/*-<id>/ (any case). When it is missing, create
   $root/<assunto>-<id>/, with the subject in a few of the user's words, in kebab-case, and confirm the
   name with the user. When the activity has no id, ask the user how to name the folder. Create INDEX.md
   in it from $plugin/modelos/index.md.
3. **Access.** Ask for access to $root with the request_directory tool, so the links to the folder open
   in the app. When that tool does not exist (a terminal session), tell the user the links to the folder
   may not open and go on.
4. **Index.** Read the activity's INDEX.md: state and next step.
5. **Project profile.** Read the project profile above. When it is missing, tell the user and offer to
   fill it in with them from $plugin/modelos/perfil.md.
6. **During the session.** Save the notes and decisions of the conversation in the activity folder as
   they come up. The steps of the flow are /dev:1-spec to /dev:4-review ($plugin/fluxo.md).
EOF
