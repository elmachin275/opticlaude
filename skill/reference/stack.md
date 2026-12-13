# Versiones de frameworks con trampas conocidas

El entorno del usuario (sistema, versiones instaladas, dónde están sus repos) va en su perfil local.
Aquí solo trampas que le pasan a cualquiera. Formato: framework/versión → trampa → qué hacer.

## Regla general
- Si el framework es más nuevo que lo que conoces, **lee sus docs locales** (`node_modules/<pkg>/dist/docs/`,
  `AGENTS.md`, changelog) antes de escribir código. Adivinar APIs cuesta más tokens que leer.

## Next.js 16
- APIs distintas a versiones anteriores; `AGENTS.md` lo avisa y apunta a `node_modules/next/dist/docs/`.
- El middleware se llama `proxy` (`src/proxy.ts`).
- `cacheComponents: false` para apps 100% privadas donde todo depende de la sesión.
- Turbopack en Windows a veces sirve caché vieja → borrar `.next`.
- En desarrollo bloquea recursos si entras por una IP en vez de `localhost`.
- `next dev` reescribe `AGENTS.md`: commitearlo junto con el trabajo.
- `redirect()` lanza: en try/catch usar `unstable_rethrow`.

## Prisma 7
- `npm i prisma@latest` puede traer una RC → fijar versión exacta.
- Usa adaptador (`@prisma/adapter-pg`) y `prisma.config.ts`; el cliente generado no va a git.
- `npm audit fix` puede proponer bajar de versión mayor: no aplicarlo a ciegas.

## Vite 8 + MapLibre GL
- Worker: `import workerUrl from 'maplibre-gl/dist/maplibre-gl-worker.mjs?worker&url'; setWorkerUrl(workerUrl)`.
- `import * as maplibregl` (sin export default).

## Node 24
- Trae `WebSocket` nativo: útil para probar un servidor ws sin el navegador.

## Herramientas de Claude
- Vista previa del navegador: `.claude/launch.json` con el comando y puerto del dev server.
- Si la vista previa define `PORT`, que el backend use su propia variable.
- MCP que no conectan (Context7, shadcn, extensión de Chrome): seguir con Playwright o el navegador integrado y avisar.
