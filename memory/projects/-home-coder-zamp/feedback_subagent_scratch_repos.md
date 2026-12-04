---
name: subagent-scratch-repos
description: "When a subagent may execute pantheon git/guard shell code, confine it to a scratch repo copy; never let it run against the real checkout"
metadata:
  node_type: memory
  type: feedback
  originSessionId: a93b1981-504e-4d87-af8f-9389731e9fac
  modified: 2026-12-04T10:53:14.123Z
---

When briefing a subagent (esp. advise-only reviewers like the Fable architect) to test pantheon's git commands, require that any execution happens in a temp-dir scratch repo, and forbid running anything with the real checkout as cwd or target.

**Why:** On 2026-12-04, while reviewing PR #8266, the architect agent ran `GIT_SAFE_DIR_PREAMBLE` (the git guard with `_zamp_legacy_repair`) against `/home/coder/zamp/services/pantheon` itself. The repair overwrote `.git/config` (removed `origin` and branch upstreams, added user/lfs/gc sections), moved hooks, and set a sticky bit. The backup was a hard link that failed silently across filesystems, so the original config was unrecoverable. I had to rebuild the remote and upstream settings by hand.

**How to apply:** Add to any such brief: "Only execute commands inside a fresh `mktemp -d` repo; never cd into or pass paths of the real repo to the preamble/guard; read-only on the real checkout." If an agent reports damage, check `git remote -v` and `.git/config` first.
