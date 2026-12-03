#!/bin/sh
# Copy the helper and commands into the standard OpenCode config directory.
# The optional assistant profile is installed separately from opencode-agents.
set -eu
unset CDPATH

root=$(cd -- "$(dirname "$0")" && pwd)
dest=${OPENCODE_CONFIG_DIR:-"$HOME/.config/opencode"}

if [ "$dest" != "$HOME/.config/opencode" ]; then
  printf 'install: this bundle expects %s\n' "$HOME/.config/opencode" >&2
  printf 'install: its commands call the helper at that path\n' >&2
  exit 2
fi

for path in \
  "$dest/skills/session-coordination" \
  "$dest/commands/session-status.md" \
  "$dest/commands/session-review.md" \
  "$dest/commands/session-act.md"
do
  if [ -e "$path" ]; then
    printf 'install: refusing to replace %s\n' "$path" >&2
    printf 'install: compare, back up, and replace it explicitly\n' >&2
    exit 1
  fi
done

mkdir -p "$dest/commands" "$dest/skills/session-coordination/scripts"
install -m 644 "$root/skills/session-coordination/SKILL.md" \
  "$dest/skills/session-coordination/SKILL.md"
install -m 755 "$root/skills/session-coordination/scripts/sessions" \
  "$dest/skills/session-coordination/scripts/sessions"
install -m 644 "$root/skills/session-coordination/scripts/vendor_sessions.py" \
  "$dest/skills/session-coordination/scripts/vendor_sessions.py"
install -m 644 "$root/skills/session-coordination/scripts/inventory.py" \
  "$dest/skills/session-coordination/scripts/inventory.py"
install -m 644 "$root/commands/session-status.md" "$root/commands/session-review.md" "$root/commands/session-act.md" \
  "$dest/commands/"

printf 'Installed the session helper and commands into %s\n' "$dest"
printf 'Optional assistant profile: https://github.com/christian-taillon/opencode-agents#optional-session-assistant\n'
printf 'Fast status: %s/skills/session-coordination/scripts/sessions overview\n' "$dest"
