#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS=(
  architect
  change-request
  commit
  create-skill
  debug
  design
  deslop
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
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
  "$HOME/.omp/skills"
  "$HOME/.pi/skills"
  "$HOME/.opencode/skills"
  "$HOME/.windsurf/skills"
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

# Forge ADE: preserve default & project-hash folders, replace curated skills
FORGE_TARGET="$HOME/.forge-ade/skills"
mkdir -p "$FORGE_TARGET"
rm -rf "$FORGE_TARGET/open-design" "$FORGE_TARGET/open-design-hyperframes" "$FORGE_TARGET/open-design-slides"
for s in "${SKILLS[@]}"; do
  rm -rf "$FORGE_TARGET/$s"
  cp -R "$REPO_DIR/$s" "$FORGE_TARGET/"
done
echo "✓ $FORGE_TARGET (project folders preserved)"

echo "Done! All agent skill directories are up to date."
