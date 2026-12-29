# project-bootstrap — Claude Code Skill

Генератор проектной заготовки с **AIDD-workflow** (AI-Driven Development) для [Claude Code](https://claude.com/claude-code).

Одной командой `/project-bootstrap` скилл разворачивает готовую папку проекта:

- **7 агентов** — `analyst → researcher → planner → implementer → reviewer → qa → tech-writer`
- **8 slash-команд** — `/idea`, `/research`, `/plan`, `/implement`, `/test`, `/local-test`, `/full-cycle` и др.
- **Правила** (`.claude/rules/`) под ваш стек + безопасность + бизнес-контекст + handoff + экономия токенов
- **Handoff** — `docs/handoff/<ticket>.md`: память между сессиями по тикету (на чём остановились, что не сработало и почему, следующий шаг). Её читает каждый агент перед работой, после `/clear` контекст восстанавливается из неё
- **Экономия токенов** — правило коротких выводов, чтения файлов частями, широкого поиска через субагент и `/clear` при смене задачи
- **`.business/`** — скрытая бизнес-вики (методология «смысло-кодинга»): 7 блоков контекста, заполняется через интервью
- **`CLAUDE.md`**, **`conventions.md`**, шаблоны PRD/tasklist/handoff, `.env.example`, `.gitignore`, `CHANGELOG.md`
- **git init** + опционально приватный GitHub-репозиторий

На выходе — папка, в которой сразу работают `/office-hours` и `/full-cycle`.

---

## Установка

### Вариант 1. Глобально (для всех проектов) — рекомендуется

**Linux / macOS:**
```bash
git clone https://github.com/AlexKorWeb/project-bootstrap-skill.git /tmp/pb-skill \
  && bash /tmp/pb-skill/install.sh
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/AlexKorWeb/project-bootstrap-skill.git $env:TEMP\pb-skill
& $env:TEMP\pb-skill\install.ps1
```

Скрипт скопирует скилл в `~/.claude/skills/project-bootstrap/` (глобальные скиллы Claude Code).

### Вариант 2. Вручную

Просто положите `SKILL.md` и `stacks-reference.md` в папку скилла:

- **Глобально:** `~/.claude/skills/project-bootstrap/`
- **В одном проекте:** `<project>/.claude/skills/project-bootstrap/`

```bash
mkdir -p ~/.claude/skills/project-bootstrap
cp SKILL.md stacks-reference.md ~/.claude/skills/project-bootstrap/
```

---

## Использование

В любом проекте (или пустой папке) запустите Claude Code и выполните:

```
/project-bootstrap
```

Скилл спросит название и путь проекта, проведёт короткое бизнес-интервью по 7 блокам,
задаст технические вопросы (платформа, стек, локальный запуск, интеграции) и сгенерирует
всю структуру.

Дальше:

```
/office-hours          # продумать продукт
echo "T-001" > docs/.active_ticket
/full-cycle            # полный AIDD-pipeline
```

---

## Что внутри репозитория

| Файл | Назначение |
|---|---|
| `SKILL.md` | сам скилл (инструкции для Claude Code) |
| `stacks-reference.md` | справочник рекомендуемых стеков под разные платформы |
| `install.sh` / `install.ps1` | установщики для Linux/macOS и Windows |

---

## Требования

- [Claude Code](https://claude.com/claude-code)
- `git`
- (опционально) `gh` CLI — для автоматического создания GitHub-репозитория проекта

## Обновление

Повторно запустите команду установки — скрипт перезапишет скилл актуальной версией
(перед перезаписью делает резервную копию существующей папки).

## Лицензия

MIT — см. [LICENSE](LICENSE).
