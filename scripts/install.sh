#!/usr/bin/env bash
set -euo pipefail

AGENT="codex"
SCOPE="user"
CODEX_SKILLS_DIR="${CODEX_HOME:-$HOME/.codex}/skills"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_ROOT="${TMPDIR:-/tmp}/batuktech-codex-super-skills"

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 1
  fi
}

install_local_skill() {
  local path="$1"
  local name="$2"

  if [ -d "$CODEX_SKILLS_DIR/$name" ]; then
    echo "skip existing: $name"
    return 0
  fi

  echo "install: $name"
  gh skill install "$path" "$name" --from-local --agent "$AGENT" --scope "$SCOPE"
}

clone_or_update() {
  local url="$1"
  local dir="$2"

  mkdir -p "$TMP_ROOT"
  if [ -d "$dir/.git" ]; then
    git -C "$dir" fetch --depth=1 origin main || true
    git -C "$dir" checkout --force FETCH_HEAD || true
  else
    git clone --depth=1 "$url" "$dir"
  fi
}

append_global_rules() {
  local target="${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
  local template="$REPO_ROOT/templates/AGENTS_GLOBAL.md"

  mkdir -p "$(dirname "$target")"
  if [ -f "$target" ] && grep -Fq "# Global Codex Super Agent Rules" "$target"; then
    echo "skip existing global instructions: $target"
    return 0
  fi

  echo "append global instructions: $target"
  {
    if [ -s "$target" ]; then
      printf "\n\n"
    fi
    cat "$template"
  } >> "$target"
}

need_cmd git
need_cmd gh

echo "Installing Batuktech Codex Super Skills"
echo "Target: --agent $AGENT --scope $SCOPE"
echo

OPENAI_DIR="$TMP_ROOT/openai-skills"
COMPOSIO_DIR="$TMP_ROOT/awesome-codex-skills"

clone_or_update "https://github.com/openai/skills.git" "$OPENAI_DIR"
clone_or_update "https://github.com/ComposioHQ/awesome-codex-skills.git" "$COMPOSIO_DIR"

OPENAI_SKILLS=(
  figma
  figma-code-connect-components
  figma-create-design-system-rules
  figma-create-new-file
  figma-generate-design
  figma-generate-library
  figma-implement-design
  figma-use
  playwright
  playwright-interactive
  screenshot
  cloudflare-deploy
  netlify-deploy
  render-deploy
  vercel-deploy
  security-best-practices
  security-ownership-map
  security-threat-model
  sentry
  gh-address-comments
  gh-fix-ci
  yeet
  openai-docs
  pdf
  jupyter-notebook
  chatgpt-apps
  cli-creator
  aspnet-core
)

COMPOSIO_SKILLS=(
  changelog-generator
  codebase-migrate
  mcp-builder
  datadog-logs
  issue-triage
  deploy-pipeline
)

for skill in "${OPENAI_SKILLS[@]}"; do
  install_local_skill "$OPENAI_DIR/skills/.curated/$skill" "$skill"
done

for skill in "${COMPOSIO_SKILLS[@]}"; do
  install_local_skill "$COMPOSIO_DIR/$skill" "$skill"
done

for path in "$REPO_ROOT"/skills/*; do
  [ -d "$path" ] || continue
  install_local_skill "$path" "$(basename "$path")"
done

append_global_rules

echo
echo "Done. Restart Codex to load newly installed skills."

