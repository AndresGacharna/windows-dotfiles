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
| Perfil | `powershell/Microsoft.PowerShell_profile.ps1` | Colores de PSReadLine, atajos, zoxide, Terminal-Icons y funciones útiles (`Show-Help` las lista); basado en el de Chris Titus |
| Bienvenida | `fastfetch/` | Logo de AETHA en Braille con degradado e información del sistema; muestra todos los discos conectados |
| VS Code | `vscode/` | Preferencias (Catppuccin, Fira Code, formateadores) y la lista de extensiones |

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
5. Si tienes VS Code, aplica las preferencias e instala las extensiones que falten.

Puedes correrlo otra vez sin problema: lo que ya está instalado se lo salta.

## Guardar cambios

Cuando cambies algo en tu configuración, guárdalo en el repo:

```powershell
~/windows-dotfiles/sync.ps1 "lo que cambié"
```

Copia tus archivos actuales al repo y los sube a GitHub. De la configuración de VS Code quita lo que solo sirve en un PC (la ruta de Python y las conexiones de SQL).

## Cambiar el logo

```powershell
python ~/.config/fastfetch/make_aetha_logo.py <imagen.png> ~/.config/fastfetch/aetha.txt 32 braille
```

El número es el ancho en columnas. Con `bloques` en vez de `braille` se ve más pixelado.
