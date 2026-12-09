# windows-dotfiles

Mi terminal de Windows en **Catppuccin Macchiato**, con un prompt en tonos lila y una bienvenida de fastfetch con el logo de AETHA en Braille.

```
             ⢠⡆  ⢰⡄
            ⣠⣿⡇  ⢸⣿⣆
           ⣴⣿⣿⡇  ⢸⣿⣿⣦
         ⢀⣼⣿⣿⣿⡇  ⢸⣿⣿⣿⣧⡀
        ⢀⣾⣿⣿⣿⣿⡇  ⢸⣿⣿⣿⣿⣷⡀
       ⢠⣿⣿⣿⣿⣿⣿⡇  ⢸⣿⣿⣿⣿⣿⣿⡄
      ⣰⣿⣿⣿⣿⣿⣿⣿⡇  ⢸⣿⣿⣿⣿⣿⣿⣿⣆
     ⣴⣿⣿⣿⣿⣿⣿⣿⣿⡇  ⢸⣿⣿⣿⣿⣿⣿⣿⣿⣦
   ⢀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇  ⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀
  ⢀⣾⣿⣿⣿⣿⠿⠛⠿⣿⣿⣿⡇  ⢸⣿⣿⣿⠿⠛⠿⣿⣿⣿⣿⣷⡀
 ⢠⣿⣿⡿⠟⠉     ⠙⠻⠇  ⠸⠟⠋     ⠉⠻⢿⣿⣿⡄
⡰⠟⠋⠁                        ⠈⠙⠻⢆
```

## Qué trae

| Parte | Archivo | Qué hace |
|---|---|---|
| Windows Terminal | `windows-terminal/settings.json` | Colores Catppuccin Macchiato, FiraCode Nerd Font, cursor de barra, PowerShell transparente con efecto acrílico |
| Prompt | `powershell/catppuccin-lila.omp.json` | Tema de oh-my-posh: SO, usuario, carpeta y rama de git en tonos lila y azul; hora y duración del comando a la derecha; `❯` rojo si el comando falla |
| Perfil de PowerShell | `powershell/Microsoft.PowerShell_profile.ps1` | El script que PowerShell 7 corre cada vez que abres una consola: carga el prompt, fastfetch, zoxide y Terminal-Icons, pone los colores al escribir y define atajos (`gs`, `ll`, `mkcd`…; `Show-Help` los lista). Basado en el de Chris Titus |
| Bienvenida | `fastfetch/` | Logo de AETHA en Braille con degradado e información del sistema; muestra todos los discos conectados |

La configuración de VS Code está en su propio repo: [vscode-settings](https://github.com/AndresGacharna/vscode-settings).

## Instalar en un PC nuevo

Abre **Windows PowerShell** (el que trae Windows; no necesitas instalar nada antes) y corre:

```powershell
irm https://raw.githubusercontent.com/AndresGacharna/windows-dotfiles/main/install.ps1 | iex
```

El instalador:

1. Instala con winget Git, PowerShell 7, Windows Terminal, oh-my-posh, fastfetch y zoxide.
2. Clona este repo en `~/windows-dotfiles`.
3. Instala la fuente FiraCode Nerd Font y el módulo Terminal-Icons.
4. Copia cada archivo a su lugar. Si ya había una configuración, la guarda como `.bak-fecha`.
5. Si tienes VS Code, corre también el instalador de [vscode-settings](https://github.com/AndresGacharna/vscode-settings): preferencias, atajos, snippets, extensiones y la fuente Fira Code.

Puedes correrlo otra vez sin problema: lo que ya está instalado se lo salta.

## Guardar cambios

Cuando cambies algo (colores de la terminal, el prompt, el perfil, fastfetch o el logo), abre PowerShell 7 y corre:

```powershell
~/windows-dotfiles/sync.ps1 "lo que cambié"
```

El script:

1. Copia al repo tus archivos actuales:
   - el perfil de PowerShell y el tema del prompt, desde `Documents\PowerShell\`;
   - la configuración de Windows Terminal;
   - la configuración, el logo y el script de fastfetch, desde `~/.config/fastfetch/`.
2. Hace el commit y lo sube a GitHub. Si no cambiaste nada, no sube nada.
3. Si tienes clonado `~/vscode-settings`, guarda también tu configuración de VS Code en su repo.

Sin mensaje también funciona: `~/windows-dotfiles/sync.ps1` pone la fecha como mensaje.

> Haz los cambios en tus archivos de siempre (no en la carpeta del repo) y después corre `sync.ps1`. Si editas directo en el repo, el próximo `sync.ps1` lo sobrescribe con lo que tienes instalado.

## Cambiar el logo

```powershell
python ~/.config/fastfetch/make_aetha_logo.py <imagen.png> ~/.config/fastfetch/aetha.txt 32 braille
```

El número es el ancho en columnas. Con `bloques` en vez de `braille` se ve más pixelado.
