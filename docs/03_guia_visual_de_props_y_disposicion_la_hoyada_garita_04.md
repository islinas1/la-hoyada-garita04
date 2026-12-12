# 03. GUÍA VISUAL DE PROPS Y DISPOSICIÓN DE LA GARITA (PS1 / *LOW-POLY*)

> **Parte 3 de 3 — *LA HOYADA: Garita 04***
> Especificaciones de modelado, texturizado, retroalimentación diegética y distribución espacial de los objetos dentro de la garita de $4 \times 4\text{ m}$.

---

## 1. Criterios *Low-Poly* para los Props de la Garita

En un escenario cerrado de $4 \times 4\text{ m}$, los objetos del escritorio y la pared ocupan la mayor parte del tiempo de observación del jugador. Cada prop debe priorizar tres reglas de producción: **silueta reconocible antes que detalle fino**, **escala coherente respecto a la mano de Mateo** y **materialidad legible** (diferenciar metal oxidado, madera gastada, papel húmedo y cerámica enlozada bajo luz tenue).

| Tipo de prop | Presupuesto de geometría | Resolución de textura | Regla de lectura |
| :--- | :--- | :--- | :--- |
| **Props heroicos en mano** (Revólver .38, linterna UV) | **250 a 450 triángulos** | **$256 \times 256\text{ px}$** (*Nearest*) | Silueta limpia en primer plano; detalles clave (muesca en madera, lente morado) pintados con alto contraste. |
| **Props de escritorio e interacción** (Cuaderno, radio, panel, taza) | **80 a 220 triángulos** | **$128 \times 128\text{ px}$** (o **$256 \times 256\text{ px}$** si llevan texto legible) | Geometría de cajas o cilindros de 8–10 lados; los textos importantes van pintados en textura o en vista de inspección 2D. |
| **Props de pared y relleno** (Mapa, calendario, recorte, hojas sueltas) | **2 a 16 triángulos** (planos simples) | **$256 \times 256\text{ px}$** para mapa/calendario; **$64 \times 64\text{ px}$** para papeles sueltos | Usa ligeras dobleces en las esquinas de los planos para romper el aspecto rígido sin gastar polígonos. |

---

## 2. Fichas Visuales y de Modelado por Conjunto de Props

### Prop 1 — **Cuaderno de Supervivencia de Don Efraín**

* **Geometría y silueta:** Dos bloques planos ligeramente arqueados en el centro (simulan el lomo abierto) con tapa dura negra y un cilindro hexagonal fino para el bolígrafo azul mordisqueado a un lado.
* **Textura y desgaste:** Hojas cuadriculadas amarillentas por la humedad, aureolas de agua y mate en las esquinas, letra nerviosa en tinta azul, subrayados urgentes en lápiz rojo y un boceto rústico a mano alzada por cada entidad:
  * *Página 1 (Noche 1):* Figura encapuchada con manos brillantes bajo luz morada y campanilla oculta (*Kharisiri*).
  * *Página 2 (Noche 2):* Silueta encorvada frente a un monitor con ojos blancos (*Lari Lari*).
  * *Página 3 (Noche 3 — inconclusa):* Campanillas rodeando la garita y una mancha de agua cortando la última línea (*Anchanchu*).
* **Uso diegético en juego:** Al inspeccionarlo, se reutiliza la textura de cada doble página como vista 2D legible para consultar reglas sin menús modernos.
* **Nota de producción:** Modela un solo cuaderno abierto y cambia únicamente la textura de las hojas según la noche (`tex_cuaderno_noche1.png`, `tex_cuaderno_noche2.png`, `tex_cuaderno_noche3.png`).

---

### Prop 2 — **Muro de Contexto: Mapa de las 6 Garitas, Calendario 1998 y Recorte de 1978**

* **Geometría y silueta:** Tres planos delgados pegados a la pared de concreto verde oliva descascarado, con pequeños conos planos para las chinchetas y una tira semitransparente para la cinta adhesiva reseca del recorte de prensa.
* **Elementos clave en textura:**
  * **Mapa `DCC - CONTROL DE CUENCA`:** Curvas topográficas de la hoyada paceña con los puntos `01`, `02` y `03` tachados con marcador negro grueso, `04` encerrado en círculo rojo (*"GARITA 04 — AQUÍ"*) y `05`/`06` aún activos o marcados con duda.
  * **Calendario de taller mecánico (octubre de 1998):** Ilustración retro de camión/volqueta arriba y el día **28** marcado en círculo rojo (fecha en que desaparece Don Efraín).
  * **Recorte de prensa (1978):** Papel amarillento con titular legible sobre hallazgos subterráneos y osamentas cerca de la antigua Garita de Lima y el río Choqueyapu.
* **Iluminación:** Colócalo bajo una bombilla cálida ámbar que parpadee suavemente para dirigir la vista del jugador apenas gira hacia la pared lateral.

---

### Prop 3 — **Kit de Vigilia: Mate de Coca, Bolsa de Hojas y Talonario de Tranca**

* **Geometría y silueta:**
  * **Taza enlozada:** Cilindro de 10 lados con asa rectangular angular; dos o tres planos simples dentro del líquido verde-ámbar simulan hojas flotando, más un plano suave con humo pixelado ascendente.
  * **Bolsa de coca y *llijta*:** Un prisma aplastado y arrugado con transparencia suave dejando ver las hojas verdes secas, acompañado por un pequeño bloque poligonal oscuro para la *llijta*.
  * **Talonario y sello:** Bloque fino con una esquina levantada para los boletos de papel barato rosado y amarillo, un sello de madera torneada (cilindro + base rectangular) y tampón metálico abierto con la marca `1998`.
* **Función visual en gameplay:** La taza blanca descascarada con borde azul oscuro destaca al instante sobre la madera oscura del escritorio, permitiendo que el jugador la ubique en medio segundo cuando el *Kharisiri* comienza a nublarle la vista con sopor.

---

### Prop 4 — **Radio AM Analógica de Madera**

* **Geometría y silueta:** Caja rectangular clásica con ligero bisel en el frente, tres cilindros cortos de 8 lados para las perillas y una antena telescópica inclinada con un segmento envuelto en cinta aislante negra.
* **Textura y puntos focales:** Madera rayada en los bordes, rejilla de parlante de tela polvorienta y **dial ámbar emisivo** (punto cálido que guía la mirada cuando cae la luz general). Debajo del dial, dos tiras de cinta masking amarillenta con marcador negro grueso: **`AM 820 CENTRAL`** y **`AM 1140 NO SINTONIZAR`**.
* **Nota de producción:** Separa la aguja roja del dial como un plano independiente para poder desplazarla lateralmente cuando la radio salta sola a la frecuencia fantasma `AM 1140`.

---

### Prop 5 — **Equipo Táctico: Revólver .38, Linterna UV y Panel de Control**

* **Geometría y silueta:**
  * **Revólver Taurus .38:** Acero mate desgastado en los filos, tambor de 6 recámaras y empuñadura de madera con una **muesca tallada** visible al inspeccionar o recargar. Los 6 cartuchos de latón usan cilindros simples de 6 lados.
  * **Linterna UV:** Cuerpo metálico negro octogonal con textura rugosa y lente frontal con un **resplandor morado-violeta emisivo** suave que diferencia al instante su haz del foco normal.
  * **Panel de control de la garita:** Caja metálica en cuña atornillada al borde de la consola con tres palancas pesadas y tres pilotos retroiluminados en ámbar y rojo: **`COMPUERTA`**, **`REFLECTOR`** y **`GENERADOR`**.
* **Feedback visual sin HUD recargado:** Cambia el color emisivo del botón `GENERADOR` (ámbar fijo $\rightarrow$ rojo parpadeante) cuando el *Anchanchu* o el *Lari Lari* tumban la energía; el jugador entiende la emergencia mirando el propio panel antes de leer cualquier aviso.

---

## 3. Checklist de Escala y Disposición Espacial en la Garita ($4 \times 4\text{ m}$)

Para que la cámara en primera persona nunca obstruya objetos críticos y todo quede accesible con un giro corto de mouse:

| Zona de la Garita | Objetos asignados | Rol durante la partida |
| :--- | :--- | :--- |
| **Escritorio — Izquierda** | Cuaderno de Don Efraín + Taza de mate de coca + Bolsa de hojas y *llijta* | Zona de consulta de reglas y defensa rápida contra el sopor del *Kharisiri*. |
| **Escritorio — Centro (bajo ventanilla)** | Talonario de boletos + Sello 1998 + Espacio libre junto a la ranura | Zona de recepción e inspección de boletos, cédulas y órdenes de la DCC. |
| **Escritorio — Derecha** | Radio AM + Panel de control (`COMPUERTA`, `REFLECTOR`, `GENERADOR`) + Monitor CRT en la esquina | Zona táctica de control eléctrico, comunicaciones y verificación visual CRT. |
| **Pared lateral izquierda (giro de $90^\circ$)** | Mapa de las 6 Garitas + Calendario de octubre 1998 + Recorte de prensa de 1978 | Narrativa ambiental y verificación de pistas (ej. el calendario mencionado por Doña Marcela). |
| **En mano del jugador** | Revólver Taurus .38 (mano derecha) / Linterna UV (alternable) | Combate puntual de asedio e inspección de anomalías oleosas. |

---

## 4. Matriz de Estados Diegéticos y Convenciones de Archivos (Props)

### Estados visuales que comunican gameplay sin texto

| Prop | Estado normal | Estado de alerta / evento |
| :--- | :--- | :--- |
| **Panel — Piloto `GENERADOR`** | Emisivo ámbar estable | Emisivo rojo parpadeante + zumbido grave al caer energía |
| **Radio AM — Dial y aguja** | Aguja en `AM 820`, luz ámbar suave | Aguja salta a `AM 1140`, luz tiembla con estática y música andina distorsionada |
| **Monitor CRT** | Estática suave / vista limpia del patio | Interferencia horizontal al acercarse el *Lari Lari* o apagón total sin generador |
| **Taza de mate de coca** | Vapor activo (usable) | Sin vapor / vacía tras agotarse hasta recargar con hojas de Doña Marcela |

### Estructura de carpetas recomendada en Godot 4

```text
res://assets/props/
├── hero/
│   ├── prop_revolver_38.glb
│   ├── prop_bullet_38.glb
│   └── prop_linterna_uv.glb
├── desk/
│   ├── prop_cuaderno_efrain.glb
│   ├── prop_taza_mate_coca.glb
│   ├── prop_bolsa_coca_llijta.glb
│   ├── prop_talonario_sello.glb
│   ├── prop_radio_am.glb
│   ├── prop_panel_control.glb
│   └── prop_monitor_crt.glb
└── wall/
    ├── prop_mapa_6_garitas.glb
    ├── prop_calendario_1998.glb
    └── prop_recorte_1978.glb
```