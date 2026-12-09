# windows-dotfiles - guarda en el repo la configuración que tienes ahora y la sube a GitHub
#   .\sync.ps1                 -> commit con mensaje automático
#   .\sync.ps1 "cambié colores" -> commit con tu mensaje

param([string]$Message = "sync $(Get-Date -Format 'yyyy-MM-dd HH:mm')")
$ErrorActionPreference = 'Stop'
$Repo = $PSScriptRoot
$Docs = [Environment]::GetFolderPath('MyDocuments')
$WtDir = Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState'

Copy-Item "$Docs\PowerShell\Microsoft.PowerShell_profile.ps1" "$Repo\powershell\" -Force
Copy-Item "$Docs\PowerShell\catppuccin-lila.omp.json"         "$Repo\powershell\" -Force
Copy-Item "$WtDir\settings.json"                              "$Repo\windows-terminal\" -Force
foreach ($f in 'config.jsonc', 'aetha.txt', 'make_aetha_logo.py') {
    Copy-Item "$HOME\.config\fastfetch\$f" "$Repo\fastfetch\" -Force
}

if (Get-Command code -ErrorAction SilentlyContinue) {
    # Quita lo que solo sirve en este PC (ruta de Python, conexiones de SQL)
    $s = Get-Content "$env:APPDATA\Code\User\settings.json" -Raw
    $s = $s -replace '(?m)^\s*"python\.defaultInterpreterPath".*\r?\n', ''
    $s = [regex]::Replace($s, '(?s)\s*"mssql\.connectionGroups": \[.*?\],\r?\n', "`n")
    Set-Content "$Repo\vscode\settings.json" $s -Encoding utf8NoBOM -NoNewline
    code --list-extensions | Set-Content "$Repo\vscode\extensions.txt" -Encoding utf8NoBOM
}

git -C $Repo add -A
if (-not (git -C $Repo status --porcelain)) { Write-Host 'Nada nuevo para guardar.' -ForegroundColor DarkGray; return }
git -C $Repo diff --cached --stat
git -C $Repo commit -m $Message | Out-Null
git -C $Repo push
Write-Host 'Configuración guardada en GitHub.' -ForegroundColor Green
