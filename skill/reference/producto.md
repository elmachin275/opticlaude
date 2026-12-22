# Patrones de producto (aplicarlos por defecto en funciones nuevas)

1. **Facilitarle la vida a quien opera.** Si alguien revisa registros uno por uno para decidir algo (p. ej. a qué zona va cada entrega), dale una vista que lo resuelva de un golpe: mapa con pines, selección por área (Shift+arrastrar), asignación masiva con atajos de teclado.
2. **Reusar lo que ya está en pantalla** en vez de abrir ventanas nuevas (ubicar un registro en el mapa grande que ya existe).
3. **Avisar, no bloquear.** El sistema advierte y la persona decide: un choque de horario se asigna igual con aviso y "Deshacer".
4. **Que se explique solo.** Si algo está deshabilitado, decir por qué en pantalla.
5. **Automático y manual.** Geocodificar al guardar *y* botón "Ubicar todos".
6. **Control granular en acciones masivas**: confirmar, listar a quién afecta, casillas para desmarcar, "Deshacer".
7. **Optimizar de verdad**: si no se puede evitar el problema, decirlo claro y dar salida (dejar sin asignar, resolver uno por uno).
8. **Dudas de negocio → preguntar al cliente** (`docs/DUDAS.md`), con una opción "por ahora".
9. **Datos de prueba para que el usuario juegue**, marcados y fáciles de borrar.
10. **Real o avisado.** Lo simulado se etiqueta ("Simulación", "de prueba") con botón a lo real.
11. **Herramienta, no juego.** Aunque la estética sea de videojuego, flujos y textos de app real. Si promete "real", nada de controles falsos.
12. **Libertad del usuario final.** No meter restricciones que nadie pidió; si hay riesgo, decirlo una vez.
13. **Campos libres cuando el universo es enorme** (modelos de coche, marcas) → texto libre + sugerencias (`datalist`).
14. **Lo popular se gana, no se otorga**: insignias por uso real, con umbral calibrado con datos.
15. **Identidad visible en todas partes**: si un dato distingue (nivel de cliente), mostrarlo con el mismo componente en todas las pantallas.
16. **Pensar en el producto final**: si es móvil, PWA primero; nativa (Capacitor) si hace falta tienda o GPS en segundo plano.
17. **Personalidad visual**: ofrecer paletas con carácter, no neutras por defecto; preguntar gustos y guardarlos en el perfil.
18. **Lo que no le toca a un rol no se muestra, ni bloqueado.** Filtrar en la consulta del servidor, no en la pantalla.
19. **Acción sin vuelta atrás para quien la hace → confirmar**, con lo que se le puede olvidar (cobro pendiente, fecha distinta), y que un administrador pueda revertirla con motivo.
20. **Roles por área**: partir de la tarea de la persona y quitar el resto; entregarlos prehechos y editables.
21. **Lo que cambia el precio no va puesto de antemano** (zona, tarifa, extra), y menos aún la opción de costo cero: quien no la vea se lleva un precio que no es el suyo. Empezar en "Elige…", mostrar "Total, sin X" mientras falta y validarlo también en el servidor.
