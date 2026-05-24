# Batuktech Super Agent Skills

Ready-to-use multi-agent skill pack by **Batuktech**.

This repository helps turn supported AI coding agents into broad software engineering assistants for product design, frontend, backend, APIs, GraphQL, databases, microservices, DevOps, debugging, security, Git, testing, AI apps, and documentation.

It installs:

- Official OpenAI curated skills from `openai/skills`
- Selected trusted Composio skills from `ComposioHQ/awesome-codex-skills`
- Batuktech fallback meta-skills included in this repo
- Optional Codex global instructions in `~/.codex/AGENTS.md` when `codex` is one of the selected agents

The repository name still includes `codex` for compatibility with the original release, but the installer supports all agents accepted by `gh skill install`.

## Quick Install for All Supported Agents

```bash
git clone https://github.com/Batuktech/batuktech-codex-super-skills.git
cd batuktech-codex-super-skills
./scripts/install.sh
```

By default, the installer uses:

```bash
AGENTS=all
SCOPE=user
```

Restart your agent application or CLI after installation so new skills are loaded.

## Install for One Agent

Codex only:

```bash
AGENTS=codex ./scripts/install.sh
```

Claude Code only:

```bash
AGENTS=claude-code ./scripts/install.sh
```

Cursor only:

```bash
AGENTS=cursor ./scripts/install.sh
```

## Install for Selected Agents

Use a space-separated or comma-separated list:

```bash
AGENTS="codex claude-code cursor windsurf" ./scripts/install.sh
```

```bash
AGENTS=codex,claude-code,cursor,windsurf ./scripts/install.sh
```

## Supported Agents

The installer supports the same agent IDs as `gh skill install`:

- `github-copilot`
- `claude-code`
- `cursor`
- `codex`
- `gemini-cli`
- `antigravity`
- `adal`
- `amp`
- `augment`
- `bob`
- `cline`
- `codebuddy`
- `command-code`
- `continue`
- `cortex-code`
- `crush`
- `deepagents`
- `droid`
- `firebender`
- `goose`
- `iflow-cli`
- `junie`
- `kilo`
- `kimi-cli`
- `kiro-cli`
- `kode`
- `mcpjam`
- `mistral-vibe`
- `mux`
- `neovate`
- `openclaw`
- `opencode`
- `openhands`
- `pi`
- `pochi`
- `qoder`
- `qwen-code`
- `replit`
- `roo`
- `trae`
- `trae-cn`
- `universal`
- `warp`
- `windsurf`
- `zencoder`

Confirm your local GitHub CLI supports these values:

```bash
gh skill install --help
```

## Requirements

- Git
- GitHub CLI `gh`
- Bash
- At least one supported agent installed locally

Check:

```bash
git --version
gh --version
gh skill install --help
```

GitHub login is recommended for `gh skill search`, PR work, and CI work:

```bash
gh auth login
```

The installer can still install public skills from cloned public repositories without GitHub login in many environments.

## What Gets Installed

### Design, UI, and Figma

- `figma`
- `figma-use`
- `figma-implement-design`
- `figma-generate-design`
- `figma-generate-library`
- `figma-create-new-file`
- `figma-create-design-system-rules`
- `figma-code-connect-components`
- `super-design-product-skill`

### Frontend and Testing

- `playwright`
- `playwright-interactive`
- `screenshot`
- `super-frontend-engineer-skill`

### Backend and APIs

- `aspnet-core`
- `cli-creator`
- `super-backend-api-skill`

### GraphQL and Apollo

- `super-graphql-architect-skill`

### Databases

- `super-database-engineer-skill`

### Microservices and Architecture

- `codebase-migrate`
- `super-microservice-architect-skill`

### DevOps and Infrastructure

- `cloudflare-deploy`
- `vercel-deploy`
- `netlify-deploy`
- `render-deploy`
- `deploy-pipeline`
- `super-devops-server-skill`

### Debugging and Observability

- `sentry`
- `datadog-logs`
- `super-debugger-skill`

### Security

- `security-best-practices`
- `security-threat-model`
- `security-ownership-map`
- `super-security-review-skill`

### Git, PRs, CI, and Releases

- `gh-address-comments`
- `gh-fix-ci`
- `yeet`
- `changelog-generator`
- `issue-triage`
- `super-git-manager-skill`

### AI, LLM Apps, MCP, and Docs

- `openai-docs`
- `chatgpt-apps`
- `mcp-builder`
- `jupyter-notebook`
- `pdf`

## Install Only Batuktech Custom Skills

For all supported agents:

```bash
for agent in codex claude-code cursor windsurf; do
  for skill in skills/*; do
    name="$(basename "$skill")"
    gh skill install "$skill" "$name" --from-local --agent "$agent" --scope user
  done
done
```

For one agent:

```bash
AGENT=codex
for skill in skills/*; do
  name="$(basename "$skill")"
  gh skill install "$skill" "$name" --from-local --agent "$AGENT" --scope user
done
```

## Install One Skill

Example for Codex:

```bash
gh skill install ./skills/super-devops-server-skill super-devops-server-skill --from-local --agent codex --scope user
```

Example for Claude Code:

```bash
gh skill install ./skills/super-devops-server-skill super-devops-server-skill --from-local --agent claude-code --scope user
```

## Verify Installation

For Codex:

```bash
find ~/.codex/skills -maxdepth 2 -name SKILL.md | sort
grep -n "Global Super Agent Rules" ~/.codex/AGENTS.md
```

For other agents, inspect the user-scope skill directory used by your agent or rerun:

```bash
gh skill install --help
```

## Test Prompts

Try these after restarting your agent:

- "Use my design and frontend skills to create a premium SaaS dashboard UI."
- "Use my backend and database skills to design a multi-tenant API."
- "Use my GraphQL skills to debug Apollo Federation composition errors."
- "Use my DevOps skills to create Ubuntu VPS deployment instructions with Docker, Nginx, SSL, and rollback."
- "Use my debugger skills to diagnose why my domain returns 502 through Nginx."
- "Use my microservice architecture skills to split this monolith safely."
- "Use my Git manager skills to review this branch and prepare a clean PR."

## Publish Your Own Copy

If you cloned or generated this repo locally and want to publish it:

```bash
gh auth login
git init
git add .
git commit -m "chore: publish Batuktech super agent skills"
gh repo create batuktech-codex-super-skills --public --source=. --remote=origin --push
```

If the repo already exists:

```bash
git remote add origin https://github.com/Batuktech/batuktech-codex-super-skills.git
git branch -M main
git push -u origin main
```

## Notes

- Third-party skills are installed from their upstream repositories and remain governed by their upstream licenses.
- Batuktech custom fallback skills live under `skills/`.
- The installer skips existing skills when `gh skill install` reports an existing destination.
- The installer appends Codex global instructions only when `codex` is selected and the marker is not already present.
- Other agents may use their own global instruction files; copy `templates/AGENTS_GLOBAL.md` into the relevant place for your agent if desired.
- Review any installed skill before use, especially if you fork or modify this pack.
