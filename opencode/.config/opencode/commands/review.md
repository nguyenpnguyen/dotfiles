---
description: Review current git diff or specified target (Plus-safe GPT-6.2 Sol)
agent: reviewer
subagent: true
---
Review the following target (if empty, inspect `git status` and `git diff` including staged changes): $ARGUMENTS

Report findings strictly in severity order (Critical, Major, Minor, Nit) with `file:line` references and concrete fixes.
