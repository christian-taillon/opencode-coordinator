# OpenCode Session Coordinator

See which OpenCode sessions need attention, inspect their work, and continue it
in the session that owns it. The owning session edits, tests, and handles Git.
The bundle uses OpenCode’s existing server.

## Quick start

**Requires:** Linux, OpenCode 2.4.4+, Bash, Python 3.11+, jq, and GNU coreutils.

```sh
./install.sh &&
  ~/.config/opencode/skills/session-coordination/scripts/sessions overview
```

The installer copies the helper, skill, and commands to `~/.config/opencode` and
refuses to overwrite an existing copy. See [Update or remove](#update-or-remove)
if you already installed it.

The terminal inventory needs no model. In OpenCode, run `/session-status` with
your current agent. For a dedicated coordination session, install and select
the optional [`opencode` profile](https://github.com/christian-taillon/opencode-agents#optional-session-assistant).

## Use

| Goal | Command | What you get |
| --- | --- | --- |
| See what needs attention | `/session-status` or `/session-status --project Example --days 14` | Metadata only: activity, failures, and unseen outcomes |
| Review a project | `/session-review Example API over the last week` | Recent requests, replies, blockers, and next actions |
| Ask the owner for an update | `/session-act Ask ses_EXAMPLE for a read-only status. Do not edit or publish.` | A prompt sent to the existing session |
| Continue work | `/session-act Continue ses_EXAMPLE. Commit allowed; do not push or merge.` | Admission status and a link to the owning session |

For a handoff, give the exact session ID, the outcome you want, how to verify it,
and what Git actions you authorize:

> `/session-act` Continue `ses_EXAMPLE`: finish the parser migration and run the
> parser tests. You may commit; do not push or merge. Report what changed, which
> checks ran, and what remains.

`/session-status` and `/session-review` are read-only. `/session-act` can send
work; admission does not mean completion. Answer permission requests and forms
in the owning client.

### Inspect or plan cleanup from the terminal

Use the `sessions` helper at the path in [Quick start](#quick-start):

- **Find an exact ID:** `overview --json` shows IDs qualified by source and host,
  timestamps, and coverage. The default text is a compact snapshot.
- **Inspect a session:** `show ID` checks inbox, permissions, forms, and children.
  Use `tail ID --turns 1` for recent messages and `delivery ID --branch NAME
  --commit SHA` for local checkout and publication evidence.
- **Plan cleanup:** `cleanup-plan --project Example --max 10` checks pending
  input for a bounded batch. Before confirming exact IDs for `archive`, verify
  completion, settled children, and applicable Git/PR evidence. `restore ID`
  unhides a session; archiving leaves its pane, worktree, and branch in place.

The quick inventory does not assess pending OpenCode input, work completion,
or delivery. A successful run or a merged PR alone cannot establish that the
whole task is finished. See the [session-coordination skill](skills/session-coordination/SKILL.md)
for coverage limits, evidence checks, and the full routing procedure.

## Other hosts and tools

| Source | What the bundle supports |
| --- | --- |
| Remote OpenCode | Inspect or route work on a [configured server](#remote-opencode-setup). |
| Herdr | Optional pane and agent presence snapshots in an authorized `HERDR_ENV=1` context. `--machine ID` or `--all-machines` selects saved machines. |
| Claude Code | Active session metadata in overview; `claude review` and `claude show ID` include historical metadata. Use the Claude client to send messages. |
| Codex | `codex capabilities` reports advertised CLI commands. Use the Codex client for session discovery and messaging. |

### Remote OpenCode setup

Add the authorized server to `~/.config/opencode/session-servers.json`, for
example `{"build-host":"https://opencode.example.org"}`. Store only names and
origins there. Use HTTPS or loopback HTTP and supply authentication through the
native CLI’s `OPENCODE_PASSWORD` environment when needed.

Start with `--server build-host recent` and keep the server prefix for `show`,
`tail`, `review`, or actions on that session. A failed connection never falls
back to local. Open links in a client connected to the named server; use that
client for remote Git checks, archive/restore, or automation administration.

## Safety

- The optional coordinator profile cannot edit files or launch child agents.
- Give the owning session explicit authority for commits, pushes, PRs, merges,
  and cleanup. Use separate worktrees for concurrent writers.
- Keep raw session output private. Redaction is best effort, and shell
  permissions are not an operating-system sandbox.

## Update or remove

<details>
<summary>Update an existing installation from an approved commit</summary>

Run this from the repository in Bash after reviewing and approving the published
commit. It backs up replaced files and updates each bundle file atomically.
The installed agent profile and `opencode.json` are left alone.

<!-- existing-install-update -->
```bash
set -euo pipefail
umask 077
repo=$PWD
dest="$HOME/.config/opencode"
read -r -p 'Approved full commit SHA: ' revision
[[ $revision =~ ^[0-9a-f]{40}$ ]]
git -C "$repo" fetch origin "$revision"
test "$(git -C "$repo" rev-parse FETCH_HEAD)" = "$revision"
files=(
  skills/session-coordination/scripts/vendor_sessions.py
  skills/session-coordination/scripts/inventory.py
  skills/session-coordination/scripts/sessions
  skills/session-coordination/SKILL.md
  commands/session-status.md
  commands/session-review.md
  commands/session-act.md
)
scratch=${TMPDIR:-/tmp}
if test -d /tmp/opencode; then
  scratch=/tmp/opencode
fi
stage=$(mktemp -d "$scratch/coordinator-install.XXXXXX")
backup=$(mktemp -d "$HOME/.config/opencode-coordinator-backup.XXXXXX")
git -C "$repo" archive "$revision" -- "${files[@]}" | tar -x -C "$stage"
for path in "${files[@]}"; do
  test -f "$stage/$path"
  test ! -L "$dest/$path"
done
for path in "${files[@]}"; do
  if test -e "$dest/$path"; then
    mkdir -p "$backup/$(dirname "$path")"
    cp -p -- "$dest/$path" "$backup/$path"
  fi
done
for path in "${files[@]}"; do
  directory="$dest/$(dirname "$path")"
  mkdir -p "$directory"
  temporary=$(mktemp "$directory/.coordinator-install.XXXXXX")
  mode=644
  test "$path" != skills/session-coordination/scripts/sessions || mode=755
  install -m "$mode" "$stage/$path" "$temporary"
  mv -- "$temporary" "$dest/$path"
done
printf 'Installed %s; backup: %s\n' "$revision" "$backup"
```

Verify with the installed `sessions overview` and `/session-status`. No service
reload is needed. Update the optional profile separately after comparing your
local customizations.

</details>

To remove the bundle, delete only:

```text
~/.config/opencode/skills/session-coordination/
~/.config/opencode/commands/session-review.md
~/.config/opencode/commands/session-act.md
~/.config/opencode/commands/session-status.md
```

## Develop

```sh
uv run tests/test_config.py
uv run tests/test_inventory.py
sh -n install.sh
bash -n skills/session-coordination/scripts/sessions
shellcheck -S warning install.sh skills/session-coordination/scripts/sessions
git diff --check
```

Tests use a fake OpenCode API and disposable local Git repositories. They do
not call a live server or change real sessions.

## License

[MIT](LICENSE) © 2026 Christian Taillon
