---
description: Reply, continue, request status, or explicitly delegate work to an OpenCode session.
subagent: false
---

Requested session action: $ARGUMENTS

Load `session-coordination` and follow its **Continue an existing session**
procedure. Invoke `~/.config/opencode/skills/session-coordination/scripts/sessions`
directly. Verify the exact owning session (and server for a remote). If the
target or authority is unclear, ask before acting. The user answers pending
input in their client.

Forward the user's wording via `send ID queue -`; add only necessary context
and explicit authority. Keep a status request read-only. Use `start --directory`
only when a new independent session is authorized. Keep existing agent/model
selection and verify checkout ownership before routing writes. If admission
is uncertain, inspect the original ID and inbox before retrying.

Say admitted or started, not completed. Include the session ID, link, and
terminal fallback. For Claude or Codex, follow the skill's client handoff when
messaging is unsupported. For delayed work, use the skill's native automation
guidance: if the current profile can only list jobs, hand changes back to the
user on the owning server. Keep the reply brief.
