# Fleet Board Recovery Template

A generic, fail-closed recovery kit for a corrupted terminal board, agent workspace, or coordination session.

It is designed to recover a fleet without resurrecting stale panes, duplicating workers, losing the mailbox, or accidentally reopening irreversible actions. The template is project-agnostic: configure paths, commands, and gate names for your own fleet.

## Recovery model

1. Freeze the damaged board. Do not attach, resurrect, or kill unknown processes until their state is recorded.
2. Preserve durable evidence: mailbox tail, handover, repository status, policy, worker registry, and gate output.
3. Create one minimal recovery board with a coordinator and one independent reviewer.
4. Read the handover before acting; verify current reality locally.
5. Keep dispatch, paid compute, deployment, publication, and submission closed until explicit gates pass.
6. Resume only one bounded next action, with an owner, artifact, falsifier, and stop condition.

## Quick start

```bash
cp templates/recovery-handover.md ./state/recovery-handover-$(date +%Y%m%d-%H%M).md
./scripts/verify-recovery.sh ./state/recovery-handover-*.md
```

For Zellij, adapt `templates/recovery-layout.kdl` and launch it under a new session name. The layout intentionally starts only two panes.

See [docs/recovery-playbook.md](docs/recovery-playbook.md) for the full procedure and [SKILL.md](SKILL.md) for Codex integration.

## Safety defaults

- No automatic pane resurrection.
- No worker or provider launch during recovery.
- No policy, credential, or gate changes by the recovery checker.
- No submission or publication.
- Every recovery conclusion must cite a current artifact or command output.
