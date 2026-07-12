#!/usr/bin/env bash
set -euo pipefail

handover=${1:?usage: verify-recovery.sh HANDOVER.md [PROJECT_ROOT]}
project_root=${2:-.}

test -f "$handover" || { echo "missing_handover=$handover" >&2; exit 2; }
test -d "$project_root" || { echo "missing_project_root=$project_root" >&2; exit 2; }

for marker in 'no_irreversible_actions: true' '## Current verification' '## Next bounded action'; do
  grep -Fq "$marker" "$handover" || { echo "handover_missing=$marker" >&2; exit 3; }
done

printf 'handover_ok=yes\n'
printf 'project_root=%s\n' "$(cd "$project_root" && pwd)"
if git -C "$project_root" rev-parse --show-toplevel >/dev/null 2>&1; then
  printf 'git_root=%s\n' "$(git -C "$project_root" rev-parse --show-toplevel)"
  printf 'branch=%s\n' "$(git -C "$project_root" branch --show-current)"
  printf 'dirty_entries=%s\n' "$(git -C "$project_root" status --short | wc -l | tr -d ' ')"
else
  printf 'git_root=none\n'
fi
printf 'recovery_gate=read_only_until_fresh_evidence\n'
