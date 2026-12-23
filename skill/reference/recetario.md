# Recetario: síntoma → causa → arreglo

Busca aquí primero (grep por el texto del error) antes de investigar. Cada entrada ya costó tiempo una vez.
Formato: **Síntoma** · causa · arreglo.

## Servidor de desarrollo / caché
- **El cambio "no se aplica", CSS o código viejo (Next + Turbopack en Windows)** · caché de Turbopack · detener el servidor, borrar `.next`, `npm run dev`.
- **Hydration mismatch justo después de editar** · el dev server se quedó con código viejo · reiniciar `npm run dev`. Si dice "otro next dev ya está corriendo", terminar ese proceso (solo el de este proyecto).
- **`TaskStop` no mata `next dev` en Windows** · queda el `node` hijo con el puerto 3000 · buscar el PID del puerto (`Get-NetTCPConnection -LocalPort 3000`) y terminar solo ese proceso.
- **Pantalla en blanco tras editar con HMR: "X is not defined" en un archivo que ya no lo tiene** · módulo viejo en caché · tocar el archivo / recarga completa antes de buscar bug.
- **Tras reiniciar el backend "no responde"** · la recarga en caliente dejó un WebSocket muerto · recargar la página completa; probar el servidor aislado con el `WebSocket` nativo de Node 24.
- **Backend y vista previa pelean el mismo puerto** · la herramienta de preview define `PORT` · el backend lee su propia variable (`SERVER_PORT`).
- **En dev, entrar por `127.0.0.1` no carga bien (Next)** · Next bloquea recursos de dev fuera de `localhost` · para probar sin tocar la sesión del usuario: build de producción en `127.0.0.1:3001` (las cookies de localhost se comparten entre puertos).

## Archivos / edición
- **El diff "explota" con todo el archivo cambiado** · el archivo era CRLF y `sed` de Git Bash o Python sin `newline=''` lo pasó a LF · editar con la herramienta Edit o un helper que detecte y conserve el fin de línea; revisar `git diff --stat`.
- **`AGENTS.md` reaparece modificado** · `next dev` lo reescribe · commitearlo con el trabajo para dejar el árbol limpio.

## Next.js / backend
- **Cerrar sesión manda a `localhost:PUERTO` en producción detrás de IIS/proxy** · redirección absoluta armada con `req.url` · redirecciones **relativas** en route handlers.
- **Un usuario ve datos de otros al combinar filtros Prisma** · `{...mios, OR: [...]}` donde `mios` ya traía `OR`: el segundo pisa al primero · `AND: [mios, { OR: [...] }]`. Cuidado al esparcir filtros que usan `OR`.
- **Condición "solo para la recolección" se aplicaba también a la entrega** · `"campo" in cambios` era cierto en ambos casos · comprobar el tipo explícitamente; probar el flujo completo tras cada fix.
- **El servidor movía datos que la propuesta "no cambiaba"** · efectos secundarios del servidor (la recolección sigue a la entrega) · mandar explícito todo lo que la propuesta decide, aunque sea "sin cambio".
- **`redirect()` dentro de try/catch se trata como error** · Next lanza para redirigir · `unstable_rethrow(e)` al inicio del catch.
- **`npm install prisma@latest` instala una RC** · "latest" apuntaba a 8 RC · fijar versión exacta.
- **`npm audit fix` propone bajar Prisma a 6** · la vulnerabilidad está en el CLI (solo al migrar) · no aplicar; esperar parche y documentarlo.
- **El proceso de producción no arranca** · falta una variable obligatoria (DATABASE_URL, SESSION_SECRET ≥32 caracteres, carpetas de archivos) validada en `instrumentation.ts` · leer el motivo en el log y completar `.env` (lo escribe el usuario).
- **`npm ci` falla en CI con "Cannot resolve environment variable: DATABASE_URL"** · `postinstall` corre `prisma generate`, que carga `prisma.config.ts` con `env("DATABASE_URL")` · definir la variable en el job antes de `npm ci`; para generar basta una URL ficticia, no se conecta. (Prisma 7)
- **`tsc --noEmit` falla en una copia limpia con "Cannot find name 'PageProps'" o `RouteContext`** · esos tipos los genera Next y no van en git; en la compu existen por `next dev` · correr `npx next typegen` antes del typecheck. (Next 16)

## UI / React
- **Un campo numérico no deja borrar el 0 / cambia con la rueda del mouse** · `type="number"` controlado con un número · texto con `inputMode="numeric"`, guardar el texto mientras se escribe y validar al salir.
- **La lista de archivos llega vacía al procesarla** · se limpió el `input` (`value = ""`) antes de copiar `files` · `[...e.target.files]` primero.
- **Diálogo sin botón Guardar visible en laptops** · diálogo más alto que la pantalla · `max-h-[calc(100dvh-2rem)] overflow-y-auto` en el contenido del diálogo.
- **Formulario en diálogo conserva el error/valores al reabrir** · el estado vive mientras el componente existe · componente interno con `key` que cambia al abrir.
- **Lista de un diálogo sigue haciendo scroll raro (Radix)** · inputs ocultos con `position:absolute` · `relative` en el contenedor de la lista.
- **Hover lento (0.3 s)** · cálculo pesado en cada render · `useMemo`.
- **Nombres desaparecen en celdas angostas (calendario)** · recorte agresivo · ajustar truncado y densidad adaptativa.

## Mapas / GPS
- **Leaflet en dev: "Map container is being reused" / `appendChild`** · Fast Refresh con la página abierta · recargar; no es bug real.
- **MapLibre en Vite 8: "Worker failed to load"** · el pre-bundle rompe el worker · `import workerUrl from 'maplibre-gl/dist/maplibre-gl-worker.mjs?worker&url'; setWorkerUrl(workerUrl)` y `import * as maplibregl` (no hay export default).
- **CARTO pide API key** · cambiaron sus términos · OpenFreeMap (`https://tiles.openfreemap.org/planet`) para vectorial gratis sin key; OSM raster + filtro CSS para 2D chico.
- **GPS no funciona en el celular** · Geolocation exige https (o localhost) · `@vitejs/plugin-basic-ssl` + `vite --host --mode https` en otro puerto, solo para pruebas.
- **Rutas que atraviesan manzanas** · líneas rectas entre puntos · grafo de calles desde los tiles (ver `algoritmos.md`).
- **Dijkstra no encuentra camino entre dos toques** · la calle más cercana era una isla (estacionamiento/privada) · sembrar con las ~6 aristas más cercanas penalizando la distancia al toque.
- **Salida en falso con el coche parado** · el GPS "camina" unos metros · tolerancia de ~4 m.
- **Tiempos con resolución de 1 s** · se usaba la hora de llegada del mensaje · usar `timestamp` de cada lectura e interpolar el cruce entre dos lecturas → centésimas.
- **Geocodificación falla con direcciones mexicanas** · formato irregular · probar variantes de la dirección y validar que coincida la calle; Nominatim máximo 1 petición/seg, desde el servidor.

## Juegos (Godot 4)
- **El bot salta a la mitad y no pasa huecos** · soltaba y apretaba la acción en el mismo cuadro: `is_action_just_released` también da cierto y corta el salto · soltar, esperar uno o dos cuadros de física y apretar.
- **La prueba sin ventana se queda esperando o sin foto** · con `--headless` no se dibuja nada que capturar · correr con ventana (fuera de la vista, con `--audio-driver Dummy`) lo que toma capturas; sin ventana, solo la lógica.
- **Un script de prueba nunca termina** · falló al arrancar (p. ej. faltó un argumento) y nadie llamó a `quit()` · ponerle siempre `timeout` y leer las primeras líneas de la salida, no solo las últimas.
- **"N resources still in use at exit" al cerrar con `quit()`** · el proceso sale con cosas cargadas · es ruido de la prueba; buscar `SCRIPT ERROR` para los errores reales.
- **GDScript no deduce el tipo con `:=`** · el valor viene de `$Nodo` o de algo sin tipo · escribir el tipo: `var x: float = ...`.

## Herramientas / entorno
- **Claude in Chrome no conecta** · extensión sin vincular · usar Playwright o el navegador integrado; sugerir `/chrome`.
- **El clasificador bloquea leer el archivo de contraseñas de prueba** · protección correcta · crear usuarios temporales con contraseña propia y borrarlos al final.
- **Una página externa de decisión "no carga" al usuario** · · mandar capturas al chat.
