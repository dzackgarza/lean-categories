#!/usr/bin/env bash
# Provision the toolchain-bundled Lean Beam skill/MCP for the selected harness.
# The skill is fetched from the exact source commit reported by the pinned
# `lean-beam`, never from this repository and never from an ambient Beam install.
# MCP registration is emitted/performed with the harness' own command; no server
# is vendored into the mathematical library.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/beam-env.sh

usage() {
  cat <<'EOF'
Usage:
  scripts/setup-beam.sh [--skill opencode|codex|claude|pi|vibe|agy|all] [--mcp opencode|codex|claude|agy|vibe] [--check] [--install-mcp]

The official Lean Beam skill is installed from the exact commit reported by
the pinned toolchain's `lean-beam version`. --check reports harness discovery
through `lean-beam doctor clients`. MCP registration is printed by default;
--install-mcp calls the harness command where supported.
EOF
}

skill_targets=()
mcp_targets=()
check_only=false
install_mcp=false
while [ $# -gt 0 ]; do
  case "$1" in
    --skill) skill_targets+=("${2:?missing skill target}"); shift 2 ;;
    --mcp) mcp_targets+=("${2:?missing mcp target}"); shift 2 ;;
    --check) check_only=true; shift ;;
    --install-mcp) install_mcp=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "setup-beam: unknown argument: $1" >&2; usage >&2; exit 2 ;;
  esac
done

source_commit="$("$BEAM_BIN" version | sed -n 's/^source commit: //p' | head -1)"
[ -n "$source_commit" ] || { echo "setup-beam: cannot identify pinned Beam source commit" >&2; exit 1; }
upstream="https://raw.githubusercontent.com/leanprover/lean-beam/$source_commit/skills/lean-beam"
skill_cache="$beam_env_root/.tmp/lean-beam-upstream-$source_commit"
skill_src="$skill_cache/skills/lean-beam"

fetch_skill() {
  [ -f "$skill_src/SKILL.md" ] && return 0
  mkdir -p "$skill_src/agents" "$skill_src/references"
  curl -fsSL "$upstream/SKILL.md" -o "$skill_src/SKILL.md"
  curl -fsSL "$upstream/agents/openai.yaml" -o "$skill_src/agents/openai.yaml"
  for ref in anti-patterns.md commit-speculative.md feedback.md lean-run-at-semantics.md mcts-search.md setup-and-recovery.md trust-and-validation.md workflow-details.md; do
    curl -fsSL "$upstream/references/$ref" -o "$skill_src/references/$ref"
  done
}

skill_dir() {
  case "$1" in
    codex) echo "$HOME/.agents/skills/lean-beam" ;;
    claude) echo "$HOME/.claude/skills/lean-beam" ;;
    opencode) echo "$HOME/.config/opencode/skills/lean-beam" ;;
    pi) echo "$HOME/.pi/agent/skills/lean-beam" ;;
    vibe) echo "$HOME/.vibe/skills/lean-beam" ;;
    agy) echo "$HOME/.gemini/antigravity/skills/lean-beam" ;;
    *) echo "setup-beam: unknown skill target: $1" >&2; exit 2 ;;
  esac
}

install_skill() {
  local dest
  dest="$(skill_dir "$1")"
  if [ "$check_only" = true ]; then
    if [ -f "$dest/SKILL.md" ]; then echo "skill ok: $1 -> $dest"; else echo "skill missing: $1 -> $dest"; fi
    return 0
  fi
  fetch_skill
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "$skill_src" "$dest"
  echo "installed official skill: $1 -> $dest (source $source_commit)"
}

mcp_command() {
  case "$1" in
    codex) printf 'codex mcp add lean-beam -- %q\n' "$BEAM_MCP_BIN" ;;
    claude) printf 'claude mcp add --scope user lean-beam -- %q\n' "$BEAM_MCP_BIN" ;;
    agy) printf 'agy mcp add lean-beam -- %q\n' "$BEAM_MCP_BIN" ;;
    opencode) printf 'opencode mcp add --global lean-beam -- %q\n' "$BEAM_MCP_BIN" ;;
    vibe) printf '# add to ~/.vibe/config.toml: [[mcp_servers]] name="lean-beam" command=%q\n' "$BEAM_MCP_BIN" ;;
    *) echo "setup-beam: unknown mcp target: $1" >&2; exit 2 ;;
  esac
}

expand_all() {
  local name="$1"
  local -n arr="$name"
  local all=false x
  for x in "${arr[@]}"; do [ "$x" = "all" ] && all=true; done
  if [ "$all" = true ]; then
    case "$name" in
      skill_targets) arr=(codex claude opencode pi vibe agy) ;;
      mcp_targets) arr=(codex claude opencode agy vibe) ;;
    esac
  fi
}

if [ ${#skill_targets[@]} -eq 0 ] && [ ${#mcp_targets[@]} -eq 0 ]; then
  skill_targets=(opencode)
  mcp_targets=(opencode)
fi
expand_all skill_targets
expand_all mcp_targets

for target in "${skill_targets[@]}"; do install_skill "$target"; done
for target in "${mcp_targets[@]}"; do
  if [ "$check_only" = true ]; then
    "$BEAM_BIN" doctor clients "$target" --json || true
  elif [ "$install_mcp" = true ]; then
    case "$target" in
      codex) codex mcp add lean-beam -- "$BEAM_MCP_BIN" ;;
      claude) claude mcp add --scope user lean-beam -- "$BEAM_MCP_BIN" ;;
      agy) agy mcp add lean-beam -- "$BEAM_MCP_BIN" ;;
      opencode) opencode mcp add --global lean-beam -- "$BEAM_MCP_BIN" ;;
      vibe) echo "setup-beam: Vibe registration is manual (see command above)" >&2; exit 2 ;;
    esac
    echo "registered MCP: $target -> $BEAM_MCP_BIN"
  else
    mcp_command "$target"
  fi
done
