---
name: feedback-personal-skills-in-dotfiles
description: "new personal skills go in the user's dotfiles repo (config/skills/), never in zamp_dev_setup"
metadata:
  node_type: memory
  type: feedback
  originSessionId: def41937-cafc-4a2f-a472-7290ed2fade3
  modified: 2026-12-13T13:08:53.603Z
---

Put new personal skills in the dotfiles repo at `~/.config/coderv2/dotfiles/config/skills/<name>/` (repo SahilZ0810/dotfiles). Its `install.sh` symlinks each one into `~/.claude/skills/`. Never add files to `~/zamp/zamp_dev_setup`. Using its existing tools (linear.py, /agent-loop) is fine.

**Why:** the user said "don't add anything on zamp_dev_setup add in my dotfiles" while the t3-pool skill was being designed. zamp_dev_setup is shared with the team.

**How to apply:** for any new skill, script or hook, put it in the dotfiles repo by default. Commit there only when the user asks. See [[feedback-no-claude-commit-attribution]].
