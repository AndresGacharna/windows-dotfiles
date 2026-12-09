# windows-dotfiles - instalador
# Corre en el PowerShell 5.1 que trae Windows (no necesita pwsh 7, lo instala).
#
#   Desde cero:
#     irm https://raw.githubusercontent.com/AndresGacharna/windows-dotfiles/main/install.ps1 | iex
#   O desde el repo clonado:
#     powershell -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = 'Continue'
$RepoUrl = 'https://github.com/AndresGacharna/windows-dotfiles.git'

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Magenta }
function Update-SessionPath {
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
                [Environment]::GetEnvironmentVariable('Path', 'User')
}
function Install-WingetPackage($id) {
    $found = winget list --id $id -e --accept-source-agreements | Select-String -SimpleMatch $id
    if ($found) { Write-Host "   ya instalado: $id" -ForegroundColor DarkGray; return }
    Write-Host "   instalando: $id"
    winget install --id $id -e --silent --accept-source-agreements --accept-package-agreements | Out-Null
}
function Copy-WithBackup($src, $dst) {
    $dir = Split-Path $dst -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force $dir | Out-Null }
    if (Test-Path $dst) {
        $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
        Copy-Item $dst "$dst.bak-$stamp"
    }
    Copy-Item $src $dst -Force
    Write-Host "   $dst" -ForegroundColor DarkGray
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'No encuentro winget. Instala "App Installer" desde Microsoft Store y vuelve a correr esto.'
}

# 1. Programas
Write-Step 'Instalando programas'
foreach ($id in @(
    'Git.Git',
    'Microsoft.PowerShell',          # PowerShell 7
    'Microsoft.WindowsTerminal',
    'JanDeDobbeleer.OhMyPosh',
    'Fastfetch-cli.Fastfetch',
    'ajeetdsouza.zoxide'
)) { Install-WingetPackage $id }
Update-SessionPath

# 2. Repo: si corrió con irm | iex no hay carpeta local, así que lo clona
$Repo = $PSScriptRoot
if (-not $Repo -or -not (Test-Path (Join-Path $Repo 'powershell'))) {
    $Repo = Join-Path $HOME 'windows-dotfiles'
    if (Test-Path (Join-Path $Repo '.git')) {
        Write-Step "Actualizando $Repo"
        git -C $Repo pull --ff-only
    } else {
        Write-Step "Clonando en $Repo"
        git clone $RepoUrl $Repo
    }
}

# 3. Fuente
Write-Step 'Instalando FiraCode Nerd Font'
oh-my-posh font install FiraCode --user

# 4. Módulo de iconos para listar archivos
Write-Step 'Instalando Terminal-Icons'
pwsh -NoProfile -Command "if (-not (Get-Module -ListAvailable Terminal-Icons)) { Install-Module Terminal-Icons -Scope CurrentUser -Force }"

# 5. Archivos de configuración (los que ya existan quedan respaldados como .bak-fecha)
Write-Step 'Copiando configuración'
$Docs = [Environment]::GetFolderPath('MyDocuments')
$WtDir = Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState'

Copy-WithBackup "$Repo\powershell\Microsoft.PowerShell_profile.ps1" "$Docs\PowerShell\Microsoft.PowerShell_profile.ps1"
Copy-WithBackup "$Repo\powershell\catppuccin-lila.omp.json"         "$Docs\PowerShell\catppuccin-lila.omp.json"
Copy-WithBackup "$Repo\windows-terminal\settings.json"              "$WtDir\settings.json"
foreach ($f in 'config.jsonc', 'aetha.txt', 'make_aetha_logo.py') {
    Copy-WithBackup "$Repo\fastfetch\$f" "$HOME\.config\fastfetch\$f"
}

# 6. VS Code: si está instalado, corre el instalador de su propio repo (vscode-settings)
if (Get-Command code -ErrorAction SilentlyContinue) {
    Write-Step 'VS Code encontrado: aplicando vscode-settings'
    $VsRepo = Join-Path $HOME 'vscode-settings'
    if (Test-Path (Join-Path $VsRepo '.git')) {
        git -C $VsRepo pull --ff-only
    } else {
        git clone 'https://github.com/AndresGacharna/vscode-settings.git' $VsRepo
    }
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $VsRepo 'install.ps1')
} else {
    Write-Host "`n(VS Code no está instalado: me salto su configuración)" -ForegroundColor DarkGray
}

Write-Host "`nListo. Abre Windows Terminal para ver el resultado." -ForegroundColor Green
