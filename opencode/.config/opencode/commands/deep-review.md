---
description: Deep critical review using GPT-6.3 Astra (use selectively to save Plus quota)
agent: reviewer
model: openai/gpt-6.3-astra#high
subagent: true
---
Perform a deep, adversarial audit of the following target (if empty, inspect `git status` and `git diff` including staged changes): $ARGUMENTS

Check invariants, concurrency/state edge cases, security boundaries, silent regressions, and test gaps. Report findings strictly by severity with `file:line` references and concrete fixes.
