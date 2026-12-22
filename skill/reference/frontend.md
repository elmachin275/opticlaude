# Frontend

## Dirección visual
- Usar las skills `impeccable` (dirige) y `ui-ux-pro-max` (consulta) si están instaladas.
- Generar 3–4 direcciones y **mandar capturas al chat** para que elija. Documentar en `DESIGN.md` (tokens, tipografía, motion) y `PRODUCT.md`.
- Preguntar gustos (colores, nivel de animación) y guardarlos en el perfil local; no asumir una paleta neutra.
- Ejemplo exitoso: "Neón de medianoche": rampa de neutros índigo `#07080f…#eef1fa`, rosa `#ff2d78` (principal, texto encima oscuro nunca blanco), azul `#4c6fff`, menta `#2df5c4` y lima `#c8ff2e` solo para señales, rojo `#ff5a36` solo errores.
- Tipos que funcionaron: Big Shoulders Display (títulos) + Barlow (UI), autohospedadas en `public/fonts`, números tabulares.
- Motion: ease-out `cubic-bezier(0.16,1,0.3,1)`; feedback 100–160 ms, estado 300–450 ms; un solo momento "autoral" largo. Respetar `prefers-reduced-motion`.
- Detalles de animación que pide con palabras (p. ej. "que el rival llegue manejando") son requisito.

## Cambiar la paleta en todo el proyecto
1. Tokens CSS como única fuente. 2. Script que reemplaza nombres de variables y valores `rgb()`/hex sueltos.
3. `grep` de colores que quedaron fuera (SVG, Leaflet, canvas). 4. `palette.ts` espejo para código que no lee CSS.
- Colores de gráficas validados para daltonismo y contraste (`--serie-1`, `--serie-2`).

## Rendimiento
- `React.lazy` + `Suspense` para pestañas pesadas (mapa ~300–440 kB gzip).
- `useMemo` para cálculos pesados en componentes con hover.
- Skeletons al cargar; paginación en listas largas.

## Componentes y patrones (Next + Tailwind + shadcn)
- Diálogos: `max-h-[calc(100dvh-2rem)] overflow-y-auto`; formularios internos con `key` para reiniciar.
- Menú lateral que se abre al acercar el cursor, con pin para fijarlo.
- Inicio personalizable (fijar tarjetas con clic derecho, reacomodar arrastrando estilo iPhone).
- Toasts con "Deshacer" (Sonner) para acciones masivas.
- Un solo componente para datos que deben verse igual en todas partes (nivel de cliente).
- Texto libre + `datalist` cuando las opciones son infinitas.
- Explicar en pantalla por qué algo está deshabilitado.
- Stack de panel administrativo que funcionó: TanStack Table, React Hook Form + Zod, Recharts, @react-pdf/renderer, date-fns (con locale y zona horaria del negocio), calendario propio.

## Mapas
- 2D: Leaflet + OSM. 3D: MapLibre GL + OpenFreeMap; edificios con `fill-extrusion` (`render_height`), `pitch` ~60°, estilo propio en código.
- Cámara que gira con el rumbo; cuidar que avatares no tapen el marcador.
- Ver `recetario.md` (worker de MapLibre, Leaflet en dev) y `algoritmos.md` (calles, interpolación).

## Móvil / PWA
- GPS requiere https: `@vitejs/plugin-basic-ssl`, `vite --host --mode https`, puerto aparte.
- PWA = instalable rápido, sin tiendas, sin GPS en segundo plano. Capacitor = tiendas + segundo plano, mismo código.
- Pantallas en coche: objetivos ≥44 px, acciones principales 56–112 px, poca lectura.

## Datos que dependen de un filtro o una fecha
- Guardar **a qué filtro corresponden** los datos en pantalla. Si la consulta nueva falla o sigue en camino, no dejar continuar con los anteriores: comparar lo elegido con lo ya revisado, no solo mirar `cargando`.
- Si el servidor rechaza al confirmar porque algo cambió, refrescar los datos y conservar lo que la persona ya escribió.
