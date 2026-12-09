#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS=(
  architect
  change-request
  cn-harness
  commit
  create-skill
  debug
  deepseek-harness
  design
  deslop
  glm-harness
  handoff
  idds
  interrogate
  kanban
  lutfi-mode
  review
)

TARGETS=(
  "$HOME/.agents/skills"
  "$HOME/.gemini/antigravity-cli/skills"
  "$HOME/.gemini/config/skills"
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
  "$HOME/.omp/skills"
  "$HOME/.pi/skills"
  "$HOME/.opencode/skills"
  "$HOME/.windsurf/skills"
  "$HOME/.forge-ade/skills"
)

echo "Syncing ${#SKILLS[@]} skills from $REPO_DIR ..."

for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
  find "$target" -mindepth 1 -maxdepth 1 ! -name '.system' -exec rm -rf {} +
  for s in "${SKILLS[@]}"; do
    cp -R "$REPO_DIR/$s" "$target/"
  done
  echo "✓ $target"
done

echo "Done! All agent skill directories are up to date."
