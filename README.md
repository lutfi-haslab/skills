# My Agent Skills Collection

Skill collection used by me for personal and professional work. It includes skills I create and maintain, plus curated skills from other sources.

The collection is intentionally broad: mobile development, coding workflows, writing, research, automation, and other repeatable tasks may be added over time.

## Current skills

| Skill | Category | Purpose |
| --- | --- | --- |
| `rn-swiftui-module-port` | Mobile development | Port React Native modules to the Project iOS SwiftUI architecture. |
| `rn-jetpack-compose-module-port` | Mobile development | Port React Native modules to the Inagov Android Jetpack Compose architecture. |

Each skill uses the `SKILL.md` directory convention, so it can be installed in Codex, Claude Code, OpenCode, and other agents that support Agent Skills.

## Installation

### Option 1 — `npx skills` (recommended, interactive)

No clone needed. Picks skills, agents, and scope (global vs project) interactively. Supports 76+ agents.

```bash
npx skills add lutfi-haslab/skills
```

You'll be prompted to:

1. Select skills to install (e.g. `rn-swiftui-module-port`, `rn-jetpack-compose-module-port`)
2. Select agents (Amp, Codex, Claude Code, Cursor, OpenCode, etc.)
3. Select scope — Global (`~/.agents/skills/`) or project-local

> Requires Node.js 18+. Uses [`skills`](https://github.com/vercel/skills) (1.5+).

### Option 2 — `install.sh` one-liner (non-interactive, CI-friendly)

No clone needed. Good for scripts, dotfiles, and CI.

```bash
# all skills → ~/.agents/skills (default, works for Codex/Claude/OpenCode via compat)
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash

# one skill only
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port

# pick destination
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --codex
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --claude
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --all

# project-local (./.agents/skills)
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --project --agents

# preview without copying
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --dry-run --all

# help
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --help
```

If you already cloned the repo, you can also run it locally:

```bash
git clone https://github.com/lutfi-haslab/skills.git ~/haslab-skills
~/haslab-skills/install.sh --all
~/haslab-skills/install.sh --skill rn-swiftui-module-port --codex
```

### Option 3 — Manual (clone + copy)

If you prefer to copy by hand:

```bash
git clone https://github.com/lutfi-haslab/skills.git ~/haslab-skills
```

Replace `rn-*` with a single skill directory when only one is needed.

**Codex** — global:

```bash
mkdir -p ~/.codex/skills
cp -R ~/haslab-skills/rn-* ~/.codex/skills/
```

Restart Codex or start a new task. Invoke with `$rn-swiftui-module-port` or `$rn-jetpack-compose-module-port`; Codex can also select it automatically.

Project-only: copy to `.codex/skills/` if the project configures it.

**Claude Code** — global:

```bash
mkdir -p ~/.claude/skills
cp -R ~/haslab-skills/rn-* ~/.claude/skills/
```

Invoke as `/rn-swiftui-module-port` or `/rn-jetpack-compose-module-port`.

Project-only:

```bash
mkdir -p .claude/skills
cp -R ~/haslab-skills/rn-* .claude/skills/
```

**OpenCode** — global:

```bash
mkdir -p ~/.config/opencode/skills
cp -R ~/haslab-skills/rn-* ~/.config/opencode/skills/
```

Per project:

```bash
mkdir -p .opencode/skills
cp -R ~/haslab-skills/rn-* .opencode/skills/
```

OpenCode also recognizes `.claude/skills/` and `.agents/skills/`, so one shared install can serve multiple agents.

**Other Agent Skills-compatible tools**:

```bash
mkdir -p ~/.agents/skills
cp -R ~/haslab-skills/rn-* ~/.agents/skills/
```

For project-local use, copy to `.agents/skills/` at the repository root when supported.

## Update or uninstall

**If installed via `npx skills`:**

```bash
npx skills add lutfi-haslab/skills   # re-run to update
# or remove via your agent's skills directory, e.g.:
rm -rf ~/.agents/skills/rn-swiftui-module-port ~/.agents/skills/rn-jetpack-compose-module-port
```

**If installed via `install.sh`:**

```bash
# update (re-run; pulls latest from GitHub when using curl | bash)
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --all
# or from a clone
git -C ~/haslab-skills pull --ff-only
~/haslab-skills/install.sh --all

# uninstall
~/haslab-skills/install.sh --uninstall --all
# or if you used curl | bash (no local clone), uninstall from a specific target:
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --uninstall --agents
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --uninstall --all
```

**Manual:**

```bash
git -C ~/haslab-skills pull --ff-only
cp -R ~/haslab-skills/rn-* ~/.codex/skills/

rm -rf ~/.codex/skills/rn-swiftui-module-port ~/.codex/skills/rn-jetpack-compose-module-port
```

Use the equivalent skill directory for Claude Code, OpenCode, or another agent.
