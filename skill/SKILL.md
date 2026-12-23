---
name: opticlaude
description: "Método de trabajo que aprende: reglas de ingeniería, recetario de errores ya resueltos, algoritmos probados, checklists de pruebas y de front/back, y ahorro de tokens. Además recolecta lo que aprende en cada proyecto para hacerlo mejor la próxima vez. Usar SIEMPRE al programar, depurar, probar, diseñar front o back, empezar un repo nuevo o antes de hacer commit, y cuando el usuario diga 'opticlaude', 'guarda lo aprendido' o 'actualiza la skill'."
---

# OptiClaude

Una skill que hace a Claude mejor programador con el tiempo: no redescubre lo que ya se resolvió,
prueba de verdad antes de decir "listo" y, al terminar, guarda lo aprendido para la próxima vez.

Tiene dos capas:

| Capa | Dónde | Qué guarda | ¿Se comparte? |
|---|---|---|---|
| **Conocimiento** | `reference/` de esta skill | Reglas, recetario, algoritmos, patrones, checklists. Genérico, sin nombres de proyectos ni personas | Sí (repo público) |
| **Perfil local** | `~/.claude/opticlaude-local/` | Preferencias del usuario, sus reglas, su entorno, bitácora de sus proyectos | No, nunca sale de su compu |

## 0. Arranque (siempre, antes de tocar código)

1. Lee `~/.claude/opticlaude-local/perfil.md` si existe. **Sus reglas mandan sobre las genéricas**
   (idioma, git, estilo). Si no existe, usa el idioma del usuario y pregunta lo mínimo.
2. Lee la memoria del proyecto si existe: `CLAUDE.md`, `AGENTS.md`, `docs/CONTEXTO.md`,
   `docs/PENDIENTES.md`, `docs/DUDAS.md`, y `~/.claude/opticlaude-local/proyectos/<repo>.md`.
   No reexplores lo que ya dicen.
3. Git: no hagas commit ni push sin que el usuario lo pida, salvo que su perfil diga otra cosa.
4. Repo nuevo → checklist "Repo nuevo" en `reference/flujo.md`.
5. Antes de diagnosticar un error, **busca en `reference/recetario.md`** (grep por el mensaje o síntoma).

## 1. Reglas de ingeniería (resumen; detalle en `reference/reglas.md`)

- Probar de verdad antes de decir "listo": tipos + lint + tests + flujo real en el navegador. Decir qué no se pudo verificar.
- Causa raíz, no parche. Si el resultado no cumple lo prometido, corregir; no justificar.
- **Real o avisado**: nada simulado sin etiqueta en pantalla y salida a lo real.
- No inventar reglas de negocio ni restricciones de producto: preguntar o anotar en `docs/DUDAS.md`.
- Nunca leer ni mostrar secretos (`.env`, contraseñas de prueba) ni ponerlos en docs.
- No matar procesos ni cerrar pestañas que no abriste.

## 2. Qué leer según la tarea (carga solo lo que toca)

| Tarea | Archivo |
|---|---|
| Reglas con su porqué | `reference/reglas.md` |
| Entender al usuario y cómo responderle | `reference/comunicacion.md` |
| Decidir cómo debe comportarse una función (UX/producto) | `reference/producto.md` |
| Flujo de trabajo y checklists (repo nuevo, funciones "inteligentes", mapas/GPS, despliegue) | `reference/flujo.md` |
| Un error, pantalla en blanco, puerto ocupado, cambio que "no se aplica" | `reference/recetario.md` |
| Backend: seguridad, sesiones, ORM, tiempo real, despliegue | `reference/backend.md` |
| Frontend: diseño, paletas, animación, mapas, rendimiento, PWA | `reference/frontend.md` |
| Pruebas: datos de prueba, navegador automatizado, build de producción | `reference/pruebas.md` |
| Juegos: pixel art, niveles al azar, bots de prueba, Godot | `reference/juegos.md` |
| Optimización, asignación, rutas, GPS, densidad adaptativa | `reference/algoritmos.md` |
| Versiones de frameworks con trampas | `reference/stack.md` |
| Gastar menos tokens | `reference/tokens.md` |
| Errores de Claude que no se repiten | `reference/errores.md` |
| Cómo aprender y guardar lo aprendido | `reference/aprender.md` |

## 3. Cierre de cada tarea

1. Verificar (tipos, lint, tests, navegador) con datos de prueba marcados.
2. Actualizar los `.md` del proyecto si cambió algo.
3. Reportar: primero el resultado; luego qué cambió, cómo se probó, qué no se pudo probar y qué falta.
4. Si hay que decidir algo, **una** pregunta al final.
5. **Retro de 30 segundos** (`reference/aprender.md`): ¿qué costó más de lo debido?, ¿qué error nuevo salió?,
   ¿qué regla o preferencia aprendí? Si hay algo reutilizable, dilo en una línea y guárdalo
   en la capa que toca. Si el usuario dijo "guarda lo aprendido", hazlo sin preguntar.
