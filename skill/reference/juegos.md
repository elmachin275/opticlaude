# Juegos (Godot 4, 2D en pixel art)

Lo que ya costó tiempo una vez en un run 'n gun con niveles al azar. Lo de probar sirve para cualquier motor.

## Arte y texto
- **Los dibujos en cuadrícula de pixeles, el texto nunca.** Si todo pasa por la misma cuadrícula de baja resolución, las letras salen borrosas. Dibujar el texto encima, a la resolución de la ventana.
- Revisar la nitidez también en la ventana incrustada del editor: su tamaño no es múltiplo exacto y ahí se nota primero.
- Efectos que no rompen el estilo: giros y tamaños por pasos, sin degradados ni rotaciones suaves.
- **Que se distinga lo que mata**: contorno de un color reservado para enemigos y lo que lanzan; nunca en lo del jugador. Validarlo con capturas sobre todos los fondos.
- Un barranco que mata y un hueco al que sí se baja no se pueden ver igual: marcarlos distinto y dejar que la cámara enseñe el fondo.

## Varios personajes o temas
- Cuando entra el segundo personaje, hacer inventario de textos, letras, colores, sonidos de menú y controles que quedaron con el tema del primero.
- Controles por personaje: una pestaña para cada uno con el nombre de SUS habilidades. Si las teclas se comparten, decirlo en pantalla.
- Interfaz común: preguntar qué puede hacer el personaje (`"cuenta" in j`), no suponer que es "el otro".

## Niveles al azar
- Armar con piezas hechas a mano y validar cada combinación: que exista camino de principio a fin y salida de cada hoyo, con el salto real de cada personaje.
- Al quitar una habilidad de movimiento, repetir esa validación y buscar textos y mejoras que dependían de ella.
- Guardar la semilla de cada partida; sin ella un fallo no se puede repetir.

## Movimiento y proyectiles
- Un objeto que se mueve cambiando `position` atraviesa paredes: lanzar un rayo entre la posición anterior y la nueva, y rebotar o parar ahí.
- Al elegir blanco, revisar que haya línea de vista; si no, los tiros se van contra enemigos detrás de la piedra.
- Enemigos: que no actúen ni disparen desde fuera de la pantalla.

## Sonido y licencias
- Medir el volumen de todos los efectos juntos, no uno por uno: el que se hizo aparte suele quedar mucho más fuerte o flojo que los demás.
- Música, letras y dibujos ajenos: solo con licencia que permita vender, y anotar autor y licencia en un archivo de créditos el mismo día que se agregan.

## Probar sin jugar a mano
- [ ] **Jugador automático** que termina partidas completas, con semilla fija y tiempo límite.
- [ ] **Teclas al azar** por minutos: errores, nodos que crecen sin parar, cuadro más lento, personaje congelado.
- [ ] Todos los personajes en todos los niveles, no solo el primero.
- [ ] Capturas de cada menú con cada personaje: el texto que no cabe solo se ve ahí.
- [ ] Si el jugador automático se atora: registrar posición, velocidad y piso; sacar foto y mapa del lugar; repetir el tramo con teclas simples. Así se separa torpeza del bot de error del nivel.
- [ ] Un bot invencible prueba que el nivel se puede terminar, no qué tan difícil está. Decirlo al reportar.
- [ ] Correr las pruebas en una **copia** del proyecto con otro nombre: así usa otra partida guardada y no pisa el juego que la persona tiene abierto.
