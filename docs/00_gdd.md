# LA HOYADA: Garita 04 — GDD unificado del Prólogo

Dec 7, 2026 · @Ezequiel

## Resumen

*LA HOYADA: Garita 04* es un FPS de terror folk andino para una sola persona. En 3 noches de octubre de 1998, el vigilante Mateo Choque decide a quién abre la compuerta de un puesto de control en la salida de La Paz hacia los Yungas. Este GDD reemplaza al plan maestro de *GARITA 04* y aplica las condiciones del tribunal del 7 de diciembre de 2026.

**Pitch de una línea:** un *Papers, Please* de terror en una garita de La Paz, donde los impostores son el Kharisiri, el Lari Lari y el Anchanchu.

**Pilares**

- **Un solo cuarto, máxima tensión:** garita de 4 × 4 m, una ventanilla, un patio con niebla.
- **Cada mentira deja al menos dos pistas que se pueden cruzar:** verbal, visual (UV o CRT) y sonora. Nunca se gana adivinando.
- **Lo andino es el gancho comercial:** el bestiario, la música y la lengua venden el juego antes que la mecánica.
- **Recursos que pesan:** 6 balas en el tambor, mate de coca contado, generador inestable.

**Decisiones del tribunal que ya forman parte del diseño**

1. Fechas del canon corregidas a jueves 29, viernes 30 y sábado 31 de octubre de 1998.
2. Finales con tabla de prioridad explícita y regla de muerte definida.
3. Diálogo no bloqueante: la cámara queda libre mientras se interroga.
4. Garita con 3 puntos de ataque: compuerta, ventanilla frontal y ventana lateral.
5. Visitantes modelados de la cintura para arriba y sin actuación de voz en el prólogo.
6. Prólogo como demo gratuita; la versión completa de 7 noches es la que se vende.
7. Las secuelas quedan congeladas como biblia de lore; no reciben horas de producción.

## Tecnologías y herramientas

Todo el stack es gratuito y corre en Windows; la única compra prevista es la tarifa de Steam Direct (100 USD).

| Área | Herramienta | Uso en el proyecto |
| --- | --- | --- |
| Motor | Godot 4 (última estable), renderer Forward+ | Juego completo en GDScript con tipado estático |
| Editor de código | VS Code + extensión godot-tools | Edición de scripts junto al editor de Godot |
| Versionado | Git + GitHub (repo privado `garita-04`) | Una rama por sistema, commits por entregable |
| Modelado y rigging | Blender, exportando `.glb` | Personajes de 700 a 1,100 triángulos y props |
| Texturas | Krita o Aseprite | Texturas de 64 a 256 px con filtro Nearest |
| Audio | Audacity o Reaper, jsfxr, Freesound y Sonniss (solo CC0) | Ambientes, efectos y grabaciones caseras de tarka, quena y wankara |
| Localización | Hoja de cálculo exportada a CSV | Claves `es` / `en` importadas por Godot como traducciones |
| Publicación | itch.io (herramienta butler), Game Jolt, Steamworks | Demo gratuita, página *Coming Soon* y versión completa |
| Marketing | OBS Studio y un editor de video | Clips verticales, GIFs y tráiler de 45 segundos |
| Cobros | Payoneer (itch.io) y una cuenta bancaria que acepte USD (Steam) | Recibir ingresos desde Bolivia |

## Canon fijo

Estos datos no cambian sin actualizar este GDD, porque el calendario de la pared, el cuaderno y los diálogos dependen de ellos.

**Cronología (octubre de 1998)**

| Fecha | Hecho |
| --- | --- |
| Sábado 31 de octubre de 1998 (madrugada) | Noche 3, 00:30. Víspera de Todos Santos. Asedio del Anchanchu a las 03:00, amanecer a las 05:30 |
| Viernes 30 de octubre | Noche 2, 23:15. Doña Marcela y la falsa Sonia |
| Jueves 29 de octubre | Noche 1, 22:30. Primer turno de Mateo. Ramiro y el "Padre" Anselmo |
| Miércoles 28 de octubre | Última página del cuaderno. Don Efraín desaparece. La radio de la garita deja de contestar. Fecha de la orden de Valdivia |
| Lunes 26 de octubre | Página 2 del cuaderno (Lari Lari) |
| Sábado 24 de octubre | Página 1 del cuaderno (Kharisiri). Último boleto sellado en el talonario |

**Regla de cierre del tramo:** el camino viejo se cerró en ambos sentidos a las 20:00 del jueves 29 por el derrumbe del kilómetro 18. Ninguna flota salió de la Terminal después de esa hora y ningún vehículo cruzó el retén de abajo después de esa hora.

**Personajes**

| Personaje | Rol | Datos fijos |
| --- | --- | --- |
| Mateo Choque | Protagonista, 28 años | Exmecánico de flotas de El Alto. Revólver Taurus .38 de su padre. Su hermana Lucía está en el Hospital de Clínicas |
| Sonia Mamani | Operadora de radio AM 820, 34 años | Sabe que las garitas 01 a 03 no cayeron por derrumbe. Muletillas: "copiame", "no me hagas renegar" |
| Don Efraín Quispe | Vigilante desaparecido, 56 años | 18 años en la Garita 04. Autor del cuaderno. Nunca aparece en el prólogo |
| Ramiro Condori | Visitante 1, humano | 42 años, chofer. Sube desde Yolosa con carga de mandarina. Cruzó el retén de abajo a las 19:15 |
| "Padre" Anselmo | Visitante 2, Kharisiri | Dice venir en la flota de las 21:30 |
| Doña Marcela Quispe | Visitante 3, humana | 58 años, hermana de Efraín, comerciante de la zona Garita de Lima |
| Falsa "Sonia" | Visitante 4, Lari Lari | Impermeable amarillo, cuello torcido en el CRT |
| Inspector Raúl Valdivia | Visitante 5, humano hostil | 45 años, agente de la DCC. Viene a recuperar el cuaderno y clausurar el puesto |
| El Anchanchu | Jefe de la Noche 3 | Campanillas de plata, ojos ámbar, ataca por los tres puntos de entrada |

**Lugares y organizaciones:** la Dirección de Control de Cuenca (DCC) y su anillo de 6 garitas son ficticios. El Hospital de Clínicas, la Garita de Lima, el río Choqueyapu y los Yungas son lugares reales que solo aparecen como escenario: ningún texto atribuye hechos a instituciones reales.

**Correcciones de continuidad aplicadas**

- Doña Marcela dice "Su radio no contesta desde el miércoles", no "desde el lunes".
- Ramiro viene de Yolosa con mandarinas en la ficha y en el diálogo.
- Su boleto de las 19:15 ahora es una pista válida: cruzó antes del cierre de las 20:00.
- Se elimina que Valdivia fue "mordido o rozado"; queda para la versión completa si se usa.
- La suite de documentos se numera del 01 al 05 de forma única, con este GDD como documento 00.

## Distribución de la garita

La garita tiene tres puntos de entrada, y el asedio del Anchanchu alterna entre ellos según por dónde suenan las campanillas.

&#91;embedded content: planta de la Garita 04 · 3 puntos de entrada\]

El escritorio corre bajo la ventanilla, así que el jugador interroga, revisa el CRT y acciona el panel sin darse vuelta. La pared de contexto queda a un giro de 90 grados a la izquierda, y la ventana lateral obliga a girar a la derecha durante el asedio. La compuerta y la «puerta metálica lateral» de la Biblia son el mismo elemento.

## Bucle jugable y reglas de detección

Cada noche dura de 10 a 15 minutos y repite el mismo ciclo: escuchar la radio, recibir a dos visitantes, decidir y sobrevivir a lo que esa decisión provoque.

1. **Inicio de turno (1 a 2 min).** Sonia transmite por AM 820 la regla nueva de la noche. Se encuentra la página nueva del cuaderno.
2. **Llegada (30 s).** El visitante aparece en la niebla. Hay pasos en la grava si es humano; si no hay pasos, suena la nota de tarka.
3. **Interrogatorio (2 a 4 min).** Hay 3 preguntas por visitante y las herramientas se pueden usar en cualquier orden. La cámara queda libre durante todo el diálogo.
4. **Decisión.** Abrir la compuerta, rechazar o disparar por la tronera de la ventanilla.
5. **Consecuencia (0 a 4 min).** Recompensa, retirada o asedio.
6. **Cierre de noche.** Recuento de balas, batería y mate; evento de radio o del generador.

**Herramientas y recursos**

| Herramienta | Dónde está | Qué hace | Recurso que gasta |
| --- | --- | --- | --- |
| Revólver .38 | En mano | 6 balas, recarga bala por bala (0,55 s cada una) | Balas: arranca con 6 en el tambor + 6 de reserva |
| Linterna UV | En mano (alternable con F) | Revela residuo oleoso en manos y mangas | Batería: 100 %, gasta 4 % por segundo encendida |
| Mate de coca | Escritorio, zona izquierda | Quita el sopor al instante | Usos: 2 al inicio, +2 si Doña Marcela entra |
| Radio AM | Escritorio, zona derecha | AM 820 (Sonia) y AM 1140 (frecuencia fantasma) | Ninguno |
| Monitor CRT | Escritorio, esquina derecha | Muestra el patio desde otra cámara: revela lo que la ventana oculta | Ninguno; se apaga si cae el generador |
| Panel de control | Escritorio, zona derecha | Palancas COMPUERTA, REFLECTOR y GENERADOR | Reactivar el generador deja 3 s indefenso |
| Talonario y ranura | Escritorio, centro | Recibir y comparar boletos, cédulas y órdenes | Ninguno |

**Reglas por entidad.** Cada impostor deja al menos dos pistas independientes, y cada humano pasa al menos dos pruebas.

| Entidad | Pista verbal | Pista visual | Pista sonora o sensorial | Contramedida |
| --- | --- | --- | --- | --- |
| Kharisiri ("Padre" Anselmo) | Dice venir en la flota de las 21:30, después del cierre | Manos y mangas brillan bajo la UV, no parpadea | Sin pasos en la grava, campanilla bajo el abrigo, sopor creciente | Beber mate, rechazarlo o dispararle tras descubrirlo |
| Lari Lari (falsa Sonia) | Repite frases literales de la radio y no responde sobre Garita 03 | En el CRT aparece agachado, con el cuello torcido y los ojos blancos | La Sonia real contesta en AM 820; mirarlo más de 3 s dispara estática y silbido de quena | Mirar abajo o al CRT, apagar el reflector, disparar en la ventana lateral |
| Anchanchu | Promete curar a Lucía por AM 1140 | Ojos ámbar y destellos de las campanillas, visibles en el apagón | Campanillas en audio 3D marcan por dónde atacará | Mantener el generador, encender el reflector y acertar disparos |

**Sopor del Kharisiri:** mientras Anselmo habla, una viñeta oscura cubre la pantalla y sube un zumbido. Llega al máximo en 45 s. Si llega al máximo, Mateo se duerme y Anselmo entra. El mate lo reinicia a cero.

**Mirada al Lari Lari:** si el centro de la cámara apunta al rostro del Lari Lari durante 3 s seguidos, salta contra la ventana lateral y empieza el asedio.

## Las 3 noches

El guion completo vive en el documento 01 (Biblia) y en el 05 (localización); esta tabla fija qué entra en el prólogo y qué produce cada decisión.

| Noche | Visitante | Verdad | Si abres | Si rechazas | Si disparas |
| --- | --- | --- | --- | --- | --- |
| 1 · jueves 29 | Ramiro Condori | Humano | +3 balas, +50 % de batería, pista del hombre de abrigo gris | Se pierde en la niebla; grito en AM 1140 | Muere; Sonia pregunta por el disparo. Activa la ruta al Final C |
| 1 · jueves 29 | "Padre" Anselmo | Kharisiri | Entra y ataca dentro: 2 disparos antes de que te alcance | Deja una marca grasosa en el vidrio y se va | Si ya lo descubriste: huye herido, gastas 1 o 2 balas |
| 2 · viernes 30 | Doña Marcela Quispe | Humana | +2 balas, +2 usos de mate; promete volver al amanecer | Deja ajo y coca en la ranura (+1 uso de mate) y se va | Muere; Sonia corta la comunicación esa noche. Activa la ruta al Final C |
| 2 · viernes 30 | Falsa "Sonia" | Lari Lari | Asedio: 3 aciertos entre ventana y compuerta con cortes de luz | Si lo desenmascaraste: un intento de forzar la ventana lateral, 2 aciertos | Tras comprobarlo en el CRT: huye por el techo |
| 3 · sábado 31 | Inspector Valdivia | Humano hostil | Se lleva el cuaderno, deja 4 balas, rompe la radio y te encierra. Activa la ruta al Final B | Se va; se oyen disparos y campanillas. Conservas el cuaderno | Muere; su maletín deja un documento de la DCC. No cuenta como inocente |
| 3 · sábado 31 | El Anchanchu | Jefe | No se puede abrir: la palanca de la compuerta queda bloqueada | — | Asedio de 3 embates a las 03:00, 2 aciertos por embate |

**Eventos de cierre**

- **Noche 1:** la radio salta sola a AM 1140 (morenada rota) y aparece la página 2 del cuaderno detrás del CRT.
- **Noche 2:** el generador cae 10 s; las campanillas dan una vuelta completa a la garita; la página 3 aparece bajo la compuerta.
- **Noche 3:** pututu lejano, la lluvia se detiene y empieza el asedio.

**Economía de balas:** se empieza con 12 (6 + 6). En el peor caso razonable se gastan 13: Anselmo dentro (2), Lari Lari (3), Anchanchu (6) y 2 fallos. Las recompensas de los humanos marcan la diferencia, y eso es lo que hace que abrirles valga el riesgo.

## Finales y muerte

El final se decide en este orden; gana el primero cuya condición se cumple.

| Prioridad | Final | Condición |
| --- | --- | --- |
| 1 | **C · Sin Ajayu** | `disparo_inocente` (Ramiro o Doña Marcela) **o** Mateo muere en la Noche 3 |
| 2 | **B · Silencio Oficial** | `cuaderno_entregado` **o** rechazaste a Ramiro **y** a Doña Marcela |
| 3 | **A · Amanecer en la Cuenca** | Cualquier otro caso: sobreviviste, conservas el cuaderno y salvaste al menos a un inocente |

**Variantes del Final A.** Si Doña Marcela entró, ella llega con el camión de auxilio (texto original). Si solo entró Ramiro, él llega con la camioneta de auxilio del refugio de abajo. Son dos párrafos de narración; el resto del final es el mismo.

**Muerte en las Noches 1 y 2:** pantalla de muerte y la noche se reinicia desde la transmisión de Sonia, con el inventario y los flags que había al empezarla.

**Muerte en la Noche 3:** lleva directo al Final C, porque es el clip que más se va a compartir.

**Flags que guarda `GameManager`**

| Flag | Se activa cuando |
| --- | --- |
| `ramiro_salvado` / `ramiro_rechazado` / `ramiro_disparado` | Decisión sobre Ramiro |
| `anselmo_entro` / `anselmo_descubierto` | Le abriste al Kharisiri / lo viste bajo la UV o le preguntaste por la flota |
| `marcela_salvada` / `marcela_rechazada` / `marcela_disparada` | Decisión sobre Doña Marcela |
| `larilari_desenmascarado` | Probaste la radio AM 820 o lo viste en el CRT antes de decidir |
| `cuaderno_entregado` | Le abriste a Valdivia |
| `valdivia_disparado` | Disparaste a Valdivia |
| `disparo_inocente` | `ramiro_disparado` o `marcela_disparada` |

## Arquitectura técnica en Godot

El código del Sprint 1 (`GameManager`, `Player`, `Revolver`, `Interactable`, `GateButton`) se mantiene; los sistemas nuevos se construyen encima.

**Capas de física:** 1 Mundo · 2 Interactuables · 3 Enemigos.

**Capas de render:** 1 Todo · 10 Solo jugador · 11 Solo CRT. La cámara del jugador ve 1 y 10; la cámara del CRT ve 1 y 11.

| Sistema | Implementación | Archivo |
| --- | --- | --- |
| Visitantes guiados por datos | Recurso `VisitorData` con id, claves de texto, pistas, `es_impostor`, recompensas y animaciones. Un `.tres` por visitante | `scripts/resources/VisitorData.gd`, `data/visitors/*.tres` |
| Diálogo no bloqueante | `DialogueUI` muestra opciones con teclas 1, 2 y 3 y no toca `input_locked`; el jugador puede mirar, usar la UV o el CRT mientras habla | `scenes/ui/DialogueUI.tscn` |
| Monitor CRT | `SubViewport` con una `Camera3D` en el patio; su textura va en la pantalla del monitor con un shader de líneas de escaneo. Los visitantes con doble apariencia tienen una malla en la capa 10 y otra en la 11 | `scenes/environment/CrtMonitor.tscn` |
| Revelación UV | `SpotLight3D` morado en la mano. Cada visitante tiene marcadores de manos; si un marcador está dentro del cono (ángulo y distancia) y la linterna está encendida, se activa su material emisivo | `scenes/player/UvFlashlight.gd` |
| Mirada | Producto punto entre la dirección de la cámara y la dirección al rostro del visitante; por encima de 0,97 suma tiempo, y a los 3 s emite `gaze_exceeded` | `scripts/systems/GazeTracker.gd` |
| Sopor | `CanvasLayer` con un shader de viñeta cuyo parámetro sube de 0 a 1 en 45 s; el mate lo reinicia | `scenes/ui/DrowsinessOverlay.tscn` |
| Energía | Autoload `PowerManager` con estados del generador y del reflector; las luces, el CRT y el panel escuchan sus señales | `autoload/PowerManager.gd` |
| Radio | Dos frecuencias; cada noche tiene una lista de transmisiones por clave. Todo el audio pasa por el bus `Radio_AM` | `scenes/props/Radio.tscn` |
| Noches | `NightDirector` ejecuta una secuencia de pasos por noche (transmisión, visitante, evento) definida en un recurso | `scenes/main/NightDirector.gd`, `data/nights/*.tres` |
| Guardado | Un archivo en `user://` con la noche actual, el inventario y los flags al empezar cada noche | `autoload/SaveManager.gd` |
| Localización | `data/localization/hoyada_text.csv` con columnas `keys,es,en`; todos los textos usan `tr("CLAVE")` | Project Settings → Localization |
| Audio | Buses Master, Ambient, Music, SFX\_3D y Radio\_AM (con filtro pasa banda) | `default_bus_layout.tres` |

**Estructura de carpetas actualizada**

```text
res://
├── autoload/        GameManager, PowerManager, SaveManager, AudioManager
├── scenes/
│   ├── main/        Main.tscn, NightDirector
│   ├── environment/ GaritaLevel.tscn, CrtMonitor.tscn
│   ├── player/      Player, Revolver, UvFlashlight
│   ├── props/       Radio, Panel, Notebook, MateCup, Ticketbook
│   ├── npcs/        VisitorBase.tscn, ThreatBase.tscn
│   └── ui/          HUD, DialogueUI, DrowsinessOverlay, InspectView
├── scripts/
│   ├── interaction/ Interactable, GateButton
│   ├── resources/   VisitorData, NightData
│   ├── systems/     GazeTracker
│   └── debug/       TestTarget
├── data/
│   ├── visitors/    ramiro.tres, anselmo.tres, marcela.tres, larilari.tres, valdivia.tres
│   ├── nights/      night_1.tres, night_2.tres, night_3.tres
│   └── localization/ hoyada_text.csv
├── assets/
│   ├── characters/  chr_*/ (.glb + texturas)
│   ├── props/       hero/, desk/, wall/
│   ├── textures/    entorno
│   ├── audio/       ambient/, music/, entities/, sfx/, voice/
│   └── fonts/
├── shaders/         ps1_vertex_snap, crt_scanlines, drowsiness_vignette
├── docs/            00_gdd a 05_localizacion
└── builds/          ignorada por Git y por Godot
```

Respecto a la estructura creada en el Sprint 1: renombrar `assets/audio/ambience` a `ambient`, y crear `assets/audio/entities`, `assets/audio/voice`, `assets/characters`, `assets/props`, `scenes/props`, `scripts/systems`, `data/nights` y `data/localization`.

## Alcance de producción

El prólogo entra en unas 20 semanas a tiempo parcial porque el arte se limita a lo que la cámara realmente ve desde la garita.

**Personajes**

| Personaje | Qué se modela | Animaciones |
| --- | --- | --- |
| Ramiro, Doña Marcela, Valdivia | Torso, cabeza y brazos (unos 600 triángulos) + silueta lejana sin detalle para la llegada | Idle, gesto de hablar, reacción a la UV, entregar por la ranura |
| Anselmo (Kharisiri) | Torso con abrigo en un bloque + máscara UV en las manos | Idle quieto, levantar manos, ataque |
| Lari Lari | Malla erguida (capa 10) + malla agazapada con ojos emisivos (capa 11) | Idle, ladeo de cabeza, salto a la ventana |
| Anchanchu | Solo brazos en los barrotes, capucha, ojos emisivos y campanillas | Agarre, golpe, retirada |

Mateo no se modela: solo se ven las manos con el revólver y la linterna.

**Props:** los 5 conjuntos del documento 03 entran completos. El cuaderno usa un solo modelo con tres texturas, una por noche.

**Audio:** entra el inventario del documento 04 con dos niveles de prioridad.

- **Obligatorio para la demo:** las 5 capas de ambiente, los efectos del revólver, el panel, la radio, los pasos en grava, las campanillas y `mus_presagio_tarka`.
- **Pulido (si da el tiempo):** el resto de la música, las voces de Sonia procesadas y las variaciones de pasos.

**Voz:** sin actuación de voz. Subtítulos con murmullos procesados para los visitantes; en la radio, estática con ritmo de habla.

**Texto:** primero el guion completo en español; el inglés del documento 05 se completa en el Sprint 7. Faltan claves por escribir: reacciones de Ramiro al rechazo, de Anselmo al abrirle, del Lari Lari, la carta de Marcela y el comunicado de la DCC del Final B.

**Pasa a la versión completa de 7 noches**

- El Lari Lari usando la voz de Ramiro si él murió.
- La cinta grabada de Don Efraín y el hilo de Valdivia contaminado.
- Actuación de voz.
- Los visitantes 7 en adelante y las garitas 05 y 06.

## Plan de sprints y lanzamiento

La demo del prólogo sale hacia la semana 20 (alrededor de mayo de 2027, contando desde mediados de diciembre de 2026), y la página de Steam abre en la semana 11.

| Sprint | Semanas | Entregable | Está listo cuando |
| --- | --- | --- | --- |
| 1 | 1–2 | Caja gris con los 3 puntos de entrada, jugador, revólver, compuerta | Las 8 pruebas del Sprint 1 pasan en la nueva distribución |
| 2 | 3–5 | `VisitorData`, `DialogueUI` no bloqueante, linterna UV, sopor y mate | Ramiro y Anselmo jugables en caja gris, con todas sus pistas |
| 3 | 6–8 | CRT por capas, radio con 2 frecuencias, `PowerManager`, reflector, mirada | La falsa Sonia jugable con sus 3 pistas y su asedio |
| 4 | 9–10 | **Vertical slice de la Noche 1 con arte final** de la garita, Ramiro y Anselmo | 10 minutos que se pueden grabar para el tráiler |
| 5 | 11–14 | Pagar Steam Direct, abrir *Coming Soon*. Noches 2 y 3 completas, Valdivia, asedio del Anchanchu | Las 3 noches de principio a fin en caja gris con arte parcial |
| 6 | 15–17 | Arte de Marcela, Lari Lari, Valdivia y Anchanchu; audio obligatorio | Todo el prólogo con arte y audio final |
| 7 | 18–19 | Finales, menús, guardado, localización al inglés, pruebas con 5 jugadores | Los 3 finales alcanzables; nadie se traba sin saber qué hacer |
| 8 | 20 | Builds Windows y Linux, páginas en itch.io, Game Jolt y demo de Steam | Demo publicada y envío a la lista de creadores |

**Estrategia de lanzamiento**

1. **Español primero.** Lista de 50 creadores de terror hispanohablantes (Bolivia, Perú, México, Argentina, Chile, España), armada desde el Sprint 4. El inglés es el segundo idioma de lanzamiento.
2. **Steam *Coming Soon* en la semana 11** con cápsula, 5 capturas y el tráiler del vertical slice. Desde ahí, cada clip termina con "Agrégalo a tu lista de deseados".
3. **Demo gratuita** en itch.io, Game Jolt y como demo en Steam. No se cobra el prólogo.
4. **Steam Next Fest:** inscribir la demo en la primera edición posible después de la semana 20. Estos festivales suelen hacerse en febrero, junio y octubre; confirmar fechas y plazo de inscripción en Steamworks.
5. **Versión completa de 7 noches** a la venta en Steam, precio objetivo de 8 a 10 USD con precio regional para Latinoamérica.
6. **Cobros:** Payoneer en itch.io (modo *Collected by itch.io*) y cuenta bancaria que acepte USD para Steam, verificadas antes de la semana 11.

## Viralidad y métricas

No se puede planificar que el juego se haga viral en un mes; lo que sí se planifica es que cada partida produzca clips compartibles y que cada visita deje una wishlist.

**Momentos diseñados para clip** (cada uno dura menos de 30 segundos y se entiende sin contexto)

- La mano de Anselmo brillando bajo la UV mientras dice "Don Efraín usaba la misma".
- La Sonia real gritando por la radio "¡Yo sigo en el sótano!" con la falsa Sonia frente al vidrio.
- La falsa Sonia de pie en la ventana y agazapada en el CRT, en el mismo plano.
- Disparar a Ramiro y encontrar su boleto legítimo en el barro.
- El Final C: "Qué frío más crudo, ¿no? Pase, no tenga miedo".

**Métricas que se revisan cada semana desde la apertura de *Coming Soon***

| Métrica | Dónde se mide | Para qué sirve |
| --- | --- | --- |
| Wishlists acumuladas y por día | Steamworks | Indicador principal de éxito del lanzamiento |
| Descargas de la demo | itch.io, Game Jolt, Steamworks | Alcance real del prólogo |
| Tiempo mediano de juego de la demo | Steamworks | Si es menor a 10 minutos, la Noche 1 pierde a la gente |
| Videos de creadores publicados | Seguimiento manual en una hoja | Qué creadores convierten en wishlists |
| Final alcanzado (A, B o C) | Contador local anónimo, opcional | Balance de dificultad y de las pistas |

**Pregunta abierta:** definir la meta de wishlists antes de abrir *Coming Soon*, para decidir con datos si la versión completa se lanza o se replantea.
