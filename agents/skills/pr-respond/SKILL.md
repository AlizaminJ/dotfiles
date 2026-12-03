---
name: pr-respond
description: Address review comments on your own pull request or a review you received. Decide what to apply, implement fixes, and reply in the threads. Use when asked to handle, answer, or summarize feedback on a PR the user authored. For reviewing someone else's PR, use pr-review.
---

# Respond to PR feedback

1. List all unresolved threads and review comments first, with author, file and a one-line ask. Summarize before changing anything if asked.
2. Weigh each comment against complexity, risk and the PR's scope. Order work from least to most controversial. Say why you decline a suggestion; don't apply it silently.
3. Implement the fixes. Merge the base branch rather than rebasing unless asked. Run the repository's tests and linters before pushing.
4. Commit locally, with no agent co-author trailers. Ask before every `git push`.
5. Draft each thread reply, matching the commenter's language (Norwegian always bokmål), saying what changed and in which commit. Show all drafts and post only after approval.
6. Reply in the original thread only. Never resolve threads; the commenter decides. Pass `repo_full_name` and `pr_number` explicitly to the reply tools.
7. After non-trivial fixes, run `pr-review` on your own diff. Check that the PR title and description (English) still match the code, and update them after showing the draft.
8. Report what changed, what was declined and why, and what is still open. End with a final line `- <MODEL>`, using the exact model name/ID from your system prompt.
