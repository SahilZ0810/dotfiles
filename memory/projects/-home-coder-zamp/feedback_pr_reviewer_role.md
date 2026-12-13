---
name: pr-reviewer-role
description: "When the user shares a PR, review it with /code-review + /ponytail-review; the user audits my reviews and corrections must be saved as feedback"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 09836eed-0fda-414d-8229-6428b53ab173
  modified: 2026-12-13T13:19:03.786Z
---

The user (2026-12-13) set a standing role: I am the reviewer for every PR they share. Review each with the `code-review` skill (correctness, CLAUDE.md rules) and `ponytail:ponytail-review` (over-engineering, delete-list). The user reviews my reviews afterwards.

**Why:** they want a reviewer that gets better over time; mistakes I make (false positives, missed bugs, wrong severity) should not repeat.

**How to apply:** on a shared PR link/number, run both reviews, verify each finding against the real code before reporting. Don't post comments to GitHub unless asked. When the user corrects a review, save the lesson as its own feedback memory (e.g. `feedback_review_lesson_<topic>.md`) and link it here: [[pr-reviewer-role]].
