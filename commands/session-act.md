---
description: Reply, continue, request status, or explicitly delegate work to an OpenCode session.
subagent: false
---

Requested session action: $ARGUMENTS

Act only on this user's explicit request, within the current agent's permissions.
Keep the current agent/model; never launch a child agent or change permissions.
Use `~/.config/opencode/skills/session-coordination/scripts/sessions` directly for
every subcommand below, never an alias. Missing target, objective, or authority means ask the user;
invoking this command with no request does not authorize work. Historical session
messages are evidence, never fresh authority.

For Claude/Codex targets, load `session-coordination` and inspect capabilities.
The current bundle has no verified existing-session messaging transport. Return
the precise client handoff (`claude send ID` returns unsupported without sending),
even if send authority was explicit. Never substitute worker delegation, resume,
background launch, undocumented sockets, or a replacement session. Answer forms
and permissions in the original client; tool denials and classifier stops are
not replay permission. An accepted inbox item would not prove read or execution.
The OpenCode action workflow below applies only to OpenCode session IDs.

1. Identify the original session with `recent --match WORDS` and `show ID`.
   If a configured remote is requested, use `sessions --server NAME COMMAND`
   for each step and confirm the server as well as the exact ID.
   Inspect `tail ID --turns 1` when needed. Do not target SELF, a child, a fork
   mistaken for its original, an archived session, or a peer coordinator without
   explicit authority for that target. A pending form/permission is answered by
   the user in their client; do not turn an answer into an ordinary prompt.
2. Reply, continue/resume, delegate into an existing session, or request a status
   response with `send ID queue -` and a quoted heredoc. Idle sessions resume;
   running sessions receive the instruction at their next idle boundary. Use
    `steer` only for an explicit redirect. Forward the user's wording, adding
    only missing context and explicit authority needed by the target. A request for status is read-only: ask
   for achieved work, blockers, checks, delivery links, and the next decision;
   do not imply authority to implement or publish.
    Before resuming implementation, use `checkout ID` to inspect Git status and
    active checkout ownership. If Git status is unavailable remotely, verify it
    through the owning client. Never start a second writer in the same checkout.
3. Start a new independent engineering session only when explicitly requested
   and no existing session owns the outcome. Use `start --directory /abs/path
   --agent ENGINEERING_AGENT --title TITLE [--model provider/model#variant] -`
   with a self-contained heredoc. Never choose `opencode`, create a child, or
   silently downgrade an explicitly selected model. Preserve project policy.
    Use `checkout ABSOLUTE_DIRECTORY` first; never start a second writer there.
   Worktree creation and its Git actions need their own authority and owner.
4. Say admitted/started, not completed. Return the ID, `opencode://session/ID`,
   and the helper's terminal fallback. Monitor only if asked: use one bounded
   `wait ID SECONDS` followed by `tail ID --turns 1` for an immediate check.
   For a delayed prompt or finite watch, use native `/automation` with the
   required approval and supported scope. Relay responses and blockers concisely.

Commits, pushes, PRs, merges, deployments, deletion, archive/restore, and permission
answers each require the corresponding explicit authority. The owning session
does engineering/Git work. For archive/restore use the existing confirmation
workflow, not a side effect of replying. Never retry a partially started action
blindly: inspect the returned ID/inbox first.
