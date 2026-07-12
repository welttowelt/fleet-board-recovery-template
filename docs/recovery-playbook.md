# Recovery playbook

## 1. Freeze and inventory

Capture session names, process state, current host, and timestamps. Do not attach to a corrupted session merely to see what it contains. If an exited session is retained, label it `corrupt` and treat its transcript as historical evidence only.

## 2. Preserve durable state

Copy or record the mailbox tail, latest handover, policy file, worker registry, repository status, gate output, and external frontier. Hash important packets. Never copy credentials into the handover.

## 3. Start the recovery board

Use a fresh session name and at most two panes. The coordinator reads and verifies; the reviewer independently checks the same live state. Neither pane launches work during orientation.

## 4. Reconcile

Compare live commands with historical notes. Explicitly list stale artifacts and mismatches. A stale score, dashboard, or board lock must not be used as current authority until refreshed.

## 5. Resume one bounded action

The first action should be read-only or explicitly authorized. It needs an owner, exact scope, artifact path, falsifier, and stop condition. If the action finds a missing gate, record the blocker and stop rather than broadening the task.

## 6. Reopening production

Only reopen compute, providers, dispatch, publication, or submission after the relevant source binding, parity, validator, and safety gates are current. A recovery board is a control-plane repair, not a success certificate.

## 7. Handoff and future incidents

Append a short mailbox record and update the handover. Keep the template generic enough to reuse for a new project, topic, provider, or board implementation.
