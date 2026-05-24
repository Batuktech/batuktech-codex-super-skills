#!/usr/bin/env bash
set -euo pipefail

SCOPE="${SCOPE:-user}"
AGENTS_INPUT="${AGENTS:-all}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_ROOT="${TMPDIR:-/tmp}/batuktech-codex-super-skills"

ALL_AGENTS=(
  github-copilot
  claude-code
  cursor
  codex
  gemini-cli
  antigravity
  adal
  amp
  augment
  bob
  cline
  codebuddy
  command-code
  continue
  cortex-code
  crush
  deepagents
  droid
  firebender
  goose
  iflow-cli
  junie
  kilo
  kimi-cli
  kiro-cli
  kode
  mcpjam
  mistral-vibe
  mux
  neovate
  openclaw
  opencode
  openhands
  pi
  pochi
  qoder
  qwen-code
  replit
  roo
  trae
  trae-cn
  universal
  warp
  windsurf
  zencoder
)

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 1
  fi
}

normalize_agents() {
  local normalized
  normalized="$(printf '%s' "$AGENTS_INPUT" | tr ',' ' ')"

  if [ "$normalized" = "all" ]; then
    TARGET_AGENTS=("${ALL_AGENTS[@]}")
  else
    # shellcheck disable=SC2206
    TARGET_AGENTS=($normalized)
  fi
}

agent_selected() {
  local wanted="$1"
  local agent

  for agent in "${TARGET_AGENTS[@]}"; do
    if [ "$agent" = "$wanted" ]; then
      return 0
    fi
  done

  return 1
}

install_local_skill_for_agent() {
  local path="$1"
  local name="$2"
  local agent="$3"
  local output
  local status

  echo "install: $name -> $agent"
  set +e
  output="$(gh skill install "$path" "$name" --from-local --agent "$agent" --scope "$SCOPE" 2>&1)"
  status=$?
  set -e

  if [ "$status" -eq 0 ]; then
    printf '%s\n' "$output"
    return 0
  fi

  if printf '%s\n' "$output" | grep -Eiq 'already exists|exists at|would overwrite|destination.*exists'; then
    echo "skip existing: $name -> $agent"
    return 0
  fi

  printf '%s\n' "$output" >&2
  return "$status"
}

install_local_skill() {
  local path="$1"
  local name="$2"
  local agent

  for agent in "${TARGET_AGENTS[@]}"; do
    install_local_skill_for_agent "$path" "$name" "$agent"
  done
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

  if ! agent_selected codex; then
    echo "skip Codex global instructions because codex is not in AGENTS"
    return 0
  fi

  mkdir -p "$(dirname "$target")"
  if [ -f "$target" ] && grep -Fq "# Global Super Agent Rules" "$target"; then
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
normalize_agents

if [ "${#TARGET_AGENTS[@]}" -eq 0 ]; then
  echo "No agents selected. Set AGENTS=all, AGENTS=codex, or AGENTS='codex claude-code cursor'." >&2
  exit 1
fi

echo "Installing Batuktech Super Agent Skills"
echo "Scope: $SCOPE"
echo "Agents: ${TARGET_AGENTS[*]}"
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
echo "Done. Restart your agent application or CLI to load newly installed skills."
