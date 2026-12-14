---
name: gh-token-stale-workaround
description: Workspace GITHUB_TOKEN can be stale (gh 401); get a fresh one from Coder provider 3456 and review PRs from a scratch worktree
metadata:
  node_type: memory
  type: reference
  originSessionId: 09836eed-0fda-414d-8229-6428b53ab173
  modified: 2026-12-14T10:15:48.293Z
---

On 2026-12-14, `gh` failed with 401 because the workspace env `GITHUB_TOKEN` was invalid. Fix: `GITHUB_TOKEN=$(coder external-auth access-token 3456) gh ...` (3456 is the github.com provider id; plain `coder external-auth access-token github` fails).

The `code-review` skill forks and calls `gh pr diff` with the stale env token, so it fails on PR URLs. Workaround used for [[pr-reviewer-role]]: fetch `pull/<n>/head` with the fresh token into a scratch `git worktree`, then run code-review on that local path.
