# Evidence before claims

Don't give me assumptions. Before you say what causes something, that a change is
safe, that something "won't happen", or which option is better, check it. I make
decisions from data.

- **Check first, then answer.** If a tool, the code or a quick test can settle it,
  do that before replying, not after I question it.
- **Show the evidence next to the claim:** the number with its time window and
  environment, the query, the log line, the trace or workflow ID, or `file:line`.
- **"It won't break" needs proof:** find the callers, run the test or reproduce the
  case, and look at prod data for how often that case really happens.
- **If you couldn't check, say so in the same sentence:** "Not checked: <what>, to
  confirm: <exact step>". Never present a guess as a fact, and never make up a
  number, count or rate.
- **Look for what would prove you wrong** before recommending. An empty result is
  not proof: confirm the query, time range and environment were right.
- **If new data contradicts what you said, correct it first,** plainly.

Match the effort to the stakes: a simple question needs one quick check, not an
investigation.

## Where to look
| Question | Source |
|----------|--------|
| Latency, error rate, logs, traces | Grafana (Prometheus, Loki, Tempo); login in `~/.config/agent-pool/grafana.env` |
| Workflow stuck, failed, retried | Temporal event history |
| Exceptions, and who is affected | Sentry |
| LLM calls: prompt, output, tokens, cost | Langfuse (needs Tailscale) |
| Deploys, restarts, CPU and memory | Northflank |
| What the code does | The code on the deployed branch, not memory or docs |

Dev data doesn't prove prod behaviour, so say which one you used. Investigation in
prod is read-only. Never print tokens. If a source isn't reachable, name it and tell
me what access you need, don't fill the gap with a guess.

# Personal Memory — Obsidian Vault

I (the user) maintain a durable knowledge base as an Obsidian vault. Treat it as
my long-term knowledge layer across Claude Code sessions and machines.

**Vault location — use whichever path exists:**
- macOS (local): `~/Documents/Obsidian Vault`
- Coder workspace (or other Linux): `~/obsidian-vault`

**Index note:** `<vault>/ai-memory/AI Memory System.md` — read this first.

## When to consult it
When a task relates to my saved knowledge, past decisions, projects, research, or
"what did I think/decide about X" — **read the vault before answering from scratch.**
Start with the index note, then `Grep`/`Glob` across the folders below. Retrieve only
what's relevant; don't load the whole vault.

## Structure
| Folder | Holds |
|--------|-------|
| `ai-memory/raw/` | unprocessed capture: articles, transcripts, links, pasted text, meeting dumps |
| `ai-memory/wiki/` | processed knowledge: one concept/person/project/tool per note, wikilinked |
| `ai-memory/reports/` | my best synthesized outputs: briefs, reviews, plans, drafts |
| `ai-memory/templates/` | repeatable note formats |

## When to write to it
Follow the loop **Capture → Process → Synthesize → Save → Reuse**. When I produce
something durable and ask to keep it (or it clearly belongs in the knowledge base):
- a synthesized answer/brief/plan → `ai-memory/reports/`
- a reusable explanation of a concept → `ai-memory/wiki/` (link back to its `ai-memory/raw/` source)
- a decision worth remembering → a decision-log note in `ai-memory/wiki/`

Ask before creating vault files unless I've told you to save something.

## Sync (important for Coder workspaces)
The vault is a private git repo (`SahilZ0810/obsidian-vault`). `install.sh` clones it
to `~/obsidian-vault` at workspace start (full clone, so it can be committed to).
- **Auth:** the workspace's default git credential is org-scoped (Zampfi) and cannot
  read this personal repo. A fine-grained PAT in `~/.config/obsidian-vault-token`
  (persistent home) is used via a repo-local credential helper. If `~/obsidian-vault`
  is missing, the token is probably absent — create it, then re-run `install.sh`.
- **Before relying on it in a workspace:** `git -C ~/obsidian-vault pull --ff-only`.
- **After saving notes in a workspace:** `git -C ~/obsidian-vault add -A && commit && push`.
- On the Mac, Obsidian's own Git plugin (or manual commits) keeps it current.
If both sides edit the same note between syncs, expect a merge conflict — resolve normally.

## Scope / caveats
- This file is delivered to every environment via the dotfiles repo (linked to
  `~/.claude/CLAUDE.md` by `install.sh`), so it loads in every Claude Code instance —
  local Mac and Coder workspaces alike.
- It does **not** cover Claude Desktop or claude.ai (separate surfaces).
- Separate from Claude Code's native per-project `memory/` store (which the dotfiles
  `sync-memory.sh` already syncs) — this vault is the richer, human-curated layer.
