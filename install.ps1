# Установщик скилла project-bootstrap для Claude Code (Windows / PowerShell).
# Копирует скилл в ~\.claude\skills\project-bootstrap\
$ErrorActionPreference = "Stop"

$SkillName = "project-bootstrap"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Dest = Join-Path $HOME ".claude\skills\$SkillName"

Write-Host "→ Установка скилла '$SkillName' в $Dest"

# Проверка исходников
foreach ($f in @("SKILL.md", "stacks-reference.md")) {
    if (-not (Test-Path (Join-Path $ScriptDir $f))) {
        Write-Error "Не найден $f рядом с install.ps1. Прерываю."
        exit 1
    }
}

# Бэкап существующей установки
if (Test-Path $Dest) {
    $stamp  = Get-Date -Format "yyyyMMdd-HHmmss"
    $Backup = "$Dest.bak-$stamp"
    Write-Host "  Найдена существующая установка → бэкап в $Backup"
    Move-Item -LiteralPath $Dest -Destination $Backup
}

New-Item -ItemType Directory -Path $Dest -Force | Out-Null
Copy-Item (Join-Path $ScriptDir "SKILL.md")            (Join-Path $Dest "SKILL.md")
Copy-Item (Join-Path $ScriptDir "stacks-reference.md") (Join-Path $Dest "stacks-reference.md")

Write-Host "✓ Готово. Скилл установлен."
Write-Host ""
Write-Host "  Проверьте: запустите Claude Code и выполните  /project-bootstrap"
Write-Host "  (если скилл не виден — перезапустите сессию Claude Code)"
