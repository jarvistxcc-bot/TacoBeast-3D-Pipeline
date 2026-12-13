# Casita de hongo — Paso 1 (forma) + Paso 2 (base, honguitos, cajón, encastres, LED y láminas)

Archivo: `hongo.scad` (OpenSCAD 2021.01). Referencias: `shared/design/lightbox/referencia-hongo.png` (forma) y `shared/design/lightbox/ref-ventanas-1.png` (estilo de ventanas).

## Partes (`-D 'parte="..."'`)

| parte | qué es | caja medida (mm) |
|---|---|---|
| `azul` | sombrero con tejas en escamas + chimenea + 4 huecos para los pernos del tallo | 169 x 169 x 83 |
| `azul_base` | base redondeada: ranura del tallo, 6 huecos de pernos, 9 huecos de honguitos, alojamiento del cajón, SIN pasante de cable (el cable sale por la ranura del tallo) | 180 x 180 x 21 |
| `blanco` | tallo hueco: corteza, nudos, puerta, 4 ventanas con cruz y asiento de lámina, ranura del LED, 4 pernos arriba y 6 abajo | 130 x 130 x 122 (110 + 6 + 6 de pernos) |
| `lamina_redonda` | 4 láminas blancas para las ventanas, planas | 146 x 38 x 1,2 |
| `lamina_puerta` | 1 lámina blanca para la ventanita de la hoja, plana | 20 x 24 x 1,2 |
| `naranja` | marco de puerta, hoja de puerta (con asiento de lámina), 4 marcos de ventana, escalón | 147 x 108 x 59 |
| `honguito_g` / `_m` / `_c` | 3 honguitos de cada tamaño (pie + sombrerito) | — |
| `cajon` / `corazon` | cajón secreto y corazón (paso 2A) | cajón 65,1 x 52,7 x 13,7 / corazón 51 x 47 x 10 |
| `pernos` | 6 espigas sueltas Ø3 x 12, **solo** con `pernos_abajo = "sueltos"` | 43 x 3 x 12 |
| `armado` | vista previa con láminas, **no se imprime** | Ø180 x 207,1 |
| `vista_azul` / `vista_blanco` / `vista_naranja` / `vista_honguitos` | conjunto por color para armar un 3MF, **no se imprimen** | — |

El sombrero y la base van en STL separados: juntos no entran en una cama de 256 x 256.

## Medidas

- **Sombrero:** Ø170, domo de 60 de alto, 6 filas de tejas (5 en escamas alternadas y un casquete arriba), teja de 3,5 de espesor.
- **Chimenea:** Ø22, 25 sobre el domo.
- **Tallo:** 110 de alto, Ø118 abajo → Ø102 arriba, pie ensanchado tipo raíz y pared de 4.
- **Corteza del tallo:** vetas finas de 1 de profundidad, más **10 costillas verticales en relieve** de 2,1 a 2,9 de alto y 7 a 9 de ancho. Van en los 4 sectores libres entre puerta y ventanas: **no cruzan ningún hueco**.
- **Nudos:** 3, ovalados, de 2 a 2,5 de relieve con hoyito central.
- **Puerta:** arco de 40 x 55 con marco de 4, resaltado 3. La hoja tiene tablas, ventanita Ø18 pasante y pomo.
- **Ventanas:** 4 redondas de Ø30, pasantes, con cruz de parteluces de 2 y aro resaltado de 4 (sobresale 3).

  | ventana | azimut | centro desde el piso | centro desde el pie del tallo |
  |---|---|---|---|
  | arriba de la puerta | igual que la puerta (-70°) | 101 | 83 |
  | lateral | -70° + 90° = 20° | 81 | 63 |
  | atrás | -70° + 180° = 110° | 81 | 63 |
  | lateral | -70° - 90° = -160° | 81 | 63 |

  Con la base de 21 las ventanas suben 6 desde el piso. En el tallo quedan en el mismo lugar.

- **Base:** Ø180 x 21 (antes 15; se subió para que entre el cajón, que pide 20,1), borde redondeado, ranura de 3 para el tallo.
- **Honguitos:** 45 / 35 / 25 de alto, con pernito de encastre. **Escalón:** dos tablas de 46 x 18 y 38 x 11.
- **Alto total:** 207,1 (medido en `armado`; antes ~201).

## Paso 2 / Parte B — encastres, LED y láminas

### Pernos de encastre (todo por encaje, pegamento mínimo)

| dónde | cantidad | medida | entra en |
|---|---|---|---|
| cara de abajo del tallo | 6 | Ø3 x 6, punta achaflanada 1 mm a 45° | huecos Ø3,4 x 8,5 de la base (ya existían), a r 57,8 |
| cara de arriba del tallo | 4 | Ø3 x 6, punta achaflanada 1 mm a 45° | huecos Ø3,4 x 6,5 del sombrero, a r 49 (centro de la pared de 4) |

Holgura 0,2 por lado (Ø3 en Ø3,4). Los huecos del sombrero tienen techo cónico a 45° para imprimir sin soporte. Los pernos de arriba van a 45°, 135°, 225° y 315° de la puerta; los de abajo saltean la puerta y la parte de atrás.

> ⚠️ **Pernos de abajo e impresión.** Con pernos en las dos caras el tallo no tiene una cara plana para apoyar en la cama: los 6 pernos de abajo quedan colgando y hace falta soporte o balsa. El archivo trae una alternativa lista: `pernos_abajo = "sueltos"`. Con esa opción, el tallo lleva 6 huecos Ø3,4 x 6,5 abajo, se imprime parado sin soporte y aparecen 6 espigas sueltas Ø3 x 12 (parte `pernos`). Por defecto queda `"fijos"`, como se pidió. **Lo decide Ali.**

### LED (sin repisa)

- **No hay repisa ni canaleta.** La tira LED se pega **directo contra la pared interior del tallo**, con su propio adhesivo.
- **Ranura de entrada:** atrás del tallo (debajo de la ventana trasera), en el pie. Mide **13 de ancho x 4 de alto** y está abierta hacia abajo, con las esquinas de arriba en radio 1. Por ahí pasan la tira de 12 doblada y el cable. Arranca en el fondo de la ranura de la base, así que se ven 1 mm sobre la base y 3 quedan dentro del encastre.
- **Pasante de cable en la base:** Ø8, con la entrada redondeada en radio 1, en la pared de atrás de la base. El eje queda a **18 del piso**, alineado con la ranura del tallo, y va del borde hasta 4 mm adentro del tallo.
  - Como la base mide 21 de alto, un Ø8 a 18 del piso **asoma 1 mm por arriba**: queda como un canal en U de ~5,3 de ancho en la cara de arriba de la base, desde el borde hasta el tallo. Por eso imprime sin soporte.
  - ⚠️ **Pendiente:** con `base_h` = 21 el cajón ya se genera, y **el pasante choca con el canal del cajón** (los dos van atrás, azimut 110°). OpenSCAD avisa con `AVISO: el pasante de cable...`. El fondo del pasante queda a 14 y el techo del canal a 15,5: el pasante abre una ranura de 8 hacia el cajón. Hay que elegir otro azimut (`led_az_rel`). **Lo decide Ali.**

### Láminas blancas (efecto vidrio)

- Piezas separadas, **blancas**, impresas **planas**: labio abajo, boca arriba.
- **Ventanas (`lamina_redonda`, 4 unidades):** la boca copia la abertura (gota de Ø30 con la punta a 45°) con 0,2 de holgura por lado. Como la cruz de parteluces atraviesa toda la pared, la boca va **partida en 4 paños** que calzan entre los parteluces. El labio mide Ø32.
- **Ventanita de la hoja (`lamina_puerta`, 1 unidad):** boca de Ø18 (gota) con 0,2 de holgura y labio de Ø20.
- **Espesores:** boca 0,8 y labio 0,4. La placa tiene 1,2 en total, dentro del rango de difusor de 0,8 a 1,2.
- La pared es curva y la lámina es plana. Por eso cada abertura tiene, del lado de adentro, un **rebaje plano** donde asienta el labio. Mide 0,4 arriba y abajo de la abertura y más a los costados, donde la pared se curva. En el borde lateral del rebaje la pared baja a ~1,1–1,2 (calculado, no medido).
- La boca queda metida en la pared (no a ras de afuera): desde afuera se ve la lámina detrás de la cruz.
- Se colocan **desde adentro** del tallo: con el sombrero sacado, se mete la mano por arriba y se presiona cada lámina en su abertura. La de la puerta se pone en la hoja antes de colocar la hoja.

## Orden de armado

1. **Láminas:** presionar las 4 `lamina_redonda` desde adentro del tallo, cada una en su ventana, con el labio contra el rebaje. Presionar la `lamina_puerta` en la ventanita de la hoja, desde el lado de adentro.
2. **Naranja:** marcos de ventana, marco de puerta y hoja (con su lámina) en el tallo. El escalón va en la base, frente a la puerta.
3. **LED:** pegar la tira directo contra la pared interior del tallo, sin repisa. Pasar la punta con el cable por la ranura de 13 x 4 de atrás, en el pie del tallo.
4. **Cable:** acostar el cable en el pasante Ø8 de la base, de adentro hacia afuera.
5. **Tallo → base:** encajar los 6 pernos de abajo en los 6 huecos de la base. Con `"sueltos"`, primero se ponen las 6 espigas en la base. La ranura del LED tiene que quedar sobre el pasante.
6. **Honguitos:** encajar cada pie en su hueco de la base y su sombrerito en el pie.
7. **Sombrero:** encajar los 4 huecos sobre los 4 pernos de arriba del tallo.
8. Pegamento: solo si algún encastre queda flojo, una gota en el perno.

## Impresión

Todo se imprime en la orientación en que se exporta. Los arcos de puerta y ventanas terminan en punta a 45°, al igual que los rebajes de las láminas. Las tejas tienen la cara inferior a 45° y la ranura del sombrero y los huecos de sus pernos tienen techo a 45°. Las costillas y los nudos no tienen caras de más de 45°.

Lo único horizontal son **puentes**, no voladizos:
- el parteluz horizontal de cada ventana: ~14 mm entre el aro y el parteluz vertical;
- el techo de la ranura del LED: 13 mm.

Excepción: el tallo con `pernos_abajo = "fijos"` (ver aviso arriba).

## Verificación (2026-12-10)

Archivos de prueba: `_verif/choques.scad` (pruebas `laminas_tallo`, `lamina_hoja`, `laminas_afuera`, `tallo_base`, `tallo_sombrero`, `tira_ranura`) y `_verif/volumen.py` (volumen del choque: 0 = solo contacto de caras).
