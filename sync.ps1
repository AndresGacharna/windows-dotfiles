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

git -C $Repo add -A
if (git -C $Repo status --porcelain) {
    git -C $Repo diff --cached --stat
    git -C $Repo commit -m $Message | Out-Null
    git -C $Repo push
    Write-Host 'Terminal: configuración guardada en GitHub.' -ForegroundColor Green
} else {
    Write-Host 'Terminal: nada nuevo para guardar.' -ForegroundColor DarkGray
}

# VS Code vive en su propio repo; si está clonado, también lo guarda
$VsSync = Join-Path $HOME 'vscode-settings\sync.ps1'
if (Test-Path $VsSync) { & $VsSync $Message }
