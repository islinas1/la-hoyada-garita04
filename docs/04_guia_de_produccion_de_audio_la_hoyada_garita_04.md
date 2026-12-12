# 04. GUÍA DE PRODUCCIÓN DE AUDIO: *LA HOYADA: Garita 04*

> **Parte 4 de 5 — Suite de Documentación del Proyecto**
> 1. `la_hoyada_garita04_biblia_guion.md` — Lore de franquicia, ambientación, elenco, bestiario y guion de las 3 noches.
> 2. `la_hoyada_garita04_arte_personajes.md` — Estándar PS1 / *low-poly* y fichas visuales de los 6 visitantes y las 3 entidades.
> 3. `la_hoyada_garita04_arte_props.md` — Estándar *low-poly*, fichas de modelado de props y distribución espacial.
> 4. `la_hoyada_garita04_audio.md` — Inventario cerrado de archivos de audio, diseño sonoro andino y pautas de importación en Godot 4 *(este archivo)*.
> 5. `la_hoyada_garita04_localizacion_en.md` — Localización completa al inglés y estructura de claves para traducción.

---

## 1. Estándar Técnico y Seguridad Legal (Sin Copyright / DMCA-Free)

Para que YouTubers y streamers puedan subir gameplays y directos sin reclamos automáticos (*Content ID* / *DMCA*), **el $100\%$ del audio del proyecto debe provenir de grabaciones propias procesadas o de librerías con licencia CC0 / dominio público**. Nunca utilices grabaciones comerciales ni pistas de agrupaciones folklóricas con derechos fonográficos vigentes.

### Especificaciones de exportación e importación en Godot 4

* **Formateo por tipo de sonido:** Utiliza `.wav` ($16\text{-bit}$, $44.1\text{ kHz}$) para efectos cortos y repetitivos (disparos, clics, pasos, golpes en reja) y **Ogg Vorbis (`.ogg`)** para música, voces y ambientes largos en bucle.
* **Canales (Mono vs. Estéreo):** Todo sonido que deba posicionarse en el espacio 3D mediante `AudioStreamPlayer3D` (campanillas, pasos en grava, radio, generador, golpes en ventana) debe exportarse en **Mono** para conservar direccionalidad precisa y reducir peso; la lluvia envolvente, el viento y los acentos musicales van en **Estéreo**.
* **Compresión y recorte en el panel de importación:** En archivos `.wav`, activa la opción *Trim* para eliminar silencios iniciales/finales introducidos por el DAW (bajo $-50\text{ dB}$) y considera compresión ligera **IMA-ADPCM** o **QOA** para mantener baja latencia y peso reducido en el ejecutable final.
* **Efectos en tiempo real mediante buses:** Evita grabar reverberación pesada directamente dentro de los efectos cortos; aplica la reverberación y el filtrado de radio usando el sistema de *Audio Buses* de Godot 4 para mantener los archivos pequeños y limpios.
* **Jerarquía de mezcla para terror:** Mantén la capa de ambiente base entre $-18\text{ dB}$ y $-22\text{ dB}$ para que las señales tácticas (campanillas, pasos, estática) y los disparos del revólver impacten con contraste dinámico real.

---

## 2. Inventario Maestro de Archivos de Audio (Alcance Cerrado del Prólogo)

### Capa 1: Ambiente base continuo (`amb_`)

| Archivo sugerido | Formato y canal | Descripción sonora y emoción | Momento de uso |
| :--- | :--- | :--- | :--- |
| `amb_lluvia_calamina.ogg` | Loop estéreo | Lluvia fría constante golpeando techo metálico de calamina; seco y claustrofóbico. | Activo toda la partida; cae bruscamente al iniciar el clímax del *Anchanchu* en Noche 3. |
| `amb_viento_altura.ogg` | Loop estéreo | Viento grave de altura colándose por las rendijas de la ventana enrejada, con silbidos irregulares. | Fondo permanente de las 3 noches; sube al abrir la compuerta. |
| `amb_fluorescente_interior.ogg` | Loop mono (3D) | Zumbido eléctrico suave de bombilla/tubo viejo con chispazos ocasionales. | Encendido mientras el generador opera; se corta en seco durante apagones. |
| `amb_generador_exterior.ogg` | Loop mono (3D) | Motor diésel cansado vibrando detrás de la pared derecha de la garita. | Indica estabilidad eléctrica; ratea antes de apagarse en Noches 2 y 3. |
| `amb_apagon_silencio.ogg` | Loop estéreo | Presión grave casi subsónica, frío inmóvil y crujido metálico lejano. | Al caer el generador o en la pausa tensa previa a las 03:00 AM. |

### Capa 2: Música y acentos andinos de terror (`mus_`)

| Archivo sugerido | Instrumento base | Descripción y tratamiento sonoro | Momento exacto de entrada |
| :--- | :--- | :--- | :--- |
| `mus_menu_hoyada.ogg` | Tarka + viento | Nota grave sostenida de tarka ralentizada al $50\%$ con reverberación larga y lluvia lejana. | Pantalla de título y menú principal. |
| `mus_presagio_tarka.ogg` | Tarka | Una sola nota ronca y temblorosa (*lloro de tarka*), bajada $3$ a $5$ semitonos con eco húmedo. | $2$ segundos antes de que aparezca un impostor en la niebla (sin pasos previos). |
| `mus_radio_morenada_rota.ogg` | Bronces / Sikuri propio | Breve frase tradicional original pasada por filtro de radio AM vieja, ligeramente desafinada y cortada por estática. | Frecuencia fantasma `AM 1140` al cierre de la Noche 1 y saltos aleatorios de dial. |
| `mus_respiracion_quena.ogg` | Quena / Zampoña | Soplidos puros de aire sobre la embocadura (sin nota limpia), con eco metálico corto. | Cuando el *Lari Lari* acecha fuera del reflector o al observar el monitor CRT. |
| `mus_pulso_wankara.ogg` | Wankara / Bombo andino | Golpes graves, espaciados y secos ($55\text{ BPM}$) simulando un latido pesado bajo presión. | Durante cortes de generador y asedios del *Lari Lari* o el *Anchanchu*. |
| `mus_climax_pututu.ogg` | Pututu | Llamado ancestral grave y resonante a lo lejos entre cerros, seguido de silencio total. | Inicio del asedio final de las 03:00 AM en Noche 3. |
| `mus_final_amanecer.ogg` | Charango solo (lento) | Tres acordes apagados y melancólicos en tonalidad menor, limpios y sin estática. | Final A (*Amanecer en la Cuenca*) al romper la luz sobre La Paz. |
| `mus_final_vacio.ogg` | Tarka + estática | Tarka estirada casi irreconocible fundiéndose en ruido blanco. | Final B (*Silencio Oficial*) y Final C (*Sin Ajayu*). |

### Capa 3: Señales tácticas 3D y entidades (`ent_`)

| Archivo sugerido | Formato y canal | Descripción sonora | Regla jugable que comunica |
| :--- | :--- | :--- | :--- |
| `ent_pasos_grava_humano.wav` | One-shot mono (3 var.) | Botas pesadas pisando grava mojada y charcos. | Pista de humanidad: Ramiro, Doña Marcela y Valdivia siempre suenan al aproximarse. |
| `ent_golpe_vidrio_panico.wav` | One-shot mono (3D) | Golpes rápidos y desordenados con la palma sobre vidrio empañado. | Llegada desesperada de Ramiro Condori en Noche 1. |
| `ent_kharisiri_campanilla.wav` | One-shot mono (3D) | Un único *clin* metálico pequeño y seco, semioculto bajo ropa gruesa. | Delata al *Kharisiri* al mover su abrigo durante el interrogatorio. |
| `ent_kharisiri_sopor.ogg` | Loop estéreo | Zumbido cálido y envolvente que ahoga el exterior como sumergirse bajo el agua. | Avisa del sopor hipnótico; exige beber mate de coca de inmediato. |
| `ent_larilari_mirada.ogg` | Loop estéreo | Estática aguda mezclada con silbido roto de quena que sube de volumen cada segundo. | Penalización por sostener la mirada directa al *Lari Lari* a través del vidrio. |
| `ent_larilari_arano_techo.wav` | One-shot mono (3D) | Extremidades raspando fuerte sobre la calamina exterior al huir o cambiar de posición. | Advierte desplazamiento del *Lari Lari* hacia la ventana lateral. |
| `ent_anchanchu_campanillas.ogg` | Loop mono (3D móvil) | Tintineo rítmico y frío de varias campanillas de plata rodeando la garita. | Brújula acústica del jefe final: indica por qué ventana o puerta atacará. |
| `ent_anchanchu_golpe_reja.wav` | One-shot mono (3D) | Estruendo metálico violento sacudiendo los barrotes o la compuerta blindada. | Aviso inmediato de embate directo que exige disparo bajo luz. |
| `ent_impacto_retroceso.wav` | One-shot mono (3D) | Chillido rasgado (mezcla de tela desgarrándose y metal frío) al recibir impacto. | Confirma al jugador que acertó el disparo contra una entidad. |

### Capa 4: Props interactivos, radio y combate (`sfx_`)

| Archivo sugerido | Formato y canal | Descripción sonora |
| :--- | :--- | :--- |
| `sfx_revolver_disparo.wav` | One-shot estéreo | Detonación seca, pesada y metálica con cola corta de eco entre cerros. |
| `sfx_revolver_vacio.wav` | One-shot mono | Clic seco del martillo sin bala (máxima tensión durante un asedio). |
| `sfx_revolver_recarga_bala.wav` | One-shot mono | Inserción metálica de un cartucho en el tambor. |
| `sfx_revolver_tambor.wav` | One-shot mono | Giro y cierre metálico del tambor del revólver .38. |
| `sfx_linterna_uv_clic.wav` | One-shot mono | Clic plástico duro al encender/apagar + zumbido eléctrico mínimo opcional. |
| `sfx_panel_palanca.wav` | One-shot mono (3D) | Golpe mecánico pesado de interruptor industrial metálico. |
| `sfx_compuerta_abrir.wav` | One-shot mono (3D) | Desbloqueo de cerrojo eléctrico y chirrido pesado de puerta metálica. |
| `sfx_reflector_encender.wav` | One-shot mono (3D) | Golpe eléctrico seco (`clack`) seguido de zumbido de reflector exterior. |
| `sfx_generador_caida.wav` | One-shot mono (3D) | Descenso de revoluciones del motor diésel hasta detenerse con golpe seco. |
| `sfx_radio_estatica_dial.ogg` | Loop mono (3D) | Ruido blanco sucio de onda media AM y barrido de frecuencias al girar perilla. |
| `sfx_radio_salto_1140.wav` | One-shot mono (3D) | Chasquido eléctrico abrupto cuando la aguja salta sola a la frecuencia prohibida. |
| `sfx_mate_coca_sorbo.wav` | One-shot estéreo | Sorbo breve caliente y exhalación de alivio (corta instantáneamente `ent_kharisiri_sopor`). |
| `sfx_papel_cuaderno.wav` | One-shot mono | Paso de hoja húmeda del cuaderno de Don Efraín o deslizamiento de boleto por ranura. |
| `sfx_crt_encender.wav` | One-shot mono (3D) | Estática breve y pitido agudo característico de televisor de tubo antiguo. |

### Capa 5: Tratamiento de voces (`vox_`)

Si incorporas actuación de voz (o clips cortos acompañando subtítulos), aplica procesado coherente por personaje:

* **Sonia (`AM 820`):** Aplica un filtro pasa-banda agresivo ($300\text{ Hz}$ a $3,000\text{ Hz}$), distorsión suave y una capa baja de estática AM constante.
* **Falsa "Sonia" (*Lari Lari*):** Reutiliza fragmentos exactos de las grabaciones reales de Sonia, córtalos fuera de ritmo y duplica la pista con un retardo de $40\text{ ms}$ bajado $2$ semitonos por debajo.
* **Tentación del *Anchanchu* (`AM 1140`):** Susurro calmado precedido por reverberación invertida (*reverse reverb*) muy sutil en cada frase.

---

## 3. Guía Práctica de Producción Casera (Costo $0)

1. **Instrumentos andinos en casa:** Graba notas largas sueltas de **tarka**, **quena** o **zampoña** con un micrófono básico o teléfono en un cuarto silencioso. En **Audacity** o **Reaper** (gratuitos), reduce la velocidad un $35\%$ a $50\%$ (el efecto *Paulstretch* de Audacity genera atmósferas inmediatas) y añade reverberación de espacio abierto.
2. **Campanillas y metales:** Un cascabel metálico pequeño o el roce suave de dos cubiertos finos grabados de cerca y realzados en frecuencias agudas replican las campanillas de plata del *Kharisiri* y el *Anchanchu*.
3. **Efectos base CC0:** Obtén lluvia, disparos y motor diésel únicamente bajo licencia **CC0 (Dominio Público)** (por ejemplo en Freesound o paquetes anuales gratuitos de Sonniss GDC) y recorta levemente las frecuencias por encima de $11\text{ kHz}$ para darles textura retro de consola de fines de los 90.

---

## 4. Estructura de Carpetas y Buses Sugeridos en Godot 4

### Buses de audio (`default_bus_layout.tres`)

* `Master`
  * `Ambient` (lluvia, viento, apagón)
  * `Music` (tarka, wankara, pututu, charango)
  * `SFX_3D` (pasos, golpes, campanillas, generador, revólver)
  * `Radio_AM` (con filtro `AudioEffectBandPassFilter` y ligera distorsión para unificar toda señal de radio)

### Carpetas de archivos

```text
res://assets/audio/
├── ambient/      # amb_*.ogg
├── music/        # mus_*.ogg
├── entities/     # ent_*.wav / ent_*.ogg
├── sfx/          # sfx_*.wav / sfx_*.ogg
└── voice/        # vox_*.ogg (opcional)
```