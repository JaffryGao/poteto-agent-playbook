#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.agents/skills"
SKILLS=("ask-clear" "push-100x")

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=true
fi

mkdir -p "${TARGET_DIR}"

for skill in "${SKILLS[@]}"; do
  SRC="${SCRIPT_DIR}/skills/${skill}"
  DEST="${TARGET_DIR}/${skill}"
  if [[ ! -d "${SRC}" ]]; then
    echo "Error: missing source skill directory ${SRC}" >&2
    exit 1
  fi
  if [[ "${DRY_RUN}" == true ]]; then
    echo "[dry-run] would copy ${SRC} -> ${DEST}"
  else
    rm -rf "${DEST}"
    cp -R "${SRC}" "${DEST}"
    echo "Installed ${skill} -> ${DEST}"
  fi
done

echo ""
echo "Done! Next step (optional):"
echo "  Copy the 2-line snippet in rules/global-agents-snippet.md into your global AGENTS.md."
echo "  Trigger names: ask-clear (说清需求), push-100x (狠活改造)."
