# Gastar menos tokens (y tiempo)

1. **Leer la memoria del proyecto primero** (CONTEXTO/PENDIENTES/CLAUDE.md) en vez de explorar todo el repo.
2. **Grep antes de leer**: buscar el símbolo/texto y leer solo el rango de líneas que importa.
3. **Recetario antes de depurar**: si el síntoma ya está en `recetario.md`, aplicar el arreglo directo.
4. **No releer** un archivo que acabas de editar; la herramienta ya falló si no se aplicó.
5. **Llamadas en paralelo** cuando son independientes (leer varios archivos, varios greps).
6. **Playwright con `run_code`** para flujos largos; snapshots de texto en vez de capturas.
7. **Un solo ToolSearch** cargando todas las herramientas diferidas que vas a usar.
8. **Agentes solo si el usuario lo pide** o si una búsqueda amplia saturaría el contexto.
9. **Ediciones pequeñas** (Edit) en vez de reescribir archivos completos.
10. **Respuestas cortas**: resultado + viñetas; no repetir el plan ni lo que ya se dijo.
11. **Docs del framework locales** (`node_modules/.../docs`) en vez de adivinar y fallar varias veces.
12. **Decidir con una recomendación**, no con un listado de opciones; una pregunta al final.
13. Al terminar algo que costó, **guardarlo en OptiClaude** para no volver a pagarlo.
