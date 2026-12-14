---
name: feedback-optimize-for-prod-db
description: "DB perf/bloat audits must be prioritized by prod Postgres stats, never the shared dev RDS"
metadata:
  node_type: memory
  type: feedback
  originSessionId: ed5ef02d-90c3-44fb-a87c-8e0f85a79422
  modified: 2026-12-14T19:24:59.125Z
---

Don't rank or justify Postgres optimizations with numbers from the shared dev RDS (zamp-dev-mum-coder-db); the user only cares about prod.

**Why:** dev traffic (workspaces, smoke tests, syncs on every restart) skews WAL, bloat and index-usage stats; the user rejected a dev-stat-based audit.

**How to apply:** code-level anti-patterns can be found statically, but severity/priority and "unused index" calls need prod pg_stat_* data — ask the user to run read-only queries on prod (and each replica) or get prod read access first. Related: [[feedback-measure-in-users-org]].
