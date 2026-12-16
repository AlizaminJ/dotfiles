---
name: pr-respond
description: Address review comments on your own pull request or a review you received. Decide what to apply, implement fixes, and reply in the threads. Use when asked to handle, answer, or summarize feedback on a PR the user authored. For reviewing someone else's PR, use pr-review.
---

# Respond to PR feedback

1. List all unresolved threads and review comments first, with author, file and a one-line ask. Summarize before changing anything if asked.
   Include the review's main (top-level) comment: it can ask for changes to the PR title or description, not only code. Read it fully again before editing the description.
   Then ask (ask_user): go through the threads and the main comment **one by one** (discuss each, then implement), or **address all in one go** (implement everything, show drafts after)? Wait for the answer.
   - One by one: for each item state the ask, your view and a proposed reply, then wait for the OK. Never change code before the OK for that item.
   - One go: still follow steps 2 to 8, and flag declined items clearly in the report.
2. Weigh each comment against complexity, risk and the PR's scope. Order work from least to most controversial. Say why you decline a suggestion; don't apply it silently.
3. Implement the fixes. Merge the base branch rather than rebasing unless asked. Run the repository's tests and linters before pushing.
4. Commit locally, with no agent co-author trailers. Ask before every `git push`.
5. Draft each thread reply, matching the commenter's language (Norwegian always bokmål), saying what changed and in which commit. Show all drafts and post only after approval.
6. Reply in the original thread only. Never resolve threads; the commenter decides. Pass `repo_full_name` and `pr_number` explicitly to the reply tools.
7. After non-trivial fixes, run `pr-review` on your own diff. Then check the PR title and description against the code with `pr-create` (including its style rules), and update them after showing the draft.
8. Report what changed, what was declined and why, and what is still open. End with a final line `- <MODEL>`, using the exact model name/ID from your system prompt.

Keep discussion answers short enough for a narrow terminal pane; expand only when the user asks to elaborate.
