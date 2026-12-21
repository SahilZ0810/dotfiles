---
name: feedback-slack-post-only-on-explicit-go
description: "Never post to Slack unless the user literally says \"post it\"/\"send it\"; \"create a thread and post this\" means give drafts"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 5764c615-cdf4-4630-952c-7ce7b796f96e
  modified: 2026-12-21T19:03:43.419Z
---

Never call slack_send_message unless the user explicitly says to send/post it now (e.g. "post it", "send it"). Phrases like "first i want to create a thread and then post this message in that" mean the user will post it themselves — give the parent + reply as drafts.

**Why:** On 2026-12-21 I posted a #squad-macs thread after that phrasing; the user asked "why you posted the message give me the draft i will post it" and had to delete it manually (the Slack MCP has no delete tool).

**How to apply:** Default to drafts in code blocks. If ambiguous, ask one line ("post it, or draft only?") before any send. Related: [[feedback-pr-reviewer-role]]
