#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="geo-workbench-sop-skill"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_to() {
  local label="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] || [ -L "$dest" ]; then echo "[SKIP] $dest exists"; return 0; fi
  mkdir "$dest"
  for item in SKILL.md AGENTS.md README.md discovery.json references assets evals VERIFICATION.md LICENSE; do
    cp -R "$SOURCE_DIR/$item" "$dest/"
  done
  echo "[OK] Installed to ${label}: ${dest}"
}

install_to "Universal (.agents)" "${HOME}/.agents/skills/${SKILL_NAME}"
[ -d "${HOME}/.codex" ]   && install_to "OpenAI Codex"         "${HOME}/.codex/skills/${SKILL_NAME}"
[ -d "${HOME}/.gemini" ]  && install_to "Antigravity / Gemini" "${HOME}/.gemini/config/skills/${SKILL_NAME}"
[ -d "${HOME}/.claude" ]  && install_to "Claude Code"          "${HOME}/.claude/skills/${SKILL_NAME}"
[ -d "${HOME}/.copilot" ] && install_to "GitHub Copilot"       "${HOME}/.copilot/skills/${SKILL_NAME}"

echo ""
echo "Done! Invoke in your AI platform with: /${SKILL_NAME}"
