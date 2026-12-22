# Algoritmos y técnicas que ya funcionaron

## 1. Asignación con restricciones (autoasignar choferes a viajes)
Problema: repartir entregas/recolecciones del día entre choferes minimizando choques de horario y km,
respetando sede, emparejando carga y prefiriendo que recoja quien entregó.

1. **Voraz por hora**: ordenar viajes por hora; a cada uno, el chofer válido (misma sede) con menor costo
   incremental (choque ≫ km ≫ desbalance de carga ≫ "no es quien entregó").
2. **Búsqueda local** encima: mover un viaje a otro chofer o intercambiar dos; aceptar si baja el costo total;
   repetir hasta que nada mejore. El voraz solo fallaba; con búsqueda local llegó al mínimo en todos los casos medidos.
3. **Contexto completo**: considerar viajes de otros días/sedes que ya ocupan al chofer; los atrasados
   (de días anteriores) no cuentan para choques por su hora vieja.
4. **Si no hay solución sin choque**: decirlo y dejar elegir (asignar con choque / dejar sin chofer; se recuerda la elección).
5. **Validación**: script temporal que carga el día igual que la página y compara contra **búsqueda exacta**
   (todas las combinaciones, viable con pocos viajes). Métrica = la que ve el usuario (parejas en choque).

Plantilla general: *voraz para arrancar → búsqueda local para pulir → exacta en casos chicos para medir*.

## 2. Grafo de calles sin servicio externo
- Bajar tiles vectoriales z14 de la zona (3×3, caché) y leer la capa `transportation` con `@mapbox/vector-tile` + `pbf`.
- Unir líneas en un grafo: nodos redondeados a ~1 m para coser bordes entre tiles.
- **Rectas** (para arrancones): continuar solo si el giro es < 10–18°.
- **Rutas**: Dijkstra; en cada punta sembrar las ~6 aristas más cercanas penalizando distancia al toque (evita islas).
- **Bots**: circulan sobre el mismo grafo tomando la continuación más recta.
- Fallback a línea recta si no cargó (avisado). Cálculo de una ruta < 20 ms.
- **Precalentar** el grafo al recibir la posición (`roads.warm(pos)`) para que el cálculo sea síncrono después.
- Limitación: z14 omite calles chicas → para producción OSRM/Valhalla con OSM completo.

## 3. Cronometraje con GPS
- Usar el `timestamp` de cada lectura, convertido al reloj del servidor.
- Proyectar cada fix sobre el trazado; interpolar el instante exacto en que se cruza salida/meta entre dos lecturas.
- Tolerancia de salida en falso ~4 m. Fuente visible: "GPS en vivo · ±m" o "Simulación".

## 4. Movimiento suave en vivo
- Servidor manda estado cada 500 ms; el cliente interpola en `requestAnimationFrame` y extrapola con velocidad (`d + v·dt`) sobre la ruta.

## 5. Emparejamiento por cercanía
- Distancia haversine; radio 900 m; presencia por WebSocket.

## 6. Densidad adaptativa
- Tamaño según cantidad del día: grande ≤4, mediano ≤7, chico ≤11, mini 12+; mostrar hasta 16 y luego "+N más".
- Regla: "más grande pero que no se encime" = escalar por densidad.

## 7. Umbrales calibrados con datos
- Insignia "popular" por número de intentos: 400 marcaba a casi todos; 2,500 dejaba los 3 más corridos. Calibrar mirando la distribución real.

## 8. Geocodificación
- Al guardar el registro (automático) + botón "Ubicar todos" (manual).
- Nominatim desde el servidor, 1 petición/seg, solo con acción del usuario. Variantes de dirección + validar misma calle.
- **No fijar la ciudad en la búsqueda**: tomarla de la dirección y usar la de siempre solo si no dice ninguna; hay calles con el mismo nombre en ciudades vecinas. Reconocerla solo como parte aparte ("…, Centro, Ciudad"), no dentro del nombre de una calle o colonia.

## 9. Imagen de perfil ligera
- `canvas`: recortar a cuadrado, 160 px JPEG → data URL ~10 KB; no mandarla en cada mensaje del socket.

## 10. Límite de intentos sin revelar usuarios
- 5 fallos por correo o 20 por IP → 15 min. Si el correo no existe, comparar contra un hash de relleno (mismo tiempo).
