---
name: fleet-board-recovery
description: Recover a corrupted multi-agent board or terminal fleet into a minimal, evidence-backed control plane. Use for Zellij boards, agent sessions, coordination mailboxes, and similar fleet workspaces.
---

# Fleet board recovery

Use this skill when a board is corrupted, panes are duplicated, a session was killed, or fleet state is unclear.

## Recovery contract

The objective is continuity with bounded authority. Treat the old board as untrusted until reconciled. A recovery run must:

1. Record the old session names and whether they are active, exited, or unknown.
2. Preserve the mailbox tail, handover, repository status, policy, worker registry, and gate output.
3. Start or designate one fresh recovery board with at most two roles: coordinator and reviewer.
4. Read the handover and current artifacts before issuing work.
5. Keep irreversible gates closed: submit/publish, provider spend, deployments, dispatch, and credential changes.
6. Produce one bounded next action or an explicit blocker, with a falsifier and stop condition.

## Required orientation order

Read these in order, adapting paths to the project:

- recovery handover
- live reconciliation packet or last durable state note
- nearest `AGENTS.md` and project policy
- repository status and current branch
- mailbox tail
- gate summary
- dispatch/worker summary
- current external frontier or target state

Do not infer current reality from an old dashboard, stale score file, or pane transcript when a live command exists.

## Board handling

- Never resurrect a corrupt session automatically.
- Preserve an exited corrupt session long enough to record its name and timestamp; delete it only after the user authorizes cleanup or the handover explicitly permits it.
- Use a new recovery session name.
- Do not create extra agents during orientation.
- If a reviewer is unavailable, record that limitation; do not replace it with an unbounded worker swarm.

## Mailbox discipline

Write short, append-only coordination records. Include identity, timestamp, current gate state, artifact path/hash, and the next bounded action. Never put credentials, private keys, or provider tokens in the mailbox.

## Gate discipline

Recovery is not permission to resume production. Require a fresh source/artifact binding, an explicit validator, and a clean replay before compute or submission. A plausible candidate, prefilter result, or stale pane is not a verified win.

## Handoff

End with:

- recovery session and endpoint
- project path and branch
- sessions preserved/deleted
- current gate state
- evidence read
- one next action or blocker

Use `templates/recovery-handover.md` as the durable handoff format.
