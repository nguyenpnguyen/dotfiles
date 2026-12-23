---
description: Deep architecture & complex task planning using GPT-6.3 Astra (on-demand)
agent: plan
model: openai/gpt-6.3-astra#high
subagent: false
---
Analyze and create a thorough, decision-complete plan for: $ARGUMENTS

Explore the relevant code first (delegating broad file discovery to `@explore`), identify constraints, trade-offs, edge cases, exact files to touch, and verification steps. Do not modify source files.
