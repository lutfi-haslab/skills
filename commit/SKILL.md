---
name: commit
description: "Create clean, atomic Git commits using Conventional Commits with strictly NO Co-authored-by or AI attribution trailers. Inspects diff, prevents accidental secret/artifact commits, and verifies git log."
disable-model-invocation: true
---

# Commit

Create clean, atomic Git commits with zero AI attribution trailers.

## 1. Inspect Before Staging
1. Run `git status -s` and `git diff` (plus `git diff --cached` if anything is already staged).
2. **Safety check**: Never stage secrets (`.env`, API keys, private keys), OS/build artifacts (`.DS_Store`, `dist/`, `node_modules/`), or unrelated drive-by edits.
3. If the working tree mixes unrelated concerns, split into separate atomic commits or ask before staging everything.

## 2. Craft the Commit Message
- **Format**: `<type>(<scope>): <imperative summary>`
  - Common types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`.
  - Keep the subject line under 72 characters, lowercase, no trailing period.
- **Body (optional)**: Add concise bullet points only when the *why* or blast radius is non-obvious.
- **Strictly NO trailers**: Never add `Co-authored-by:`, `Signed-off-by:` (unless requested), `Generated-by:`, or any AI attribution lines.

## 3. Execute & Verify
1. Stage the intended paths: `git add <paths>`.
2. Commit: `git commit -m "<subject>"` (or with `-m "<body>"` if needed).
3. Verify with `git log -n 1 --stat` and `git status -s`.
4. **Safety rule**: Never `--amend` already-pushed commits or `git push --force` unless explicitly requested by the user.
