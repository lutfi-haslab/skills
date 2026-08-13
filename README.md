# My Agent Skills Collection

Skill collection used by me for personal and professional work. It includes skills I create and maintain, plus curated skills from other sources.

The collection is intentionally broad: mobile development, coding workflows, writing, research, automation, and other repeatable tasks may be added over time.

Each skill uses the `SKILL.md` directory convention, so it can be installed in Codex, Claude Code, OpenCode, and other agents that support Agent Skills.

## Current skills

### First-party (vendored in this repo)

| Skill | Category | Purpose |
| --- | --- | --- |
| `rn-swiftui-module-port` | Mobile development | Port React Native modules to the Project iOS SwiftUI architecture. |
| `rn-jetpack-compose-module-port` | Mobile development | Port React Native modules to the Inagov Android Jetpack Compose architecture. |

### Curated (external — linked, not vendored)

Not copied into this repo. Installed on demand from source; manifest is [`curated-skills.yaml`](./curated-skills.yaml).

| Skill | Category | Purpose | Source |
| --- | --- | --- | --- |
| `grill-me` | Productivity | A relentless interview to sharpen a plan or design (`/grilling`). | [`mattpocock/skills`](https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me) `skills/productivity/grill-me @ main` (MIT) |

> `grill-me` source declaration:
> ```yaml
> - name: grill-me
>   source:
>     type: git
>     repository: https://github.com/mattpocock/skills.git
>     path: skills/productivity/grill-me
>     ref: main
> ```
> Full manifest with license/homepage/invocation: [`curated-skills.yaml`](./curated-skills.yaml).

## Installation

### Option 1 — `npx skills` (recommended, interactive)

No clone needed. Picks skills, agents, and scope (global vs project) interactively. Supports 76+ agents.

**First-party (this repo):**

```bash
npx skills add lutfi-haslab/skills
```

You'll be prompted to select skills (`rn-*`), agents (Amp, Codex, Claude Code, Cursor, OpenCode, etc.), and scope (Global `~/.agents/skills/` vs project-local).

**Curated — install directly from source (no haslab needed):**

```bash
npx skills add mattpocock/skills
# then pick grill-me in the picker
```

> Requires Node.js 18+. Uses [`skills`](https://github.com/vercel/skills) (1.5+).

### Option 2 — `install.sh` one-liner (non-interactive, CI-friendly)

No clone needed. Good for scripts, dotfiles, and CI. Handles both first-party and curated (curated is fetched from source on demand, not vendored).

```bash
# all first-party → ~/.agents/skills (default, works for Codex/Claude/OpenCode via compat)
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash

# curated grill-me
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill grill-me --agents

# mix first-party + curated → all agents
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill rn-swiftui-module-port --skill grill-me --all

# pick destination
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill grill-me --codex
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --claude
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --all

# project-local (./.agents/skills)
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --project --agents --skill grill-me

# list everything this installer knows about
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --list

# preview without copying
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --dry-run --all --skill grill-me

# help
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --help
```

If you already cloned the repo, you can also run it locally:

```bash
git clone https://github.com/lutfi-haslab/skills.git ~/haslab-skills
~/haslab-skills/install.sh --list
~/haslab-skills/install.sh --all
~/haslab-skills/install.sh --skill grill-me --agents
```

### Option 3 — Manual (clone + copy)

First-party only. Curated skills are not vendored, so install them via Option 1 or 2 above.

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

## Curated skills — how it works

- This repo **does not vendor** curated skills. `grill-me` stays in `mattpocock/skills`.
- The link is declared in [`curated-skills.yaml`](./curated-skills.yaml) in the format you suggested:
  ```yaml
  - name: grill-me
    source:
      type: git
      repository: https://github.com/mattpocock/skills.git
      path: skills/productivity/grill-me
      ref: main
  ```
- `install.sh` reads that manifest (registry in the script, kept in sync) and `git clone --depth 1` the source at install time, then copies `skills/productivity/grill-me` to the chosen target (`~/.agents/skills/grill-me`, etc.). No local copy is committed.
- `npx skills add mattpocock/skills` does the same directly from the source repo — no haslab involvement needed.

To add another curated skill, append to `curated-skills.yaml` and add its `case` in `install.sh` (`is_curated` / `curated_repo` / `curated_path` / `curated_ref` / `CURATED_SKILLS`). Then document it in the table above.

## Update or uninstall

**If installed via `npx skills`:**

```bash
npx skills add lutfi-haslab/skills   # re-run to update first-party
npx skills add mattpocock/skills     # re-run to update grill-me
# or remove manually, e.g.:
rm -rf ~/.agents/skills/rn-swiftui-module-port ~/.agents/skills/rn-jetpack-compose-module-port ~/.agents/skills/grill-me
```

**If installed via `install.sh`:**

```bash
# update (re-run; pulls latest from GitHub when using curl | bash)
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --all
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --skill grill-me --agents
# or from a clone
git -C ~/haslab-skills pull --ff-only
~/haslab-skills/install.sh --all
~/haslab-skills/install.sh --skill grill-me --agents

# uninstall
~/haslab-skills/install.sh --uninstall --all
~/haslab-skills/install.sh --uninstall --skill grill-me --agents
# or if you used curl | bash (no local clone):
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --uninstall --agents --skill grill-me
curl -fsSL https://raw.githubusercontent.com/lutfi-haslab/skills/main/install.sh | bash -s -- --uninstall --all
```

**Manual:**

```bash
git -C ~/haslab-skills pull --ff-only
cp -R ~/haslab-skills/rn-* ~/.codex/skills/

rm -rf ~/.codex/skills/rn-swiftui-module-port ~/.codex/skills/rn-jetpack-compose-module-port ~/.agents/skills/grill-me
```

Use the equivalent skill directory for Claude Code, OpenCode, or another agent.
