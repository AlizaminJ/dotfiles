---
name: pr-review
description: Review someone else's pull request, or any code or diff, for actionable bugs, regressions, maintainability, and test gaps. Use when asked to review changes. For answering review comments on your own PR, use pr-respond.
---

# PR review

1. Establish the intended behavior and read the diff plus surrounding callers/tests.
2. Look for correctness and performance problems, regressions, duplicate logic, unclear interfaces, and missing tests. Use `security-review` for security-specific checks.
3. Prefer an end-user reproduction using existing tools when practical. Don't introduce a heavy test framework just to reproduce a small bug.
4. Weigh each suggestion against complexity, maintenance, side effects, and risk. Only implement fixes when requested; explain why other suggestions aren't worth pursuing. Flag unrelated failures rather than expanding the task.
5. For changed behavior, expect regression tests, clear names, focused functions, and useful public API documentation (see `writing-docs`). Update generated files through their source/generator, not by hand.
6. Check links before relying on them. Open and read every link in the PR, description, or code (prompt versions, tickets, docs, linked PRs) before using it in a finding or asking about it. If you can't access one, say so in Part A and ask the user to check it. Don't post a speculative question about it.
7. Value the author's time. Skip nits that cost the author more than they give; comment only where it matters most. Before flagging a missing doc or description gap, check whether the PR description already covers it.
8. Report using two parts. Separate confirmed problems from assumptions.

   - **Part A** is for the user in chat only and is never posted: what the PR is about (title, author, purpose in 1-3 sentences), a short list of changes per file, and `**Tested:**` / `**Not verified:**` lines (one line each) about your own review, not the author's testing. Each line must say what it affects, so the user knows how far to trust the review.
   - **Part B** is the GitHub review that gets posted. Show A then B in chat; post only B, and say so when asking for approval.
   - The review body is a one-line verdict (`✅ Approve`, `💬 Approve with comments`, or `⛔ Changes requested`) plus a short, general summary of the findings. No table, no "what was reviewed" prose. Put findings that have no line in the diff (untouched files, PR description, rollout) here, or on the nearest changed line.
   - Each finding is an inline comment on the relevant line (one thread per finding), starting with its severity: `🔴 CRITICAL` (bug, data loss, security), `🟡 WARNING` (regression risk, missing tests), `🔵 NIT` (optional polish). Write it like a note to a teammate: short sentences, plain words, no stock phrases. Say the impact, say whether it is confirmed or assumed, and give the smallest useful fix (a `suggestion` block when short). If something is unclear, ask a question that says what you checked.
   - State verification in a comment only when it backs that claim, e.g. "reproduced with X" or "not run, inferred". Never add general Tested/Not verified lines to Part B.
9. Reviews are read-only until the user approves. Post only after approval, as one real GitHub review that matches the verdict, never a plain comment. `gh pr review` can't make inline comments, so use `gh api repos/{owner}/{repo}/pulls/{n}/reviews` with `event` (`APPROVE` for ✅ and 💬, `REQUEST_CHANGES` for ⛔), `commit_id` (the PR head SHA), `body`, and `comments[]` (`path`, `line`, `side`, `body`). Write the JSON to a file with the create tool and pass it with `--input`, so backticks and quotes survive. Then read the posted review back and check the body, comments, and state. Never resolve threads or edit the author's code. Check the PR description with the `pr-create` checks; a stale or failing description is a 🟡 WARNING. Write review comments in the author's language. To act on review comments you received, use `pr-respond`.

If no actionable issues are found, say so. In Part A, state what was tested and what remains unverified; don't claim a clean bill of health from a partial review.
