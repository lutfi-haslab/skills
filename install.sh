#!/usr/bin/env bash
set -euo pipefail

# haslab/skills installer
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --help
#   curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port --codex
#   ./install.sh --all --skill rn-jetpack-compose-module-port
#   npx skills add lutfi-haslab/skills   # alternative (interactive, recommended)

REPO="https://github.com/lutfi-haslab/skills.git"
AVAILABLE_SKILLS=("rn-swiftui-module-port" "rn-jetpack-compose-module-port")

# destinations
DEST_CODEX="$HOME/.codex/skills"
DEST_CLAUDE="$HOME/.claude/skills"
DEST_OPENCODE="$HOME/.config/opencode/skills"
DEST_AGENTS="$HOME/.agents/skills"

# defaults
SELECTED_SKILLS=()
TARGETS=()
PROJECT_MODE=false
CUSTOM_TARGET=""
DRY_RUN=false
UNINSTALL=false

info()  { printf "\033[1;34m%s\033[0m\n" "$*"; }
ok()    { printf "\033[1;32m✓ %s\033[0m\n" "$*"; }
warn()  { printf "\033[1;33m%s\033[0m\n" "$*"; }
err()   { printf "\033[1;31m%s\033[0m\n" "$*" >&2; }

usage() {
  cat <<'EOF'
haslab/skills installer — lutfi-haslab/skills

USAGE:
  install.sh [OPTIONS]
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- [OPTIONS]

OPTIONS:
  -h, --help              Show this help
  --list                  List available skills and exit
  --skill <name>          Install only this skill (repeatable)
                          e.g. --skill rn-swiftui-module-port
  --codex                 Install to Codex (~/.codex/skills)
  --claude                Install to Claude Code (~/.claude/skills)
  --opencode              Install to OpenCode (~/.config/opencode/skills)
  --agents                Install to ~/.agents/skills (default, cross-tool)
  --all                   Install to all of the above
  --project               Install to project-local .agents/skills (or .codex/.claude/.opencode with flag)
  --target <path>         Custom target directory
  --uninstall             Remove installed skills from targets
  --dry-run               Print what would be done without copying
  -y, --yes               Skip confirmation (for CI)

DEFAULT:
  No flags → copies all skills to ~/.agents/skills (works for Codex, Claude, OpenCode via compat)

EXAMPLES:
  # recommended (interactive, picks skills + 76 agents + scope)
  npx skills add lutfi-haslab/skills

  # one-liner, all skills → ~/.agents/skills
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash

  # one skill → Codex only
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port --codex

  # project-local
  ./install.sh --project --agents

  # uninstall
  ./install.sh --uninstall --all

ALTERNATIVE:
  git clone https://github.com/lutfi-haslab/skills.git ~/haslab-skills && ~/haslab-skills/install.sh --all
EOF
}

list_skills() {
  echo "Available skills:"
  for s in "${AVAILABLE_SKILLS[@]}"; do echo "  - $s"; done
}

# --- parse args ---
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help) usage; exit 0 ;;
    --list) list_skills; exit 0 ;;
    --skill) SELECTED_SKILLS+=("$2"); shift 2 ;;
    --skill=*) SELECTED_SKILLS+=("${1#*=}"); shift ;;
    --codex) TARGETS+=("$DEST_CODEX"); shift ;;
    --claude) TARGETS+=("$DEST_CLAUDE"); shift ;;
    --opencode) TARGETS+=("$DEST_OPENCODE"); shift ;;
    --agents) TARGETS+=("$DEST_AGENTS"); shift ;;
    --all) TARGETS+=("$DEST_CODEX" "$DEST_CLAUDE" "$DEST_OPENCODE" "$DEST_AGENTS"); shift ;;
    --project) PROJECT_MODE=true; shift ;;
    --target) CUSTOM_TARGET="$2"; shift 2 ;;
    --target=*) CUSTOM_TARGET="${1#*=}"; shift ;;
    --dry-run) DRY_RUN=true; shift ;;
    --uninstall) UNINSTALL=true; shift ;;
    -y|--yes) YES=true; shift ;;
    --) shift; break ;;
    *) err "Unknown option: $1 (see --help)"; exit 1 ;;
  esac
done

# defaults
if [[ ${#SELECTED_SKILLS[@]} -eq 0 ]]; then
  SELECTED_SKILLS=("${AVAILABLE_SKILLS[@]}")
fi
if [[ -n "$CUSTOM_TARGET" ]]; then
  TARGETS=("$CUSTOM_TARGET")
elif [[ ${#TARGETS[@]} -eq 0 ]]; then
  if [[ "$PROJECT_MODE" == true ]]; then
    TARGETS=(".agents/skills")
  else
    TARGETS=("$DEST_AGENTS")
  fi
else
  # handle --project modifier for named targets
  if [[ "$PROJECT_MODE" == true ]]; then
    MAPPED=()
    for t in "${TARGETS[@]}"; do
      case "$t" in
        "$DEST_CODEX") MAPPED+=(".codex/skills") ;;
        "$DEST_CLAUDE") MAPPED+=(".claude/skills") ;;
        "$DEST_OPENCODE") MAPPED+=(".opencode/skills") ;;
        "$DEST_AGENTS") MAPPED+=(".agents/skills") ;;
        *) MAPPED+=("$t") ;;
      esac
    done
    TARGETS=("${MAPPED[@]}")
  fi
fi

# --- resolve source ---
SOURCE_DIR=""
CLEANUP_SOURCE=false
# if run from repo checkout, use local dir
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-}")" 2>/dev/null && pwd || pwd)"
if [[ -d "$SCRIPT_DIR/rn-swiftui-module-port" && -f "$SCRIPT_DIR/rn-swiftui-module-port/SKILL.md" ]]; then
  SOURCE_DIR="$SCRIPT_DIR"
elif [[ -n "${HASLAB_SKILLS_DIR:-}" && -d "$HASLAB_SKILLS_DIR/rn-swiftui-module-port" ]]; then
  SOURCE_DIR="$HASLAB_SKILLS_DIR"
elif [[ -d "$HOME/haslab-skills/rn-swiftui-module-port" ]]; then
  SOURCE_DIR="$HOME/haslab-skills"
else
  # clone to temp (for curl | bash)
  if ! command -v git >/dev/null 2>&1; then
    err "git is required to fetch skills. Install git or: git clone $REPO ~/haslab-skills"
    exit 1
  fi
  SOURCE_DIR="$(mktemp -d 2>/dev/null || mktemp -d -t haslab-skills)"
  CLEANUP_SOURCE=true
  info "Fetching $REPO ..."
  git clone --depth 1 "$REPO" "$SOURCE_DIR" >/dev/null 2>&1
  ok "Cloned to $SOURCE_DIR"
fi

# validate skills
VALID_SKILLS=()
for s in "${SELECTED_SKILLS[@]}"; do
  if [[ -d "$SOURCE_DIR/$s" ]]; then
    VALID_SKILLS+=("$s")
  else
    warn "Skill not found: $s (skipped)"
  fi
done
if [[ ${#VALID_SKILLS[@]} -eq 0 ]]; then
  err "No valid skills selected."
  exit 1
fi

# --- uninstall ---
if [[ "$UNINSTALL" == true ]]; then
  for target in "${TARGETS[@]}"; do
    for skill in "${VALID_SKILLS[@]}"; do
      dest="$target/$skill"
      if [[ -d "$dest" ]]; then
        if [[ "$DRY_RUN" == true ]]; then
          echo "[dry-run] rm -rf $dest"
        else
          rm -rf "$dest"
          ok "Removed $dest"
        fi
      else
        warn "Not installed: $dest"
      fi
    done
  done
  [[ "$CLEANUP_SOURCE" == true ]] && rm -rf "$SOURCE_DIR"
  exit 0
fi

# --- install ---
echo ""
info "haslab/skills installer"
echo "  Skills : ${VALID_SKILLS[*]}"
echo "  Targets: ${TARGETS[*]}"
[[ "$DRY_RUN" == true ]] && warn "DRY RUN — no files will be copied"
echo ""

for target in "${TARGETS[@]}"; do
  if [[ "$DRY_RUN" == true ]]; then
    echo "[dry-run] mkdir -p $target"
  else
    mkdir -p "$target"
  fi
  for skill in "${VALID_SKILLS[@]}"; do
    src="$SOURCE_DIR/$skill"
    dest="$target/$skill"
    if [[ "$DRY_RUN" == true ]]; then
      echo "[dry-run] cp -R $src → $dest"
    else
      rm -rf "$dest"
      cp -R "$src" "$dest"
      ok "$skill → $dest"
    fi
  done
done

[[ "$CLEANUP_SOURCE" == true ]] && rm -rf "$SOURCE_DIR"

echo ""
ok "Done! Restart your agent or start a new session to load the skills."
echo "  Tip: npx skills add lutfi-haslab/skills  # interactive picker (76 agents)"
echo "  Invoke: \$rn-swiftui-module-port  /  \$rn-jetpack-compose-module-port (Codex)"
echo "          /rn-swiftui-module-port  (Claude Code)"
