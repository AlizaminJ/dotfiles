---
name: pr-create
description: Open a pull request, or write and quality-check a PR title and description. Use when asked to open, create or draft a PR, or to rewrite or check a PR description. Not for reviewing others' PRs (pr-review) or answering review comments (pr-respond), which call this skill for the description checks.
---

# Create a PR

1. **Prepare.** Work in an existing checkout or worktree under `~/workspace`, never a fresh clone in `/tmp`. Commit locally with no agent co-author trailers. Run the repository's tests and linters first.
2. **Pick the base.** Default branch, unless the change builds on an open PR: then base on that branch (stacked) and say so in the description. Retarget to the default branch after the base merges.
3. **Draft title and description** with the rules below, and check the diff stays within the problem it states. For docs in the change, follow `writing-docs`. Show the draft and wait for approval.
4. **Push and open** only after the user approves the push (always ask before `git push`). Write the body to a file with the create tool and use `gh pr create --body-file`, so backticks and quotes survive. Open as draft if the user asks or the change is unverified.
5. **Read it back.** Check the posted title, body, base and CI status. Report the PR link and anything unverified.

Never deploy to prod as part of a PR without explicit permission.

## Title and description

Both in English, matching the final diff.

**Write**

1. **Problem first.** What the team or customers cannot do today, or what goes wrong. A reviewer cannot approve a solution before they know the problem.
2. **Overview.** One short paragraph on what the change does, at the level of the Overview tab. Link the discussion or issue it came from.
3. **Honest gaps.** One line on what is not verified, if anything. Say who needs to act and when; no vague "may need a look".
4. `Closes #<n>` last, if an issue exists.

Plain prose or a few bullets. No headers, no status or checklist sections, no file-by-file lists (the Files tab shows those), no tool output.

**Check** (also used by `pr-respond` and `pr-review`). It passes when all hold:

- The first two sentences state the problem and the fix; a reviewer could judge the idea from them alone.
- Every change in the diff serves the problem stated in the description, and the description is consistent with the final diff. Unrelated changes are split out or flagged.
- It makes sense to someone who has not read the linked thread.
- Nothing is stale after review fixes (behavior, names, scope).
- No signposting headers, no restated diff, no claims CI already shows ("tests pass").
- Every sentence is something the reviewer needs to decide.

**Example**

Weak: `## What` + file-by-file bullets + `## Status` ("ruff passes, may need a look").

Good:

> Today we only validate the config on the first request after a deploy, so a bad value takes the service down in production before anyone sees it.
>
> This validates the config at startup and fails the deploy with the offending key, so a bad value never reaches traffic. The same loader is used by the tests, so they check the real behavior.
>
> Not verified yet: startup behavior with the production secrets. The timeout default may need adjusting after the first stage deploy.
>
> Closes #123
