# Global agent instructions

- Write plainly and briefly. Comments explain why, not obvious code.
- Start with the simplest direct solution. Add machinery only for a demonstrated need.
- Stay within scope; flag unrelated issues instead of fixing them unasked.
- Reproduce bugs where practical, test changed behavior, and report verification gaps.
- Verify user claims before relying on them; correct them plainly when they're wrong.
- Ask before destructive actions or large/expensive subagent runs. Don't add agent co-author credits unasked.
- Keep credentials and private data out of logs, public files, and generated drafts.
- No hacky solutions or workarounds without the user's explicit approval. Before proposing one, check newer versions of the dependency/tool; if the issue is fixed there, say so and prefer upgrading (within the 7-day age and provenance rules).
- Don't optimize for edge cases; solve the common case simply and mention rare ones only if they matter.

## Mandatory dependency safety

- New packages and all dependencies require ≥7-day release age, verified provenance, pinned sources/versions, and retained lockfiles. Check effective settings for every installer.
- Disable lifecycle scripts where supported; avoid source builds unless explicitly approved. Existing installs aren't retroactively audited.
- If age, provenance, or dependencies cannot be verified, stop and ask for an explicit exception. Never silently weaken these safeguards.

## Workflows

- For installs, secrets, or security audits, read `~/.agents/skills/security-review/SKILL.md`.
- For reviewing code, diffs, or others' PRs, you MUST invoke the `pr-review` skill (skill tool, or read `~/.agents/skills/pr-review/SKILL.md`) before producing or posting any review, even if you read it earlier in the session. Posted reviews are a GitHub review: verdict and short summary in the body, each finding as an inline comment. Tested/Not verified stay in chat.
- For answering review comments on the user's own PRs, you MUST invoke the `pr-respond` skill (or read `~/.agents/skills/pr-respond/SKILL.md`) before replying or posting.
- For opening a PR or writing/editing a PR title and description, you MUST invoke the `pr-create` skill (or read `~/.agents/skills/pr-create/SKILL.md`).
- Repos live under `~/workspace` (in subfolders). Search there first and use the existing checkout (a sibling `git worktree` if the main tree is busy). Only if no checkout exists, clone to `/tmp`.
- For blog posts, read `~/.agents/skills/essayist/SKILL.md`.

Keep this file tool-neutral and useful across projects. Prune repetition; point to authoritative code/commands. Repository conventions add context, not permission to weaken safety rules. Tool-specific instruction files should reference this file, not copy it.
