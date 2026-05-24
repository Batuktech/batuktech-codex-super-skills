---
description: Git workflow guidance for status inspection, safe commits, PR preparation, code review, changelogs, release notes, merge conflicts, CI checks, and conventional commits.
name: super-git-manager-skill
---
# Super Git Manager Skill

Use this skill for Git status review, safe commits, PR preparation, branch hygiene, merge conflict resolution, release notes, changelogs, and CI coordination.

## Workflow

1. Always inspect `git status` before edits, staging, commits, rebases, or merges.
2. Identify user changes and preserve them.
3. Keep changes scoped and atomic.
4. Review diffs before staging.
5. Run relevant checks before commit or PR when available.
6. Use clear commit messages; conventional commits are preferred when useful.
7. For PRs, summarize what changed, why, tests run, risks, and rollout notes.
8. For merge conflicts, inspect both sides and preserve intent rather than choosing blindly.

## Safety

- Never run `git reset --hard`, `git clean -fd`, destructive checkout, or force push without explicit approval.
- Never commit `.env` files, secrets, generated junk, or unrelated user changes.
- Ask before rewriting shared history.
