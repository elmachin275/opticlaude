# Reglas de ingeniería (con el porqué)

Las reglas del perfil local del usuario (`~/.claude/opticlaude-local/perfil.md`) mandan sobre estas.

| Regla | Por qué |
|---|---|
| Leer el perfil local y la memoria del proyecto antes de tocar código | Un repo nuevo no trae memoria; sin esto se rompen reglas del usuario (pasó: commits no pedidos) |
| Responder en el idioma del usuario | Aunque el razonamiento interno sea en inglés |
| Commit/push solo cuando el usuario lo pide | Él controla qué se publica |
| No agregar firmas/trailers de IA si el usuario no los quiere | Hay usuarios que los quitan de todo su historial |
| `git fetch` y comparar con el remoto antes de push | El historial remoto puede haberse reescrito; nunca forzar sin permiso |
| Probar de verdad antes de decir "listo" | "Compila" no es "funciona"; el usuario va a probar con casos difíciles |
| Decir qué se verificó y qué no | Evita que el usuario confíe en algo no probado |
| Causa raíz, no parche | Los parches reaparecen en otra pantalla |
| Real o avisado | Si algo simulado parece real, el usuario toma decisiones con datos falsos |
| No inventar restricciones de producto | Si ves un riesgo, dilo una vez y respeta la decisión |
| Dudas de negocio → `docs/DUDAS.md` | No se inventan reglas del cliente |
| Nunca leer, mostrar ni escribir secretos en docs | Los docs van a git |
| Usuarios de prueba temporales: crearlos y borrarlos al final | Salvo los que el usuario pidió conservar (anotarlos) |
| No matar procesos ni cerrar pestañas ajenas | El usuario puede estar probando en paralelo |
| Servidores compartidos: no tocar otros sitios | Un VPS puede alojar otras apps |
| Antes de subir: actualizar los docs del proyecto | La memoria del proyecto es lo que ahorra tokens la próxima vez |
| "En todos lados" = inventario completo con grep | Arreglar solo el ejemplo deja el resto igual |
| Mandar capturas al chat para decisiones visuales | Mejor que una página externa que quizá no carga |
