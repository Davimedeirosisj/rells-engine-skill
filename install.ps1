param(
    [string]$ProjectPath = ""
)

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path

if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
    $userHome = [Environment]::GetFolderPath("UserProfile")
    $dest = Join-Path $userHome ".config\opencode\skills\rells-engine"
    $modo = "global (OpenCode)"
} else {
    $dest = Join-Path $ProjectPath ".opencode\skills\rells-engine"
    $modo = "projeto: $ProjectPath"
}

New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -LiteralPath (Join-Path $repo "SKILL.md") -Destination (Join-Path $dest "SKILL.md") -Force
New-Item -ItemType Directory -Force -Path (Join-Path $dest "reference") | Out-Null
Copy-Item -LiteralPath (Join-Path $repo "reference\regras-completas.md") -Destination (Join-Path $dest "reference\regras-completas.md") -Force

Write-Host "RELLS Engine instalado ($modo)"
Write-Host "Destino: $dest"
Write-Host ""
Write-Host "Uso: @rells-engine Analise a transcricao e gere 10 cortes."
Write-Host "Se a skill nao aparecer, diga: Siga as regras de .opencode/skills/rells-engine/SKILL.md"
