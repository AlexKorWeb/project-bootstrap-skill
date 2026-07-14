#!/usr/bin/env bash
# Установщик скилла project-bootstrap для Claude Code (Linux / macOS).
# Копирует скилл в ~/.claude/skills/project-bootstrap/
set -euo pipefail

SKILL_NAME="project-bootstrap"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${HOME}/.claude/skills/${SKILL_NAME}"

echo "→ Установка скилла '${SKILL_NAME}' в ${DEST}"

# Проверка исходников
for f in SKILL.md stacks-reference.md; do
  if [[ ! -f "${SCRIPT_DIR}/${f}" ]]; then
    echo "✗ Не найден ${f} рядом с install.sh. Прерываю." >&2
    exit 1
  fi
done

# Бэкап существующей установки
if [[ -d "${DEST}" ]]; then
  BACKUP="${DEST}.bak-$(date +%Y%m%d-%H%M%S)"
  echo "  Найдена существующая установка → бэкап в ${BACKUP}"
  mv "${DEST}" "${BACKUP}"
fi

mkdir -p "${DEST}"
cp "${SCRIPT_DIR}/SKILL.md" "${DEST}/SKILL.md"
cp "${SCRIPT_DIR}/stacks-reference.md" "${DEST}/stacks-reference.md"

echo "✓ Готово. Скилл установлен."
echo ""
echo "  Проверьте: запустите Claude Code и выполните  /project-bootstrap"
echo "  (если скилл не виден — перезапустите сессию Claude Code)"
