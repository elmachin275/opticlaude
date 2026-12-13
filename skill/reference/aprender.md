# Cómo aprende OptiClaude

La skill mejora sola si cada sesión deja algo escrito. Este es el ciclo.

## 1. Recolectar (durante el trabajo)
Anota mentalmente (o en una lista temporal) cada vez que pase algo de esto:
- Un error que tardó más de un intento en resolverse → **recetario**.
- Una técnica o algoritmo que funcionó y serviría en otro proyecto → **algoritmos / backend / frontend**.
- Una corrección del usuario ("no, se supone que…") → **errores** + la regla que había detrás.
- Una preferencia del usuario (idioma, estilo, git, gustos) → **perfil local**.
- Un dato del proyecto (decisión, estado, pendiente) → **memoria del proyecto** (sus docs o `proyectos/<repo>.md`).
- Algo que gastó tokens de más (explorar de más, reintentos, leer archivos enteros) → **tokens**.

## 2. Clasificar: ¿genérico o personal?
Pregunta: *¿le serviría a otra persona en otro proyecto?*

| Sí → capa **Conocimiento** (`reference/`) | No → capa **Perfil local** (`~/.claude/opticlaude-local/`) |
|---|---|
| "MapLibre en Vite 8 necesita `setWorkerUrl`" | "Al usuario no le gustan amarillo y café" |
| "Combinar dos filtros con `OR` en Prisma: usar `AND: [...]`" | "En el proyecto X la base corre en el puerto 5433" |
| "Medir el algoritmo con la métrica que ve el usuario" | "Commits sin trailer de Claude" |

Al pasar algo a la capa genérica: **quita nombres** de proyectos, clientes, personas, rutas de la compu,
IPs, dominios y datos del negocio. Escribe el patrón, no la anécdota.

## 3. Guardar sin duplicar
| Tipo | Archivo | Formato |
|---|---|---|
| Error con síntoma | `recetario.md` | **Síntoma** · causa · arreglo · (stack) |
| Técnica / algoritmo | `algoritmos.md`, `backend.md`, `frontend.md` | Problema → solución → cómo validarla |
| Regla de ingeniería | `reglas.md` | Regla \| por qué |
| Patrón de producto | `producto.md` | Patrón + ejemplo genérico |
| Paso de proceso | `flujo.md`, `pruebas.md` | Casilla de checklist |
| Trampa de versión | `stack.md` | Framework/versión → trampa → qué hacer |
| Error de Claude | `errores.md` | Error \| lección |
| Ahorro de tokens | `tokens.md` | Una línea |
| Preferencia del usuario | `~/.claude/opticlaude-local/perfil.md` | Viñeta en su sección |
| Historia del proyecto | `~/.claude/opticlaude-local/proyectos/<repo>.md` | Plantilla de abajo |

Antes de escribir: `grep` en la skill por la palabra clave. Si ya existe, mejora esa entrada en vez de crear otra.

## 4. Destilar (cada tanto)
- Si algo aparece en 2+ proyectos del perfil local, súbelo (anonimizado) a la capa genérica.
- Si una entrada nunca se usa o quedó vieja (versión superada), márcala u bórrala.
- Mantén `SKILL.md` corto: índice + reglas críticas. Lo detallado en `reference/`.
- Anota en `CHANGELOG.md` del repo qué se agregó.

## 5. Publicar
- El repo de la skill puede ser público: revisa con grep que no haya secretos, correos, IPs, rutas personales
  ni nombres de clientes antes de cada commit.
- Commit y push solo cuando el usuario lo pida.

## Plantilla de bitácora de proyecto (perfil local)
```
### <AAAA-MM-DD> — <tema>
- Pedido: <qué pidió, con sus palabras si es corto>
- Su lógica: <qué regla de producto hay detrás>
- Solución: <qué se hizo>
- Lo que aprendí: <y a qué archivo se subió, si era genérico>
```
