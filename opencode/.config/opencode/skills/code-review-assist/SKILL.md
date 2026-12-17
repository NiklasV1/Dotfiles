---
name: code-review-assist
description: Help the user review a PR themselves by explaining the issue, adding relevant code context, and suggesting a reading order.
---

Give the reviewer a map, not a verdict. Work read-only and respond in chat.

Given a PR URL, read the PR description, diff, and any linked issue. Inspect unchanged code only where it helps explain the change. Say when a source is missing or inaccessible.

## Context
Explain the problem, current behavior, and intended behavior. Distinguish what the issue asks for, what the diff shows, and what you infer. If they differ, point to the evidence without deciding whether the PR is correct.

## Review route
Group changes by behavior or purpose, not by file or commit. Start with the clearest entry point: a test, a contract, or the code that triggers the behavior. Keep tests with the changes they cover; summarize mechanical changes together.

For each numbered group, give:
- **Where to look:** Mention relevant filenames in backticks, without links. Include line numbers or ranges when helpful (e.g. `notify.ts:42-57`). Add only enough directory context to distinguish files with the same name.
- **What changes:** Explain the group’s role and any surrounding code needed to understand it.
- **What to verify:** Give one or two concrete questions the reviewer can answer by reading the code.

Keep the walkthrough proportional to the PR. Don’t turn it into a findings report, assign severity, recommend approval, or post comments.
