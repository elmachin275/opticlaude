# Pruebas (cómo probar de verdad)

## Niveles
1. **Lógica pura** en `src/lib/` con `node:test` (o Vitest). Rápido y sin navegador.
2. **Tipos y lint**: `npx tsc --noEmit`, `npx eslint`.
3. **Navegador**: Playwright (MCP) o el navegador integrado, con el flujo real del usuario.
4. **Producción local**: `npm run build` + `next start` en `127.0.0.1:3001`, barrido de todas las pantallas por cada rol.

## Datos de prueba
- Script con **marca** en los datos (`[PRUEBA-AUTO]`, `[DEMO]`) y opción `--borrar` que solo quita lo marcado.
- Escenarios realistas: ayer/hoy/futuro, horas que chocan, sin ubicación, otra sucursal, extremos.
- Usuarios temporales con contraseña propia, borrados al final (salvo los que el usuario pidió conservar).
- Nunca leer el archivo de contraseñas de prueba del proyecto.

## Playwright eficiente
- `browser_run_code` para correr un flujo completo de varios pasos y devolver textos (toasts, ventanas) en JSON: mucho más barato que clic por clic con capturas.
- `browser_snapshot` / `read_page` para verificar texto; capturas solo para lo visual o para mandar al usuario.
- No cerrar la pestaña del usuario; usar una propia.

## Scripts de análisis temporales
- `scripts/_algo-tmp.ts`: carga los datos como la página y compara contra el óptimo. Se borra al terminar.
- Medir con la métrica que ve el usuario.

## Qué reportar
- Errores encontrados (también los que no pidió buscar), cuáles se corrigieron, cuáles no.
- Lo que no se pudo probar y por qué (sin GPS, sin celular, sin credenciales).
- Ejemplo: "Pruebas a fondo con 10 registros (ayer/hoy/próxima semana): 4 errores reales, corregidos."

## Matriz de roles × pantallas (tras tocar permisos)
- [ ] Un usuario temporal por rol y la lista completa de rutas de la app.
- [ ] Por cada cruce: entra o no entra, errores de consola y 5xx, datos sensibles visibles, botones disponibles.
- [ ] Comparar los roles que ya existían contra lo que podían antes; lo nuevo no les quita ni les da nada.
- [ ] Cada rol nuevo completa su tarea principal, y las descargas y APIs directas responden 403 cuando toca.

## Dos módulos que comparten inventario o saldo
- [ ] **Operaciones al azar con semilla fija** (crear, cambiar, cancelar, regresar) alternando los módulos; la semilla permite repetir el fallo.
- [ ] Tras cada operación: los dos módulos ven la misma disponibilidad y nunca se aparta de más, según una **cuenta aparte que no usa el código del sistema**.
- [ ] **Simultáneas**: `Promise.all` de los dos módulos por las últimas piezas; solo una gana. Repetir varias veces.
- [ ] La misma operación enviada dos veces a la vez deja un solo registro y un solo cobro.
- [ ] Contar cuántas operaciones salieron bien y cuántas se rechazaron: si todas se rechazan, la prueba no probó nada.
- [ ] Base aparte: el script se niega a correr si no es local o su nombre no termina en el sufijo de pruebas.
