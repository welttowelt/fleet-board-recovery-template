# Fleet recovery handover

created_at: YYYY-MM-DD HH:MM TZ
owner: <coordinator>
project_root: <absolute path>
recovery_session: <fresh session name>
no_irreversible_actions: true

## Incident

- damaged board/session names:
- observed failure:
- last known good timestamp:
- preserved artifacts:

## Authority order

1. this handover
2. latest live reconciliation packet:
3. project policy / AGENTS instructions:
4. live repository status:
5. mailbox tail:
6. live gate and dispatch output:

## Current verification

```text
endpoint:
project branch:
git status summary:
mailbox cursor/timestamp:
gate summary:
dispatch summary:
worker/provider summary:
external frontier or target:
```

## Recovery boundaries

- [ ] Do not resurrect the damaged board
- [ ] Do not create extra agents
- [ ] Do not launch workers/providers
- [ ] Do not change policy or credentials
- [ ] Do not submit/publish/deploy

## Next bounded action

owner: <role>
action: <one read-only or explicitly authorized step>
artifact: <path and hash, if applicable>
falsifier: <first condition that closes this action>
stop_condition: <time, evidence, or gate condition>
