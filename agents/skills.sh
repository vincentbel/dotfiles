#!/bin/bash
set -euo pipefail

# Upstream skills managed via `npx skills` (update with: npx skills update -g)
AGENTS=(codex claude-code antigravity)

npx --yes skills add mattpocock/skills \
  --skill writing-for-agents retro \
  -g -a "${AGENTS[@]}" -y
