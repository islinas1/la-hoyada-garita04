# 02. GUÍA VISUAL DE PERSONAJES Y ENTIDADES (PS1 / *LOW-POLY*)

> **Parte 2 de 3 — *LA HOYADA: Garita 04***
> Referencia artística y técnica para modelar, texturizar e iluminar a los 6 visitantes y las 3 entidades del prólogo en Blender y Godot 4.

---

## 1. Estándar Visual PS1 / *Low-Poly* para Modelado

Para mantener coherencia estética y evitar bloqueos de producción en solitario, todos los personajes deben seguir una simplificación deliberada enfocada en la **claridad de silueta** y el **contraste bajo lluvia y niebla**, resolviendo el detalle mediante texturas pixeladas en lugar de alta geometría.

| Parámetro artístico | Especificación recomendada | Objetivo visual |
| :--- | :--- | :--- |
| **Presupuesto por personaje** | **700 a 1,100 triángulos** (humanos ~800 tris; *Anchanchu* hasta ~1,100 tris por brazos y campanillas) | Estética fiel a PlayStation 1 con *rigging* rápido y animaciones limpias. |
| **Resolución de texturas** | **$128 \times 128\text{ px}$** para ropa y accesorios; **$256 \times 256\text{ px}$** para rostro y torso | Aspecto retro nítido y sucio donde cada píxel aporta carácter sin verse borroso. |
| **Filtrado en Godot 4** | **`Nearest`** (o **`Nearest Mipmap`** en materiales 3D) sin suavizado lineal | Conserva los píxeles definidos tanto de cerca en la ventana como en el monitor CRT. |
| **Sombreado** | *Flat shading* o aristas marcadas en ropa y objetos; suavizado selectivo solo en rostros si hace falta | Acentúa los planos geométricos bajo la luz dura del reflector exterior. |
| **Contraste en la ventana** | Fondo azul petróleo / gris pizarra con niebla densa; recorte por luz fría superior + foco cálido o UV desde la garita | Lectura inmediata de gestos, papeles y anomalías sin caer en oscuridad ilegible. |

### Roles de color para personajes (regla de lectura rápida)

* **Paleta base exterior (Entorno):** Azul petróleo, gris pizarra y concreto húmedo (baja saturación para no competir con los personajes).
* **Colores ancla humanos:** Tonos cálidos y terrosos apagados (cuero marrón, boleto rosado barato, ocre/rojo vino del aguayo, piel bronceada paceña).
* **Colores de amenaza y anomalía:** Desaturación cadavérica (*Kharisiri*), amarillo sucio de advertencia (*Lari Lari*) y negro harapo con focos emisivos (**morado/verde UV**, **blanco CRT**, **ámbar incandescente**).

---

## 2. Fichas Visuales Detalladas (Visitantes y Entidades)

### Visitante 1 (Noche 1) — **Ramiro Condori** *(Humano Real)*

* **Silueta y postura:** Hombros tensos, cuerpo inclinado hacia adelante contra los barrotes, una palma abierta apoyada en el vidrio mojado y el rostro crispado. Su lenguaje corporal comunica urgencia física real.
* **Rostro, vestuario y paleta:** Hombre boliviano de 42 años con barba de varios días, corte pequeño con sangre seca oscura sobre la ceja derecha, gorra de visera empapada (gris carbón) y chamarra de cuero marrón gastado sobre camisa oscura.
* **Prop en mano:** Boleto de tranca arrugado de **papel rosado barato** (contraste instantáneo contra la paleta fría del exterior para lectura inmediata).
* **Lectura de paranoia (Normal vs. UV / CRT):** Reacciona cubriéndose los ojos y parpadeando ante la linterna UV; la sangre de su ceja permanece oscura y opaca sin ningún brillo fluorescente. Al llegar, su silueta se aproxima caminando desde el camión varado al fondo.
* **Nota de producción *low-poly*:** Modela la gorra integrada a la geometría superior de la cabeza para ahorrar polígonos y pinta el corte de la ceja, la barba y el desgaste del cuero directamente en la textura de $256 \times 256\text{ px}$.

---

### Visitante 2 (Noche 1) / Entidad 1 — **"Padre" Anselmo · El Kharisiri** *(Impostor)*

* **Silueta y postura:** Recta, rígida y antinaturalmente quieta. A diferencia de Ramiro, no se apoya ni se encoge por el frío: permanece erguido frente a los barrotes con la cabeza ligeramente inclinada y una sonrisa calma e inexpresiva.
* **Rostro, vestuario y paleta:** Piel pálida grisácea con pómulos hundidos y cuencas oscuras sin parpadeo. Abrigo largo de lana gris oscuro con cuello alto sobre jersey negro; paleta completamente desaturada que lo funde con la neblina.
* **Prop oculto:** Una **pequeña campanilla metálica** asomando apenas por la abertura inferior del abrigo (solo visible si el jugador baja la vista o apunta la linterna hacia abajo).
* **Lectura de paranoia (Revelación UV):** Bajo luz normal parece un señor educado y limpio; al recibir el haz morado de la **linterna UV**, sus palmas, dedos y bordes de las mangas revelan **manchas oleosas fluorescentes verde-violáceas** que brillan con intensidad y no reaccionan al agua de lluvia. En su fase de ataque, el rostro se descompone en sombras más profundas y sus brazos se extienden de golpe hacia la rendija.
* **Nota de producción *low-poly*:** El abrigo largo funciona como un solo bloque cónico de muy pocos polígonos. Para la pista UV, prepara una segunda textura emisiva (*mask*) pintada únicamente sobre palmas y puños que solo se vuelve visible al activarse la luz morada.

---

### Visitante 3 (Noche 2) — **Doña Marcela Quispe** *(Humana Real)*

* **Silueta y postura:** Silueta icónica e inconfundible a través de la lluvia: sombrero bombín oscuro, hombros cubiertos por manta gruesa y el volumen redondeado del aguayo cargado a la espalda. Postura cansada pero digna y firme.
* **Rostro, vestuario y paleta:** Mujer paceña de 58 años, expresión preocupada y curtida por el frío, cabello negro en dos trenzas gruesas cayendo sobre el pecho. Manta de lana tejida en tonos carbón y marrón oscuro, pollera oscura y aguayo con franjas geométricas andinas apagadas por la humedad (ocres, rojo vino oscuro y crema sucio).
* **Props visibles:** Sostiene su **cédula de identidad antigua** abierta frente a la ranura; de la parte superior de su aguayo asoman **ramas secas de ruda y hierbas** (pista visual de protección tradicional boliviana).
* **Lectura de paranoia (Normal vs. UV / CRT):** Se cubre el rostro con naturalidad al recibir la luz UV; en el monitor CRT su postura y proporciones coinciden exactamente con lo que se ve por la ventana.
* **Nota de producción *low-poly*:** Evita modelar flecos individuales de la manta o ramas sueltas en 3D: usa planos simples con transparencia (*alpha cutout* pixelado) para las hierbas del aguayo y el borde de la manta, manteniendo el modelo ligero y respetuoso.

---

### Visitante 4 (Noche 2) / Entidad 2 — **Falsa "Sonia" · El Lari Lari** *(Impostor)*

* **Silueta y postura:** Extremadamente delgada y asimétrica. Se detiene justo al borde del cono de luz del reflector, con las rodillas semiflexionadas, los brazos demasiado largos colgando hacia adelante y el **cuello torcido en un ángulo antinatural**.
* **Rostro, vestuario y paleta:** Impermeable amarillo sucio y raído con capucha (el amarillo manchado de barro y humedad resalta de inmediato entre el verde-gris del monitor CRT y la lluvia). Bajo la capucha, rostro demacrado y oscuro donde solo resaltan **dos ojos blancos encendidos** sin pupilas.
* **Prop / Encuadre clave:** No entrega documentos ni se acerca a la ranura. Su presencia está diseñada para leerse en contraste entre la ventana y el **monitor CRT de vigilancia**, donde las líneas de escaneo y el grano exponen su postura casi cuadrúpeda cuando cree que no la miras.
* **Lectura de paranoia (Ventana vs. CRT):** A simple vista en la ventana su rostro queda semioculto por la capucha; en el monitor CRT sus ojos reflejan blanco puro y su cuerpo se agacha como un felino. Al mantenerle la mirada directa, la boca permanece casi inmóvil aunque la voz de Sonia salga con total claridad.
* **Nota de producción *low-poly*:** Construye el modelo con proporciones levemente estiradas (antebrazos y cuello un 15% más largos que un humano estándar) y asigna un material emisivo blanco puro únicamente a los dos polígonos de los ojos para que brillen incluso al apagar el reflector.

---

### Visitante 5 (Noche 3) — **Inspector Raúl Valdivia** *(Humano Ambiguo — DCC)*

* **Silueta y postura:** Erguida, autoritaria y fría; ocupa el centro exacto de la ventana sin encorvarse por la lluvia, proyectando una sombra dura y angular que recuerda más a una figura burocrática hostil que a un rescatista.
* **Rostro, vestuario y paleta:** Hombre de 45 años con mandíbula marcada, cabello corto peinado hacia atrás y mirada severa. Gabardina impermeable negra limpia sobre camisa clara y corbata oscura (contraste total con el barro y desgaste de Ramiro y Doña Marcela).
* **Props en mano y cintura:** Con la mano derecha levanta simultáneamente una **placa metálica oficial** y una **carpeta húmeda con sello oficial**; en la mano izquierda lleva un **maletín de cuero negro** cerrado y en la cadera derecha se alcanza a ver una **pistola enfundada**.
* **Lectura de paranoia (El giro visual):** Pasa absolutamente todas las pruebas biológicas (parpadea con fastidio ante la luz UV, sin brillo aceitoso, silueta correcta en el CRT). La única señal de peligro es **documental y conductual**: la fecha y sello de la carpeta que muestra y el gesto sutil de acercar la mano a su funda cuando lo cuestionas.
* **Nota de producción *low-poly*:** Sus líneas rectas (gabardina, maletín, carpeta) lo convierten en el modelo humano más rápido de construir; concéntrate en que el sello de la hoja y la placa sean legibles en primer plano cuando los acerque al vidrio.

---

### Visitante 6 / Clímax Final (Noche 3) — **El Anchanchu** *(Señor del Barranco)*

* **Silueta y postura:** Monumental y opresiva; llena casi todo el marco de la ventana enrejada. Extremidades huesudas y desproporcionadamente largas que se aferran a los barrotes de hierro desde ambos lados mientras su torso inclinado presiona hacia adentro.
* **Rostro, vestuario y paleta:** Cráneo alargado y cavidad bucal abierta envueltos en sombra profunda bajo una capucha/poncho ancestral hecho jirones (negro carbón, marrón putrefacto y restos de tejido andino desgarrado). El único foco cálido y aterrador son **dos ojos ámbar-naranja incandescentes** que rompen el azul frío de la noche.
* **Prop icónico y pista táctica:** **Campanillas de plata desgastadas** colgando alrededor de la cintura y el borde del poncho; captan destellos breves del reflector cada vez que se mueve fuera de la garita, conectando visualmente lo que el jugador escucha en el audio 3D.
* **Lectura en combate (Asedio de las 03:00 AM):** Cuando cae el generador, sus ojos ámbar y el brillo tenue de las campanillas siguen siendo tus referencias visuales mínimas en la oscuridad para saber en qué ventana está antes de encender el foco y disparar.
* **Nota de producción *low-poly*:** Usa planos rotos con bordes dentados (*alpha cutout*) para los harapos del poncho y modela las campanillas como pequeños conos simples de 6 lados con textura metálica clara. No sobrecargues el rostro de geometría: la sombra profunda más los dos ojos emisivos funcionan mucho mejor en estética PS1 que una cara hiperdetallada.

---

## 3. Matriz Rápida de Contraste Visual (Checklist de Diseño)

Antes de aprobar un modelo en Blender, verifica que el jugador pueda diferenciar a los personajes en menos de 2 segundos usando estas reglas de lectura:

| Personaje | Tipo | Color ancla (lectura rápida) | Pista visual principal | Reacción ante UV / CRT |
| :--- | :--- | :--- | :--- | :--- |
| **Ramiro Condori** | Humano | Marrón cuero + boleto **rosado** | Golpea el vidrio, sangre seca en ceja | Parpadea y se cubre; sangre sin brillo UV |
| **"Padre" Anselmo (*Kharisiri*)** | Entidad 1 | Gris ceniza desaturado | Quieto, sonrisa fija, campanilla oculta | **Brillo oleoso verde-violeta UV** en palmas/puños; sin parpadeo |
| **Doña Marcela Quispe** | Humana | Bombín negro + aguayo + ruda **verde** | Trenzas, cédula vieja, hierbas en el aguayo | Se cubre de la UV; silueta normal en CRT |
| **Falsa "Sonia" (*Lari Lari*)** | Entidad 2 | Impermeable **amarillo sucio** | Cuello torcido, boca casi inmóvil | **Ojos blancos brillantes** y postura encorvada en CRT |
| **Inspector Raúl Valdivia** | Humano (ambiguo) | Gabardina **negra** impecable | Placa, carpeta sellada, maletín, funda de arma | 100% humano en UV y CRT; la trampa está en el papel |
| **El Anchanchu** | Entidad 3 (Jefe) | Harapos oscuros + ojos **ámbar** + plata | Brazos largos agarrando barrotes, campanillas | Ojos emisivos y destellos metálicos visibles incluso en apagón |

---

## 4. Convenciones de Nombres y Carpetas de Arte (Personajes)

Para mantener el repositorio limpio al importar desde Blender (`.glb`) hacia Godot 4:

```text
res://assets/characters/
├── chr_ramiro_condori/
│   ├── chr_ramiro_condori.glb
│   └── tex_ramiro_albedo_256.png
├── chr_kharisiri_anselmo/
│   ├── chr_kharisiri_anselmo.glb
│   ├── tex_kharisiri_albedo_256.png
│   └── tex_kharisiri_uv_mask_256.png
├── chr_marcela_quispe/
│   ├── chr_marcela_quispe.glb
│   └── tex_marcela_albedo_256.png
├── chr_larilari_sonia/
│   ├── chr_larilari_sonia.glb
│   ├── tex_larilari_albedo_256.png
│   └── tex_larilari_eyes_emis_64.png
├── chr_raul_valdivia/
│   ├── chr_raul_valdivia.glb
│   └── tex_valdivia_albedo_256.png
└── chr_anchanchu_boss/
    ├── chr_anchanchu_boss.glb
    ├── tex_anchanchu_albedo_256.png
    └── tex_anchanchu_eyes_emis_64.png
```