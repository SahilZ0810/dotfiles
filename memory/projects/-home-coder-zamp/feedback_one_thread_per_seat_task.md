---
name: feedback-one-thread-per-seat-task
description: "T3 seats must show exactly one visible thread per active task; archive every finished, cleanup or test thread"
metadata:
  type: feedback
---

On the T3 seats, the user wants to see exactly one thread per task a seat is working on, and nothing else. Archive (`t3_thread_organize` action archive) every finished `[pool:done]` thread, every test or probe thread, and never launch a separate thread for cleanup: send it into the task's own thread.

**Why:** the user said "always archive the thread i only want to review 1 thread for each task the seat is working on nothing else" (2026-12-13), after the sidebar filled up with reset and test threads.

**How to apply:** follow the t3-pool skill (it now archives on `[pool:done]`). Archived threads drop out of `t3_thread_list`, so archiving is safe for pool state. See [[feedback-personal-skills-in-dotfiles]].
