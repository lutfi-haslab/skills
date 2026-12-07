---
name: commit
description: "Create clean, atomic Git commits using Conventional Commits without any Co-authored-by or AI attribution trailers."
disable-model-invocation: true
---

# Commit

Create clean, atomic commits with zero AI attribution trailers.

## 1. Inspect Before Staging
- Run `git status -s` and `git diff` (and `git diff --cached` if already staged).
- Never stage secrets, `.env`, build artifacts, or unrelated drive-by changes.

## 2. Write a Clean Commit Message
- Format: `<type>(<scope>): <imperative summary>` (e.g., `feat(auth): add token refresh`, `fix(wails): prevent race on close`).
- Keep the subject line under 72 characters; use body bullets only when the *why* is non-obvious.
- **Strictly NO trailers**: Never add `Co-authored-by:`, `Generated-by:`, or any AI attribution lines.

## 3. Execute & Verify
1. Stage intended files (`git add <paths>`).
2. Commit (`git commit -m "..."`).
3. Confirm with `git log -n 1 --stat` and `git status -s`.
4. Never `--amend` pushed commits or force-push unless explicitly requested.
