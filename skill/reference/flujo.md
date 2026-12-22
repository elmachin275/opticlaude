# Flujo de trabajo y checklists

## Flujo estándar (cada tarea)
1. **Entender** el pedido (y la captura). Decisión de negocio que no se deduce → preguntar o `docs/DUDAS.md`.
2. **Leer el código actual** antes de cambiar. Framework con versión reciente → leer sus docs locales (`node_modules/<pkg>/dist/docs/`, `AGENTS.md`) antes de escribir. Ver `stack.md`.
3. **Implementar en piezas pequeñas**; la lógica pura en `src/lib/` con tests.
4. **Verificar**: `npx tsc --noEmit`, lint, tests.
5. **Probar en el navegador** con datos de prueba realistas y marcados (`pruebas.md`).
6. **Buscar errores más allá de lo pedido** en el área tocada (otro día, otra sede/tenant, otro rol, vacío, enorme).
7. **Documentar** en los `.md` del proyecto.
8. **Reportar** (resultado → viñetas → qué no se probó → pregunta).
9. **Retro y guardar lo aprendido** (`aprender.md`).
10. **Subir** solo cuando lo pide.

## Repo nuevo
- [ ] Leer el perfil local (`~/.claude/opticlaude-local/perfil.md`) y `reglas.md` antes de nada.
- [ ] `git init`; identidad git que diga el perfil (local al repo); `.gitignore` con `.env*`, `node_modules`, builds.
- [ ] Cero commits hasta que lo pida.
- [ ] `CLAUDE.md` del proyecto desde `plantillas/CLAUDE.md` del repo de la skill.
- [ ] Ofrecer `docs/CONTEXTO.md`, `docs/DUDAS.md` y `docs/PENDIENTES.md` desde `plantillas/`.
- [ ] Crear `~/.claude/opticlaude-local/proyectos/<repo>.md` para su bitácora.
- [ ] Si hay front: dirección visual con capturas de opciones; skills de diseño si están instaladas.
- [ ] Si hay servidor de desarrollo: `.claude/launch.json` para la vista previa.

## Funciones "inteligentes" (asignar, optimizar, recomendar, rutas)
- [ ] Medir contra el óptimo: script temporal que compara con búsqueda exacta en casos chicos (`algoritmos.md`).
- [ ] **Medir con la métrica que ve el usuario.**
- [ ] Datos de prueba con marca (`[PRUEBA-X]`) y `--borrar`.
- [ ] Casos: vacío, uno, extremo, otro día, otra sede/tenant, sin ubicación, atrasados.
- [ ] Explicar límites en pantalla y dar opción manual.
- [ ] Cálculos pesados memorizados (`useMemo`), no en cada render.

## Apps con mapa / GPS
- [ ] Ubicación real por defecto; demo solo si falla, anunciada con botón "Usar mi ubicación".
- [ ] Todo lo dibujado respeta calles reales (`algoritmos.md`).
- [ ] Probar viendo el mapa, no solo números.
- [ ] GPS en celular necesita https (`frontend.md`).
- [ ] Decidir pronto PWA vs. nativa si se necesita GPS en segundo plano.
- [ ] Privacidad de ubicación (zonas privadas, quién te ve) antes de abrir a desconocidos.

## Ramas y despliegue
- [ ] Saber qué rama despliega el servidor (suele ser `main`): ahí solo va lo que puede salir hoy.
- [ ] Lo que no está listo se queda en su propia rama, aunque ya funcione. Pasarlo a la de despliegue es decisión del usuario.
- [ ] Un arreglo urgente hecho en la rama sin terminar no llega al servidor: preguntar si se pasa aparte.
- [ ] Si algo sin terminar tiene que convivir en `main`, apagarlo en producción también en el servidor, no solo esconder el botón.

## Antes de desplegar
- [ ] Build de producción + servidor de producción en otro puerto; barrido de pantallas por cada rol.
- [ ] Variables obligatorias validadas al arrancar (el proceso termina si faltan).
- [ ] Redirecciones relativas (no armar URLs con `req.url` detrás de proxy).
- [ ] Migraciones pendientes listadas en CONTEXTO.
- [ ] Revisión de seguridad (`backend.md`).
