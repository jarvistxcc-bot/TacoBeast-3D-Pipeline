# Soporte para el bolso de las perras

Réplica del prototipo de cartón:
- placa: `shared/design/referencia-carton-bolso-perras.jpg`

Modelo: `shared/3d/soporte_bolso_perras.scad` (OpenSCAD 2021.01).

**Estado: BORRADOR. Falta que Ali apruebe el render antes de imprimir.**

## Medidas finales (medidas sobre el STL)
| | |
|---|---|
| Marco completo | 249 × 348 mm |
| Espesor de placa | 3 mm |
| **Alto total** | **28 mm** (placa de 3 mm + 25 mm debajo) |
| **Elevación** | **25.0 mm exactos**, de la maleta a la cara de abajo de la placa |
| Abertura central | 93 × 211 mm |
| Franja de los tubos (la parte de arriba de la T) | 161 × 26 mm |
| Muesca lateral para cada tubo | 34 × 26 mm |
| Travesaño trasero / delantero | 33 / 78 mm |
| **Torres** | **4 torres macizas cuadradas de 30 × 30 mm, 25 mm de alto** |
| Posición de las torres | cerca de las 4 esquinas, **10 mm hacia adentro desde los dos bordes exteriores**. Centros en X = ±99.5 e Y = 25 (adelante) / 323 (atrás), medido desde el borde delantero. Las traseras apoyan en el larguero, al costado de la franja de los tubos (no detrás) |
| Distancia torre–tubo | 5.7 mm de aire entre la cara interna de la torre (X = 84.5) y el tubo con holgura (X = 78.8). Entre la torre y el borde de la muesca (X = 80.5) quedan 4 mm de placa. Las torres no llevan recortes |
| Tubos que contempla | Ø16, 157 mm de punta a punta (70.5 mm del centro a cada tubo) |
| Holgura del tubo en la placa | 2 mm hacia afuera, 16 mm hacia adentro, 5 mm adelante y atrás |

Pila de abajo hacia arriba: torre 25 mm → placa 3 mm. Las tiras de refuerzo de 219 mm se sacaron: las torres hacen de soporte.

## Placas de impresión (Bambu P2S, PLA blanco, sin soportes)
| Archivo | Caja (mm) | Volumen | Contenido |
|---|---|---|---|
| `soporte_bolso_perras-A.stl` | 249 × 188 × 28 | 150.5 cm³ | Mitad delantera, con las 2 colas de milano y las 2 torres delanteras |
| `soporte_bolso_perras-B.stl` | 249 × 174 × 28 | 127.9 cm³ | Mitad trasera, con la franja de los tubos y las 2 torres traseras |

Las dos piezas se imprimen **dadas vuelta**: la cara de arriba (lisa, donde apoya el bolso) contra la cama, y las torres hacia arriba. Las torres son prismas verticales y no tienen voladizos: el verificador midió 0 mm² por encima de 45° en las dos piezas.

## Ensamble
1. Encastrar las colas de milano de A en las ranuras de B. La holgura es de 0.2 mm por lado.
2. Recomendado: poner pegamento (CA o epoxi) en la unión. Con 3 mm de espesor, la cola de milano no aguanta que se flexione hacia arriba o hacia abajo.
3. Pasar el marco por encima de los tubos con la franja de la T hacia atrás. Cada tubo entra en su muesca y las 4 torres apoyan sobre la maleta.

## Verificación (2026-12-12, torres movidas 10 mm hacia adentro)
- `pieza_a`, `pieza_b`, `completo` y `ensamble` compilan sin errores ni chequeos fallidos.
- En la vista armada, los tubos (Ø16 + 0.3 por lado) no tocan la pieza: la intersección da vacío.
- Las caras que miran hacia abajo en la vista armada están solo a Z = 0 (pie de las 4 torres, 4 × 900 mm²) y Z = 25 (placa): la elevación es de 25 mm exactos.
- Huella de cada torre medida en el STL: X 84.5–114.5 (a 10.0 mm del borde lateral), Y 10–40 adelante y 308–338 atrás (a 10.0 mm del borde delantero y del trasero).
- Ninguna torre cruza el corte ni la ranura de la cola de milano (Y de 174 a 188.2).
- Voladizos de más de 45°: 0 mm² en A y en B (`bandeja-maleta/verificar_stl.py`).

## Advertencias
- El ancho de 249 mm deja solo 3.5 mm de margen por lado en la cama de 256. **No usar brim.**
- Sin las tiras, entre las torres la placa es de 3 mm y queda en el aire: entre las torres de un mismo lado hay 298 mm entre centros (268 mm de luz libre). Con el bolso arriba, la placa puede flexionarse en el medio, sobre todo en la unión de las colas de milano.
- La unión cae a la mitad (Y = 174), dentro de la abertura central. Ninguna torre cruza el corte.
- Las torres de 30 × 30 sobre la placa de 3 mm forman una base chica: si el bolso tira de costado, se quiebran en la unión con la placa.

## Medidas interpretadas (Ali tiene que confirmarlas)
- **Abertura central de 93 mm** y **franja de tubos de 161 mm**: no están escritas en el cartón. Las medí sobre la foto, tomando como escala el ancho de 249. Cierran con los tubos: 157 + 2 × 2 mm de aire = 161.
- **34 mm** es el ancho de la muesca y **26 mm** su fondo, según lo escrito en el cartón.
- Las **89/84 mm** del pedido no aparecen en la foto. En el larguero derecho dice **68 mm**, escrito al revés, que puede leerse como "89".
- **Torres** (2026-12-12): reemplazan a las 2 patas y a las tiras de 219 mm. Las medidas son 30 × 30 mm, macizas. Primero iban al ras de las esquinas; después se metieron 10 mm hacia adentro en los 4 lados, según las respuestas al plan. El máximo posible es 14 mm: más adentro, la torre trasera pisa la muesca del tubo. Hay que confirmar con Ali que las 4 esquinas apoyan sobre la tapa de la maleta sin pegar contra la manija ni las costuras.
- La versión con torres al ras de las esquinas está en `bak-20261212-torres-esquina/` y en `../soporte_bolso_perras.scad.bak-20261212-2304`.
- La versión anterior, con patas, está en `bak-20261212-patas/` y en `../soporte_bolso_perras.scad.bak-20261212-2258`.
- **Cola de milano**: cuello de 22 mm, cabeza de 34 y largo de 14, una en cada larguero.
