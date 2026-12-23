# OptiClaude

Una skill para [Claude Code](https://claude.com/claude-code) que lo hace mejor programador con el tiempo.

- **Ya sabe lo que funciona**: reglas de ingeniería, un recetario de errores resueltos (síntoma → causa → arreglo),
  algoritmos probados y checklists de front, back y pruebas.
- **Prueba de verdad** antes de decir "listo": tipos, lint, tests y el flujo real en el navegador.
- **Gasta menos tokens**: lee la memoria del proyecto y el recetario antes de explorar o depurar a ciegas.
- **Aprende**: al terminar cada tarea hace una retro corta y guarda lo reutilizable, para que la próxima vez salga mejor.

## Dos capas

| Capa | Dónde | Qué guarda | ¿Se comparte? |
|---|---|---|---|
| Conocimiento | `skill/reference/` (este repo) | Lo genérico: reglas, recetario, algoritmos, patrones, checklists | Sí |
| Perfil local | `~/.claude/opticlaude-local/` | Tus preferencias, tus reglas, tu entorno, la bitácora de tus proyectos | No, se queda en tu compu |

Así cada quien tiene su Claude personalizado, y lo que sirve para todos se puede compartir con un PR.

## Qué hay

```
skill/
  SKILL.md              arranque, reglas críticas, índice y cierre de tarea
  reference/
    reglas.md           reglas de ingeniería con su porqué
    comunicacion.md     leer al usuario y responder bien
    producto.md         patrones de producto (avisar no bloquear, real o avisado…)
    flujo.md            flujo de trabajo y checklists (repo nuevo, funciones inteligentes, mapas, despliegue)
    recetario.md        síntoma → causa → arreglo
    algoritmos.md       asignación voraz + búsqueda local, grafo de calles, GPS, densidad adaptativa…
    backend.md          seguridad en 15 puntos, sesiones, ORM, tiempo real, despliegue
    frontend.md         dirección visual, paletas, motion, rendimiento, mapas, PWA
    juegos.md           pixel art, niveles al azar, varios personajes y bots de prueba (Godot 4)
    pruebas.md          datos de prueba marcados, navegador automatizado, build de producción
    stack.md            trampas de versiones (Next 16, Prisma 7, Vite 8…)
    tokens.md           cómo gastar menos tokens
    errores.md          errores que Claude ya cometió
    aprender.md         el ciclo de aprendizaje: recolectar, clasificar, guardar, destilar
plantillas/             perfil.md, CLAUDE.md, CONTEXTO.md, DUDAS.md, PENDIENTES.md
PROMPT.md               prompts para empezar y terminar una sesión
install.ps1 / install.sh
```

## Instalar

Windows:
```powershell
git clone https://github.com/elmachin275/opticlaude.git
cd opticlaude
.\install.ps1          # o .\install.ps1 -Global para usarla en todos los proyectos sin pegar el prompt
```

macOS / Linux:
```bash
git clone https://github.com/elmachin275/opticlaude.git
cd opticlaude
./install.sh           # o ./install.sh --global
```

El instalador enlaza `skill/` en `~/.claude/skills/opticlaude` (lo que cambies en el repo se ve al instante)
y crea tu perfil local en `~/.claude/opticlaude-local/perfil.md` a partir de la plantilla. Llénalo con
tus preferencias o deja que Claude lo vaya llenando.

## Usar

- Al empezar: pega el prompt 1 de [PROMPT.md](PROMPT.md) (o nada, si instalaste con `-Global`).
- Al terminar: "guarda lo aprendido en opticlaude".

## Contribuir

Si tu Claude aprendió algo que le sirve a cualquiera, mándalo en un PR a `skill/reference/`.
Sin nombres de proyectos, clientes, rutas personales ni secretos: el patrón, no la anécdota
(ver [skill/reference/aprender.md](skill/reference/aprender.md)).

## Licencia

MIT
