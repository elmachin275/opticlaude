# Instala la skill OptiClaude para Claude Code (Windows).
#
#   .\install.ps1            -> enlaza la skill en ~/.claude/skills/opticlaude y crea tu perfil local
#   .\install.ps1 -Global    -> además agrega una línea a ~/.claude/CLAUDE.md para usarla en TODOS los proyectos
#
# El enlace es un "junction": lo que edites en este repo se ve al instante en la skill.

param([switch]$Global)

$ErrorActionPreference = 'Stop'
$repo    = Split-Path -Parent $MyInvocation.MyCommand.Path
$claude  = Join-Path $HOME '.claude'
$skills  = Join-Path $claude 'skills'
$destino = Join-Path $skills 'opticlaude'
$local   = Join-Path $claude 'opticlaude-local'

New-Item -ItemType Directory -Force $skills | Out-Null

if (Test-Path $destino) {
    $item = Get-Item $destino -Force
    if ($item.LinkType -eq 'Junction' -or $item.LinkType -eq 'SymbolicLink') {
        Write-Host "Ya existe el enlace: $destino -> $($item.Target)"
    } else {
        throw "Ya existe una carpeta real en $destino. Muévela o bórrala y vuelve a correr el instalador."
    }
} else {
    New-Item -ItemType Junction -Path $destino -Target (Join-Path $repo 'skill') | Out-Null
    Write-Host "Skill enlazada: $destino"
}

New-Item -ItemType Directory -Force (Join-Path $local 'proyectos') | Out-Null
$perfil = Join-Path $local 'perfil.md'
if (Test-Path $perfil) {
    Write-Host "Tu perfil local ya existe: $perfil"
} else {
    Copy-Item (Join-Path $repo 'plantillas\perfil.md') $perfil
    Write-Host "Perfil local creado: $perfil (llénalo o deja que Claude lo complete)"
}

if ($Global) {
    $claudeMd = Join-Path $claude 'CLAUDE.md'
    $marca = '<!-- opticlaude -->'
    $texto = @"
$marca
Al programar, depurar, probar o antes de hacer commit en cualquier proyecto, carga primero la skill ``opticlaude``
y sigue su arranque (perfil en ~/.claude/opticlaude-local/perfil.md + memoria del proyecto). Al terminar cada
tarea, haz su retro y guarda lo aprendido como indica reference/aprender.md.
"@
    if ((Test-Path $claudeMd) -and (Select-String -Path $claudeMd -SimpleMatch $marca -Quiet)) {
        Write-Host "~/.claude/CLAUDE.md ya menciona opticlaude; no se cambió."
    } else {
        Add-Content -Path $claudeMd -Value "`n$texto" -Encoding utf8
        Write-Host "Agregado a $claudeMd"
    }
}

Write-Host "Listo. Abre una sesión nueva de Claude Code para que la detecte."
