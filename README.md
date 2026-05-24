# Batuktech Codex Super Skills

Ready-to-use Codex skill pack by **Batuktech**.

This repository helps turn Codex into a broad software engineering assistant for product design, frontend, backend, APIs, GraphQL, databases, microservices, DevOps, debugging, security, Git, testing, AI apps, and documentation.

It installs:

- Official OpenAI curated skills from `openai/skills`
- Selected trusted Composio skills from `ComposioHQ/awesome-codex-skills`
- Batuktech fallback meta-skills included in this repo
- Optional global Codex instructions in `~/.codex/AGENTS.md`

All installs target Codex globally:

```bash
--agent codex --scope user
```

## Quick Install

```bash
git clone https://github.com/Batuktech/batuktech-codex-super-skills.git
cd batuktech-codex-super-skills
./scripts/install.sh
```

Restart Codex after installation so new skills are loaded.

## Requirements

- Codex CLI
- Git
- GitHub CLI `gh`
- Bash

Check:

```bash
codex --version
git --version
gh --version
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

```bash
for skill in skills/*; do
  name="$(basename "$skill")"
  gh skill install "$skill" "$name" --from-local --agent codex --scope user
done
```

## Install One Skill

Example:

```bash
gh skill install ./skills/super-devops-server-skill super-devops-server-skill --from-local --agent codex --scope user
```

## Verify Installation

```bash
find ~/.codex/skills -maxdepth 2 -name SKILL.md | sort
grep -n "Global Codex Super Agent Rules" ~/.codex/AGENTS.md
```

## Test Prompts

Try these after restarting Codex:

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
git commit -m "chore: publish Batuktech Codex super skills"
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
- The installer skips skills that already exist in `~/.codex/skills`.
- The installer appends global instructions only if the marker is not already present.
- Review any installed skill before use, especially if you fork or modify this pack.

