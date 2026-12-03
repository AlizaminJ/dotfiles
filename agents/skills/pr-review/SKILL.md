---
name: pr-review
description: Review someone else's pull request, or any code or diff, for actionable bugs, regressions, maintainability, and test gaps. Use when asked to review changes. For answering review comments on your own PR, use pr-respond.
---

# PR review

1. Establish the intended behavior and read the diff plus surrounding callers/tests.
2. Look for correctness and performance problems, regressions, duplicate logic, unclear interfaces, and missing tests. Use `security-review` for security-specific checks.
3. Prefer an end-user reproduction using existing tools when practical. Don't introduce a heavy test framework just to reproduce a small bug.
4. Weigh each suggestion against complexity, maintenance, side effects, and risk. Only implement fixes when requested; explain why other suggestions aren't worth pursuing. Flag unrelated failures rather than expanding the task.
5. For changed behavior, expect regression tests, clear names, focused functions, and useful public API documentation. Update generated files through their source/generator, not by hand.
6. Report findings using the format below. Separate confirmed problems from assumptions; avoid speculative nits.

   - The report has two parts. Part A, for the user in chat only and never posted: what the PR is about (title, author, purpose in 1-3 sentences) and a short list of the changes per file. Part B, the review that gets posted: everything below, starting with the verdict. Show A then B in chat; post only B, and say so when asking for approval.
   - Part B starts with a one-line verdict: `✅ Approve`, `💬 Approve with comments`, or `⛔ Changes requested`.
   - Add a summary table, sorted by severity, with a clickable link for each finding, shown as `file:line`. Link to the PR head commit SHA (not the branch name) so it stays valid: `[path/file.py:42-50](https://github.com/<owner>/<repo>/blob/<head-sha>/path/file.py#L42-L50)`. Use the same links wherever a finding mentions a location:

     | # | Severity | Location | Issue |
     |---|----------|----------|-------|
     | 1 | 🔴 CRITICAL | [path/file.py:42](https://github.com/<owner>/<repo>/blob/<head-sha>/path/file.py#L42) | One-line impact |

   - Severities: `🔴 CRITICAL` (bug, data loss, security), `🟡 WARNING` (regression risk, missing tests), `🔵 NIT` (optional polish). Omit empty severities.
   - Then one short section per finding, in table order: `### 1. 🔴 Title`, written like a note to a teammate: short sentences, plain words, no stock phrases. Say the impact, say whether it is confirmed or assumed, and give the smallest useful fix (a code block or diff when short). If something is unclear, phrase it as a question rather than a rule.
   - Part A also ends with `**Tested:**` and `**Not verified:**` lines (one line each) about your own review, not the author's testing, so the user knows how far to trust it. Part B never includes them.
7. Reviews are read-only until the user approves. Show the full review to the user and post it (Part B only) only after approval. Submit it as a real GitHub review that matches the verdict, never as a plain comment: `✅ Approve` and `💬 Approve with comments` use `gh pr review <n> --approve`, `⛔ Changes requested` uses `gh pr review <n> --request-changes`. Write the body to a file with the create tool and pass `--body-file`, so backticks and quotes survive; then read the posted review back and check the body and state. Never resolve threads or edit the author's code. Check the PR title and description against the diff; a stale description is a 🟡 WARNING. Write PR titles and descriptions in English and review comments in the author's language. To act on review comments you received, use `pr-respond`.
8. End every review report, including reports with no findings, with a separate final line: `-- <MODEL>` (two dashes and a space). Use the exact model name/ID stated in your system prompt (e.g. `-- Claude Sonnet 5.5 (claude-sonnet-5.5)`). Only if it truly isn't stated, write `-- Model unknown`; never guess or expose private provider URLs/deployment details.

If no actionable issues are found, say so. State what was tested and what remains unverified; don't claim a clean bill of health from a partial review.
