#!/usr/bin/env bash
set -euo pipefail

# haslab/skills installer
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --help
#   curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port --codex
#   ./install.sh --all --skill rn-jetpack-compose-module-port
#   npx skills add lutfi-haslab/skills   # alternative for first-party skills (interactive)

REPO="https://github.com/lutfi-haslab/skills.git"
AVAILABLE_SKILLS=("idds" "kanban" "rn-swiftui-module-port" "rn-jetpack-compose-module-port" "grill-me" "handoff" "find-skill" "code-review" "codebase-design" "teach" "to-questionnaire" "writing-for-agents" "wait-what" "to-spec" "research")
# Curated external skills — not vendored, fetched from source on demand.
# See curated-skills.yaml for manifest (currently empty — all Matt Pocock skills are vendored above).
CURATED_SKILLS=()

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
YES=false

info()  { printf "\033[1;34m%s\033[0m\n" "$*"; }
ok()    { printf "\033[1;32m✓ %s\033[0m\n" "$*"; }
warn()  { printf "\033[1;33m%s\033[0m\n" "$*"; }
err()   { printf "\033[1;31m%s\033[0m\n" "$*" >&2; }

# --- curated registry (keep in sync with curated-skills.yaml) ---
# Currently empty — all skills are vendored in AVAILABLE_SKILLS.
# When adding a curated (non-vendored) skill, add its case here.
is_curated() { return 1; }
curated_repo() { echo ""; }
curated_path() { echo ""; }
curated_ref() { echo "main"; }
curated_desc() { echo ""; }

usage() {
  cat <<'EOF'
haslab/skills installer — lutfi-haslab/skills

USAGE:
  install.sh [OPTIONS]
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- [OPTIONS]

OPTIONS:
  -h, --help              Show this help
  --list                  List available skills (first-party + curated) and exit
  --skill <name>          Install only this skill (repeatable)
                          e.g. --skill rn-swiftui-module-port --skill grill-me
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

CURATED SKILLS:
  Not vendored in this repo — fetched from source on install.
  Manifest: curated-skills.yaml

  grill-me — mattpocock/skills (skills/productivity/grill-me @ main, MIT)
    → fetched from https://github.com/mattpocock/skills.git

DEFAULT:
  No flags → copies all first-party skills to ~/.agents/skills (works for Codex, Claude, OpenCode via compat).
  To include curated skills, pass --skill grill-me explicitly or list no --skill to install everything.

EXAMPLES:
  # recommended for first-party (interactive picker, 76 agents + scope)
  npx skills add lutfi-haslab/skills

  # curated directly from source (no haslab install needed)
  npx skills add mattpocock/skills

  # one-liner, all first-party → ~/.agents/skills
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash

  # one-liner, include curated
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill grill-me --agents
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port --skill grill-me --all

  # one skill → Codex only
  curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port --codex

  # project-local
  ./install.sh --project --agents --skill grill-me

  # preview without copying
  ./install.sh --dry-run --all --skill grill-me

  # uninstall
  ./install.sh --uninstall --all --skill grill-me

ALTERNATIVE:
  git clone https://github.com/lutfi-haslab/skills.git ~/haslab-skills && ~/haslab-skills/install.sh --all
EOF
}

list_skills() {
  echo "First-party skills (vendored in this repo):"
  for s in "${AVAILABLE_SKILLS[@]}"; do echo "  - $s"; done
  echo ""
  echo "Curated external skills (fetched from source, see curated-skills.yaml):"
  if [ ${#CURATED_SKILLS[@]} -gt 0 ]; then
    for s in "${CURATED_SKILLS[@]}"; do
      echo "  - $s — $(curated_desc "$s")"
      echo "    source: $(curated_repo "$s") @ $(curated_ref "$s") / $(curated_path "$s")"
    done
  else
    echo "  (none)"
  fi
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

# --- resolve source for first-party ---
SOURCE_DIR=""
CLEANUP_SOURCE=false
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-}")" 2>/dev/null && pwd || pwd)"
if [[ -d "$SCRIPT_DIR/rn-swiftui-module-port" && -f "$SCRIPT_DIR/rn-swiftui-module-port/SKILL.md" ]]; then
  SOURCE_DIR="$SCRIPT_DIR"
elif [[ -n "${HASLAB_SKILLS_DIR:-}" && -d "$HASLAB_SKILLS_DIR/rn-swiftui-module-port" ]]; then
  SOURCE_DIR="$HASLAB_SKILLS_DIR"
elif [[ -d "$HOME/haslab-skills/rn-swiftui-module-port" ]]; then
  SOURCE_DIR="$HOME/haslab-skills"
else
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

# validate + split into local vs curated
VALID_LOCAL=()
VALID_CURATED=()
for s in "${SELECTED_SKILLS[@]}"; do
  if is_curated "$s"; then
    VALID_CURATED+=("$s")
  elif [[ -d "$SOURCE_DIR/$s" ]]; then
    VALID_LOCAL+=("$s")
  else
    warn "Skill not found: $s (skipped) — try --list"
  fi
done
if [[ ${#VALID_LOCAL[@]} -eq 0 && ${#VALID_CURATED[@]} -eq 0 ]]; then
  err "No valid skills selected."
  exit 1
fi

# prepare curated cache (one clone per distinct curated skill)
CURATED_CACHE=""
CURATED_SRC_DIRS=() # parallel to VALID_CURATED: resolved src path or empty on failure
if [[ ${#VALID_CURATED[@]} -gt 0 ]]; then
  if ! command -v git >/dev/null 2>&1; then
    err "git is required to fetch curated skills."
    exit 1
  fi
  CURATED_CACHE="$(mktemp -d 2>/dev/null || mktemp -d -t haslab-curated)"
  for skill in "${VALID_CURATED[@]}"; do
    repo="$(curated_repo "$skill")"
    ref="$(curated_ref "$skill")"
    subpath="$(curated_path "$skill")"
    dest_clone="$CURATED_CACHE/$skill"
    if [[ "$DRY_RUN" == true ]]; then
      echo "[dry-run] git clone --depth 1 --branch $ref $repo $dest_clone"
      echo "[dry-run] src would be $dest_clone/$subpath"
      CURATED_SRC_DIRS+=("$dest_clone/$subpath (dry-run)")
    else
      info "Fetching curated $skill — $repo @ $ref"
      if ! git clone --depth 1 --branch "$ref" "$repo" "$dest_clone" >/dev/null 2>&1; then
        warn "Branch $ref not found for $skill, trying default branch..."
        rm -rf "$dest_clone"
        git clone --depth 1 "$repo" "$dest_clone" >/dev/null 2>&1 || {
          err "Failed to clone $repo for $skill"
          CURATED_SRC_DIRS+=("")
          continue
        }
      fi
      if [[ ! -d "$dest_clone/$subpath" ]]; then
        err "Curated path not found: $subpath in $repo (skill: $skill)"
        CURATED_SRC_DIRS+=("")
      else
        ok "Fetched $skill → $dest_clone/$subpath"
        CURATED_SRC_DIRS+=("$dest_clone/$subpath")
      fi
    fi
  done
fi

cleanup() {
  [[ "$CLEANUP_SOURCE" == true && -n "${SOURCE_DIR:-}" ]] && rm -rf "$SOURCE_DIR"
  [[ -n "${CURATED_CACHE:-}" && -d "$CURATED_CACHE" ]] && rm -rf "$CURATED_CACHE"
  return 0
}
trap cleanup EXIT

# --- uninstall ---
if [[ "$UNINSTALL" == true ]]; then
  for target in "${TARGETS[@]}"; do
    for skill in "${VALID_LOCAL[@]}" "${VALID_CURATED[@]}"; do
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
  exit 0
fi

# --- install ---
echo ""
info "haslab/skills installer"
[[ ${#VALID_LOCAL[@]} -gt 0 ]] && echo "  First-party: ${VALID_LOCAL[*]}"
[[ ${#VALID_CURATED[@]} -gt 0 ]] && echo "  Curated    : ${VALID_CURATED[*]}"
echo "  Targets    : ${TARGETS[*]}"
[[ "$DRY_RUN" == true ]] && warn "DRY RUN — no files will be copied"
echo ""

for target in "${TARGETS[@]}"; do
  if [[ "$DRY_RUN" == true ]]; then
    echo "[dry-run] mkdir -p $target"
  else
    mkdir -p "$target"
  fi
  # local
  if [[ ${#VALID_LOCAL[@]:-0} -gt 0 ]]; then
    for skill in "${VALID_LOCAL[@]}"; do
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
  fi
  # curated
  if [[ ${#VALID_CURATED[@]:-0} -gt 0 ]]; then
    for idx in "${!VALID_CURATED[@]}"; do
      skill="${VALID_CURATED[$idx]}"
      src="${CURATED_SRC_DIRS[$idx]}"
      dest="$target/$skill"
      if [[ -z "$src" ]]; then
        warn "Skipping $skill (fetch failed)"
        continue
      fi
      if [[ "$DRY_RUN" == true ]]; then
        echo "[dry-run] cp -R $src → $dest  (curated: $(curated_repo "$skill"))"
      else
        rm -rf "$dest"
        cp -R "$src" "$dest"
        ok "$skill → $dest (curated: $(curated_repo "$skill") @ $(curated_ref "$skill"))"
      fi
    done
  fi
done

echo ""
ok "Done! Restart your agent or start a new session to load the skills."
echo "  Tip: npx skills add lutfi-haslab/skills  # first-party, interactive picker (76 agents)"
echo "       npx skills add mattpocock/skills     # curated grill-me directly from source"
echo "  Invoke: \$rn-swiftui-module-port  /  \$rn-jetpack-compose-module-port (Codex)"
echo "          /rn-swiftui-module-port  (Claude Code)  /  /grilling (grill-me)"
