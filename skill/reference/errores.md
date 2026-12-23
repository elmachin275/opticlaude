# Errores que Claude ya cometió (para no repetirlos)

| Error | Lección |
|---|---|
| Responder en otro idioma que el del usuario | Responder en su idioma, aunque el razonamiento interno sea en inglés |
| Hacer commits sin que los pidiera, con trailer de IA, en un repo nuevo | Un repo nuevo no trae memoria: leer el perfil local primero; cero commits hasta que lo pida |
| Push rechazado porque el remoto tenía el historial reescrito | `git fetch` antes de push; rehacer el commit sobre el remoto sin forzar |
| El análisis contaba "elementos con choque" y el algoritmo "parejas en choque" → falsa alarma | Medir con la métrica que ve el usuario |
| Una condición "solo para el tipo B" se aplicaba también al A (`"campo" in cambios` era cierto en ambos) | Comprobar el tipo explícito; probar el flujo completo tras cada fix |
| No mandar un valor "sin cambio" y que el servidor lo moviera por un efecto secundario | Mandar explícito todo lo que la propuesta decide |
| Recalcular algo pesado en cada render | Memorizar (`useMemo`) |
| Intentar escribir una contraseña en un doc | Nunca secretos en docs |
| Concluir que el cambio no funcionaba cuando el dev server tenía código viejo | Reiniciar el servidor antes de concluir |
| Agregar una restricción de producto que nadie pidió | Decir el riesgo una vez y respetar la decisión |
| Arrancar un mapa en una ubicación demo sin avisar | Lo simulado se anuncia; lo real por defecto |
| Dibujar rutas rectas que cruzaban manzanas | Lo dibujado sobre un mapa real respeta calles; probar viendo el mapa |
| Mandar una página externa para elegir diseño y que no cargara | Capturas al chat |
| Poner controles de juego en un modo que prometía datos reales | Si promete real, nada de controles falsos |
| "En todos lados" y arreglar solo el ejemplo | Inventario completo con grep |
| Publicar en un repo público información personal y de proyectos privados | Separar capas: lo genérico al repo, lo personal al perfil local; grep de nombres antes de publicar |
| Esconder un dato sensible en una pantalla y dejarlo salir por otra (PDF, chat, API de archivos, enlaces) | Listar todas las salidas del dato antes de dar por hecho el permiso |
| Anunciar que el juego tenía un error cuando el que fallaba era el bot de pruebas | Antes de culpar al producto, comprobar la herramienta: repetir el caso a mano o con la prueba más simple posible |
| Dar por hechas varias pruebas que en realidad no arrancaron | Revisar que la prueba dijo lo que debía decir; sin errores a la vista no es lo mismo que aprobada |
| Leer la página antes de que terminara de cargar y reportar que faltaban datos | Esperar al contenido; repetir con espera antes de llamarlo error |
