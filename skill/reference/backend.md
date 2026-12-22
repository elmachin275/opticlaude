# Backend

## Checklist de seguridad (15 puntos)
1. Claves solo en el servidor; `.env` nunca en git.
2. Base solo en localhost, `scram-sha-256`.
3. Contraseñas con bcrypt 12 (re-hash al entrar si estaban con menos); 8–72 caracteres; la nueva distinta a la actual.
4. Validación con Zod + permisos + pertenencia (sede/tenant) **en cada acción del servidor**.
5. Sin `dangerouslySetInnerHTML`; solo ORM (sin SQL armado a mano).
6. Límite de intentos (login y cambio de contraseña) con hash de relleno para correos inexistentes. IP = última de `X-Forwarded-For` si hay proxy.
7. Cabeceras: X-Frame-Options DENY, nosniff, Referrer-Policy, Permissions-Policy mínima, COOP, HSTS en prod, sin X-Powered-By.
8. **CSP con nonce por petición** (`script-src 'nonce-…' 'strict-dynamic'`, `frame-ancestors 'none'`, tiles del mapa permitidos).
9. **Sesiones revocables**: `sesionVersion` en el JWT; incrementar al cambiar contraseña/rol/correo, desactivar, o "cerrar sesión en los demás aparatos".
10. Contraseña temporal obligatoria de cambiar al entrar (el proxy solo deja entrar a /perfil).
11. Redirección post-login segura (bloquear `//sitio`, `/\sitio`), con tests.
12. Errores: al usuario solo mensajes escritos para él; internos genéricos y al log.
13. Validar variables al arrancar en producción; terminar el proceso con el motivo si faltan.
14. Sin CORS abierto; Server Actions con revisión de origen.
15. `npm audit` revisado y documentado (no aplicar "fixes" que bajan versiones mayores).

## Sesión propia (Next 16) en vez de Auth.js
- `jose` (JWT en cookie httpOnly) + `bcryptjs`, según la guía oficial de Next 16. `session.ts` + `dal.ts` (`getUsuario`).
- En Next 16 el middleware se llama `proxy` (`src/proxy.ts`).

## Prisma 7
- Versión fija. Adaptador `@prisma/adapter-pg` + `prisma.config.ts`; cliente generado en `src/generated/prisma` (fuera de git).
- Filtros: no esparcir objetos con `OR` sobre otros con `OR`; usar `AND: [...]`.
- PostgreSQL local en Windows sin Docker; se puede usar un cluster propio en otro puerto (5433) para no depender del servicio.

## Acciones del servidor
- Un helper `errorDe(e)` que deja pasar redirecciones de Next (`unstable_rethrow`) y oculta errores internos.
- Si el servidor tiene efectos secundarios, el cliente manda explícito todo lo que decide.
- Montos: no permitir pago mayor al saldo; si quedó pagado de más, mostrar "A favor del cliente".
- Recalcular totales/impuestos igual que el formulario cuando se cambia un flag después (p. ej. activar "requiere factura" debe sumar el impuesto como lo haría el formulario).

## Tiempo real (Node + ws)
- Monorepo npm: `apps/web`, `apps/server`, `packages/shared` (protocolo tipado compartido).
- Estado cada 500 ms; el cliente interpola. Para escalar: Redis para presencia/salas y varias instancias.

## Despliegue en VPS Windows + IIS
- App como servicio con **WinSW** en `127.0.0.1:PUERTO`; IIS con ARR como proxy inverso; PostgreSQL solo localhost; respaldo diario programado.
- Sin dominio: `http://IP:8080` con `SIN_HTTPS=1` (cookie no segura). Con dominio: registro A → IP, `win-acme` para Let's Encrypt, quitar `SIN_HTTPS`, cerrar 8080.
- Guía escrita para que **otro Claude en el VPS** la siga sin romper otros sitios. El usuario escribe las contraseñas.
- Correr migraciones nuevas al desplegar (listarlas en CONTEXTO).
- Después: cambiar contraseña de admin, quitar `SEED_ADMIN_PASSWORD`.

## Servicios gratis que funcionan
- Mapas: Leaflet + OSM (2D), MapLibre + OpenFreeMap (vectorial/3D, sin key). Geocodificación: Nominatim (1 req/s).
- Google Maps embebido requiere API key con facturación; los enlaces a Google Maps con lat/lng no.

## Cambios de estado y archivos adjuntos
- Doble toque o dos pestañas: actualizar con el estado anterior en el `where`, no solo con el id.
- Guardar el cambio de estado y su evidencia en la misma escritura. Validar todo antes de escribir archivos, y borrarlos si la base falla.
- Fotos de celular: achicarlas en el navegador (canvas, ~1600 px, JPEG 0.8) baja de varios MB a menos de 1 MB.
- Un permiso nuevo que se separa de otro: la migración se lo da a los roles que ya podían hacerlo.
- Enlaces de Google Maps con paradas: en el navegador móvil solo 3 intermedias; partir en tramos.

## Operaciones que no se deben duplicar (cobros, pedidos, reservas)
- **Reintento tras perder la conexión**: el servidor pudo haber guardado aunque el usuario no vio la respuesta. Hacerlo idempotente: una clave por intento generada en el cliente, con índice único, y si ya existe devolver el resultado original.
- Sin clave: buscar dentro de la misma transacción un registro idéntico y reciente (misma persona, fechas, total y renglones) y devolver ese. Es una aproximación: dos operaciones iguales a propósito dentro de la ventana cuentan como una.
- Deshabilitar el botón ayuda, pero no protege del reintento ni de dos pestañas.
- **Revisar y guardar en la misma transacción, con candado** (`pg_advisory_xact_lock` o `SELECT … FOR UPDATE`). Si la existencia o el saldo se revisan antes de abrirla, dos peticiones a la vez ven lo mismo libre y las dos se guardan.
- Todos los módulos que tocan el mismo recurso usan el mismo candado y la misma función de disponibilidad.
- Recalcular precios y totales en el servidor; si el total ya no es el que vio el usuario, no cobrar y avisar.

## Revisiones de seguridad con plugins de Claude Code
| Plugin | Para qué sirve | Cuándo |
|---|---|---|
| Security Guidance | Avisa de patrones peligrosos al editar y revisa el diff al terminar el turno y al hacer commit | Siempre activo, como primera red |
| Claude Security | Escaneo con varios agentes que verifican cada hallazgo; puede proponer parches | Antes de publicar o tras cambios grandes; pide confirmar porque gasta bastante |
| differential-review | Revisa un diff, commit o PR: historial, a quién afecta y qué quedó sin prueba | Cambios en permisos, sesiones, pagos o datos sensibles |
| supply-chain-risk-auditor | Dependencias con avisos conocidos, abandonadas o que corren scripts al instalarse | Al agregar o actualizar paquetes y antes de publicar |

- Antes de instalar un plugin, leer lo que trae: hooks, scripts, servidores MCP, permisos, qué manda fuera y si pide cuenta. Un hook corre solo, con los permisos del usuario.
- Son apoyo, no garantía: un reporte limpio no reemplaza la checklist de arriba ni las pruebas de permisos.
