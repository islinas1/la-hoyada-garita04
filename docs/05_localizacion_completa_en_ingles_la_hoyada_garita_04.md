# 05. LOCALIZACIÓN COMPLETA AL INGLÉS: *LA HOYADA: Garita 04*

> **Parte 5 de 5 — Suite de Documentación del Proyecto**
> Textos completos en inglés adaptados para jugadores y streamers internacionales en itch.io y Steam, con guía de integración mediante CSV en Godot 4.

---

## 1. Dirección Lingüística y Reglas de Marca

* **Mantén el título original:** ***LA HOYADA: Garita 04*** (acompañado en páginas de tienda por un subtítulo descriptivo como *An Andean Folk Horror Checkpoint*). No traduzcas *La Hoyada* ni *Garita* en el logotipo: la sonoridad original diferencia inmediatamente el juego en Steam e itch.io.
* **Conserva el vocabulario cultural boliviano:** Términos como *Kharisiri*, *Lari Lari*, *Anchanchu*, *ajayu*, *mate de coca*, *aguayo* y *Garita de Lima* deben permanecer intactos en inglés; su significado se comprende por contexto y despierta curiosidad orgánica en chats de Twitch y YouTube.
* **Tono del inglés:** Seco, tenso y conversacional (estilo *survival horror* retro de finales de los 90), evitando traducciones literales acartonadas.

---

## 2. Interfaz, Prompts y Props Diegéticos

| Clave sugerida | Español (`es`) | English (`en`) |
| :--- | :--- | :--- |
| `UI_INTERACT` | `[E] Interactuar` | `[E] Interact` |
| `UI_TALK` | `[E] Hablar` | `[E] Talk` |
| `UI_READ_NOTES` | `[E] Leer notas` | `[E] Read Notes` |
| `UI_TUNE_RADIO` | `[E] Sintonizar radio` | `[E] Tune Radio` |
| `UI_DRINK_COCA` | `[E] Beber mate de coca` | `[E] Drink Coca Tea` |
| `UI_PICKUP` | `[E] Recoger` | `[E] Pick Up` |
| `UI_INSPECT` | `[E] Examinar` | `[E] Inspect` |
| `PANEL_GATE` | `COMPUERTA` | `GATE` *(en el modelo 3D puede mantenerse en español y traducirse en el HUD)* |
| `PANEL_FLOODLIGHT` | `REFLECTOR` | `FLOODLIGHT` |
| `PANEL_GENERATOR` | `GENERADOR` | `GENERATOR` |
| `RADIO_820` | `AM 820 — CENTRAL` | `AM 820 — DISPATCH` |
| `RADIO_1140` | `AM 1140 — NO SINTONIZAR` | `AM 1140 — DO NOT TUNE` |
| `DECISION_OPEN` | `Abrir compuerta` | `Open Gate` |
| `DECISION_TURN_AWAY` | `Rechazar` | `Turn Away` |
| `DECISION_SHOOT` | `Disparar` | `Shoot` |
| `PROP_MAP_INSPECT` | `DCC - Control de Cuenca. Las garitas 01, 02 y 03 están tachadas.` | `BCD — Basin Control Directorate. Checkpoints 01, 02, and 03 are crossed out.` |
| `PROP_CLIPPING_1978` | `1978 - Hallazgos subterráneos y osamentas en la Garita de Lima durante la canalización del río Choqueyapu.` | `1978 — Sealed Tunnels and Remains Uncovered Near Garita de Lima During Choqueyapu River Canalization.` |
| `PROP_PHOTO_LUCIA` | `Lucía frente al Hospital de Clínicas. Aguanta un poco más.` | `Lucía outside the Hospital de Clínicas. Just hold on a little longer.` |

---

## 3. Cuaderno de Supervivencia de Don Efraín (`NOTEBOOK_*`)

### `NOTEBOOK_N1` — Page 1 (`Oct 24` — The Kharisiri)
> *Oct 24 — It doesn't always wear a monk's robe anymore. Tonight it might show up in a driver's jacket or a clean coat. If you feel drowsy the moment it starts talking, spit out the fear and take your coca. Shine the purple lamp on its fingers: stolen fat glows where rain won't wash.*

### `NOTEBOOK_N2` — Page 2 (`Oct 26` — The Lari Lari)
> *Oct 26 — It knows your people's voices better than you do. If it repeats words you already heard on the radio, don't believe it—even if it cries your name. Never hold its gaze through the glass. Watch its hands or the small CRT screen. The reflection always gives it away.*

### `NOTEBOOK_N3` — Page 3 (`Oct 28` — The Anchanchu, unfinished)
> *Oct 28 — When silver bells circle the roof, do not open the gate for anything—even if it promises to pull your family out of the hospital. It knows what you want most. Keep the generator alive and shoot where the rain goes silent. If the floodlight dies three times... [water stain]*

---

## 4. Transmisiones de Radio AM (`RADIO_*`)

* **`RADIO_N1_INTRO` (AM 820 — Sonia):**
  > *"Garita 04, do you copy, Mateo? This is Sonia at Dispatch. I know it's your first shift and Efraín left the place a wreck, just hold out until five. The road is still cut off past kilometer 18—**no buses left the terminal after 20:00**. If anyone walks up claiming they got off a late bus, check them closely. We've had three strange cases on the old road: travelers found collapsed with no wounds, ice-cold and pale as wax. Don't open that gate without checking hands and papers. Over."*

* **`RADIO_N2_INTRO` (AM 820 — Sonia):**
  > *"Mateo, listen closely, signal's breaking up. We lost all contact with Garita 03 two hours ago. We picked up a distress call on their channel, but it was a looped recording of a technician who died in the Yungas three years ago. **If anyone speaks to you from the fog using a familiar voice—even mine—check the CRT monitor before looking them in the face.** And whatever you do, don't let the generator die."*

* **`RADIO_N2_CHECK_LIVE` (AM 820 — Sonia during Fake "Sonia" encounter):**
  > *"Mateo?! I'm still down in the basement at Dispatch! That is NOT me—do NOT open that gate!"*

* **`RADIO_N3_INTRO` (AM 820 — Sonia):**
  > *"Mateo... every line on the north side is dead. The Director ordered **Garita 04 sealed from the inside—nobody gets through toward the city**, not even authorized personnel. Listen to me... if a man shows up with a Basin Control badge asking for Efraín's notebook, I don't know if he's there to pull you out or bury the post. Hold until first light. If you make it past three in the morning... [static — distant pututu horn]."*

* **`RADIO_1140_GHOST` (AM 1140 — Ambient / Night transition):**
  > *"[Distorted Andean brass fading into static]... Plate 408-LPA, Yungas line... missing... Plate 912-BZA... passengers accounted: zero... [slow tarka note]."*

---

## 5. Guion Completo de Visitantes y Clímax (`DLG_*`)

### Night 1 — Visitor 1: **Ramiro Condori** *(Real Human)*

* **`DLG_V1_OPEN`:** *"Chief, please! Open the damn door! My truck died on the cliff bend—there's something walking back there with no flashlight!"*
* **`DLG_V1_OPT1` (`[Ask origin & time]`):** *"I'm hauling tangerines up from Yolosa. I cleared the lower checkpoint at 7:15—look at the ticket if you don't believe me, it's soaked right here."*
* **`DLG_V1_OPT2` (`[Question the blood on his face]`):** *"Hit my head on the windshield when I slammed the brakes. Someone was standing dead center in the road, completely still in the fog. Didn't even flinch at the horn."*
* **`DLG_V1_OPT3` (`[Shine UV Flashlight]`):** *"Hey! Get that light out of my face, man, it burns my eyes! What is this, a police sweep?"*
* **`DLG_V1_RES_OPEN`:** *"Thank God... here, take these three .38 rounds from my glovebox and a spare battery. Watch out for the man in the grey coat."*
* **`DLG_V1_RES_REJECT`:** *"You're leaving me out here?! I hope to God you never get locked out in the dark with that thing..."*
* **`DLG_V1_RES_SHOOT` (Radio follow-up — Sonia):** *"Mateo, was that a gunshot?! Who did you just shoot?!"*

---

### Night 1 — Visitor 2: **"Father" Anselmo** *(Impostor — Kharisiri)*

* **`DLG_V2_OPEN`:** *"Good evening, young man. Bitter cold tonight, isn't it? I don't mean to intrude—I just need a moment to dry off... you look like you haven't slept in hours."*
* **`DLG_V2_OPT1` (`[Ask how he got here]`):** *"The 9:30 bus got stuck in the mud up the road. A few of us walked down, though the others stayed behind to rest."*
* **`DLG_V2_OPT2` (`[Ask what he's hiding under his coat]`):** *"Nothing of value, son. Some fresh batteries for your radio, and something for that fatigue. Open up for just a second... your eyes look so heavy."*
* **`DLG_V2_OPT3` (`[Demand to see hands & use UV]`):** *"What a curious light. Don Efraín used the very same one... right before he fell asleep."*
* **`DLG_V2_RES_REJECT`:** *"Tomorrow's cold will cut deeper."*

---

### Night 2 — Visitor 3: **Doña Marcela Quispe** *(Real Human)*

* **`DLG_V3_OPEN`:** *"Young man, is my brother Efraín in there? I walked all the way from the broken tollgate—my knees can't take it anymore. His radio hasn't answered since Monday."*
* **`DLG_V3_OPT1` (`[Ask what's inside her aguayo]`):** *"Rue, garlic, and his thick coat, son. My brother always said you never climb this road in October without protection."*
* **`DLG_V3_OPT2` (`[Ask for proof she knows Efraín]`):** *"Look at the wall behind you—Don Tito's mechanic shop calendar from Garita de Lima is still hanging there, isn't it? He never threw it away because he marked the bad dates on it."*
* **`DLG_V3_OPT3` (`[Shine UV & check CRT]`):** *"Lord, what a cold light! Come on, son, let me in for just a minute—I only want to see if he left his notebook."*
* **`DLG_V3_RES_OPEN`:** *"He didn't run away... they hid him in this place. Take these fresh coca leaves and the two bullets he kept at home. I'll bring help up the back road at dawn."*
* **`DLG_V3_RES_REJECT`:** *"Take care of yourself then, son. The mountain is calling tonight."*
* **`DLG_V3_RES_SHOOT` (Radio follow-up — Sonia):** *"What have you done, Mateo?..."*

---

### Night 2 — Visitor 4: **Fake "Sonia"** *(Impostor — Lari Lari)*

* **`DLG_V4_OPEN`:** *"Mateo, do you copy... it's Sonia. We drove up in the rescue truck, but it broke down below. Open the gate quick—don't make me lose my temper."*
* **`DLG_V4_OPT1` (`[Test Radio AM 820]`):** *(Triggers `RADIO_N2_CHECK_LIVE` from real Sonia while the figure outside tilts its head silently.)*
* **`DLG_V4_OPT2` (`[Ask what happened at Garita 03]`):** *"Garita 04, do you copy, Mateo? No buses left after eight. Open the door."*
* **`DLG_V4_OPT3` (`[Cut Floodlight / Inspect on CRT]`):** *(Visual cue only: drops into a feral crouch on the CRT with piercing white eyes.)*

---

### Night 3 — Visitor 5: **Inspector Raúl Valdivia** *(Ambiguous Human — BCD)*

* **`DLG_V5_OPEN`:** *"Choque. Inspector Valdivia, Basin Control Directorate. Checkpoints 01 through 03 have fallen. Hand over Quispe's notebook and open the gate—we're leaving before whatever is in that ravine climbs up."*
* **`DLG_V5_OPT1` (`[Demand written orders]`):** *"There's your authorization. I don't have all night, boy."*
* **`DOC_V5_ORDER` (Inspectable document text):** `DATED OCT 28 — DIRECTIVE: CONTAINMENT & PERMANENT SILENCING OF GARITA 04`
* **`DLG_V5_OPT2` (`[Ask what happened to Don Efraín]`):** *"Quispe abandoned his post out of cowardice. An old fool scribbling superstitions instead of following protocol."*
* **`DLG_V5_OPT3` (`[Shine UV Flashlight]`):** *"Drop that garbage, Choque. I'm as human as you are. Give me that notebook, or rot in here while your sister waits at the hospital."*
* **`DLG_V5_RES_OPEN`:** *"Keep it busy until I clear the bend. You're doing the city a favor."*
* **`DLG_V5_RES_REJECT`:** *"Then die with his fairy tales."*

---

### Night 3 — Climax (`03:00 AM`): **The Anchanchu** *(AM 1140 Whisper)*

* **`DLG_BOSS_P1` (Temptation):** *"Why freeze in a concrete box for a salary that won't save her, Mateo? Open the iron door... Lucía can walk out of that hospital tomorrow."*
* **`DLG_BOSS_P2` (Blackout):** *"The lamp dies. The mountain collects its toll."*

---

## 6. Los 3 Finales y Textos de Cierre (`END_*`)

### `END_A` — **DAWN OVER THE BASIN** *(True / Canon Ending)*
* **Narration:** *At 5:30 AM, the rain finally breaks. Doña Marcela returns along the service trail with a battered rescue truck. Mateo steps out of Garita 04 clutching his revolver and Efraín's notebook. Far below, an unnatural wall of fog blankets downtown La Paz—and across the basin, the lights of the Hospital de Clínicas begin to flicker.*
* **End Card:** *"Checkpoints 01 to 03 fell. Garita 04 held for three nights... but All Saints' Eve has only just begun."*
* **CTA (itch.io $\rightarrow$ Steam):** `LA HOYADA: Garita 04 — Full Version Coming Soon to Steam. Wishlist Now.`

### `END_B` — **OFFICIAL SILENCE** *(Betrayal / Lockdown Ending)*
* **Narration:** *Morning arrives in dead silence. The iron gate is bolted from the outside; the radio dial is cracked. On AM 1140, an automated Directorate broadcast declares Garita 04 "closed due to landslide" and calmly assigns a new overnight substitute for the following shift.*
* **End Card:** *"The Basin does not stay shut on its own. Someone always has to sit behind the glass."*

### `END_C` — **WITHOUT AJAYU** *(Paranoia / Hollowed Ending)*
* **Narration:** *The screen bleaches to a cold, pale white over a single drawn-out tarka note. Dusk falls again. Mateo sits motionless at the desk, pale and unblinking. Frantic knocking rattles the barred glass outside. Mateo leans forward with a calm, gentle smile:*
* **Final Line:** *"Bitter cold tonight, isn't it? Come inside. Don't be afraid."*

---

## 7. Guía Rápida de Integración en Godot 4 (CSV)

Godot 4 procesa hojas de cálculo `.csv` automáticamente como recursos de traducción (`.translation`) ideales para proyectos indies con dos idiomas:

1. Crea un archivo `res://data/localization/garita04_text.csv` usando la primera columna como `keys` y las siguientes como códigos de idioma (`es`, `en`).
2. Registra los archivos `.translation` generados en **Project $\rightarrow$ Project Settings $\rightarrow$ Localization $\rightarrow$ Translations**.
3. En tus nodos de UI (`Label`, `Button`, `RichTextLabel`) coloca directamente las claves (por ejemplo `UI_INTERACT` o `DLG_V1_OPEN`) o tradúcelas desde código con `tr("CLAVE")`, permitiendo cambiar entre español e inglés al vuelo con `TranslationServer.set_locale("es")` o `"en"`.

```csv
keys,es,en
UI_INTERACT,"[E] Interactuar","[E] Interact"
DECISION_OPEN,"Abrir compuerta","Open Gate"
DLG_V1_OPEN,"¡Jefe, por favor! ¡Abran la puerta, carajo! Mi camión se plantó en la curva del barranco, hay algo caminando allá atrás sin farol.","Chief, please! Open the damn door! My truck died on the cliff bend—there's something walking back there with no flashlight!"
```