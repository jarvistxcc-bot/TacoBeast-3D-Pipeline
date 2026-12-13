# TacoBeast-3D-Pipeline — Diseño e impresión 3D con OpenSCAD

> Referencia conceptual: **AnyMachine** (apekshik/anymachine) — pipeline agent-driven para modelar, riggear y verificar máquinas parte por parte. Adaptado aquí a impresión 3D FDM (Bambu P2S) con OpenSCAD. Repositorio de diseño 3D del ecosistema TacoBeast HQ.

## Objetivo

Diseñar piezas 3D para imprimir en FDM, con **verificación geométrica automática en cada etapa** y **aprobación explícita de Ali antes de pasar a la siguiente**. Nada se imprime sin que Ali haya visto un render aprobado y medido el STL.

---

## Etapas del pipeline

### 0. Referencia y boceto aprobado

- Foto, boceto o prototipo físico (cartón, etc.) como fuente de verdad.
- Si no hay referencia física: generar 2-3 bocetos con IA de imagen, Ali elige uno.
- **Regla 11.b:** ninguna línea de `.scad` se escribe sin boceto aprobado.

### 1. Desglose de partes (parts breakdown)

- Identificar cada pieza del ensamble: qué hace, de qué material, qué color, qué grosor de pared.
- Definir medidas críticas (de la foto, del objeto real, del usuario).
- Qué piezas van juntas, qué partes se ensamblan, qué holguras (0.2 mm por lado para encastre, 0.3 mm para pasantes).

### 2. Modelo OpenSCAD (parte 1 — plan)

- Escribir el `.scad` con variables arriba (medidas, grosores, holguras).
- **Sin ejecutar aún.** Solo definir la estructura y los parámetros.
- Chequeos automáticos embebidos en el código:
  - Paredes ≥ 2 mm
  - Todo cabe en la cama 256 × 256 × 256 (Bambu P2S)
  - Voladizos ≤ 45° en la posición de impresión
  - Pernos y huecos con holgura correcta (0.2 mm por lado)

### 3. Pasada de plan (dudas antes de escribir)

- Antes de generar STL, listar:
  - Qué archivos se crearán y por qué
  - Dudas concretas cuya respuesta cambia el resultado (técnicas o de negocio)
  - Cómo se verificará que quedó bien
- Si hay dudas de negocio → Ali responde. Si son técnicas → Nikola o quien corresponda.
- **Sin pasada de plan no se ejecuta.**

### 4. Ejecución y compilación

- Ejecutar OpenSCAD, generar STL por pieza y STL combinado si aplica.
- Compilar sin errores ni avisos.
- Malla cerrada (2-manifold).

### 5. Verificación automática

- **Bounding box:** medir caja real de cada STL (`_verif/medir.py` o equivalente).
- **Voladizos:** script que recorre caras del STL y reporta área con normal hacia abajo > 45° (debe ser 0 mm²).
- **Encastre:** medir pernos vs huecos (holgura 0.2 mm por lado).
- **Cama:** confirmar que cada pieza cabe en 256 × 256 × 256.
- **Choques:** en el armado, verificar que ninguna pieza interseque otra (`_verif/choques.scad` o equivalente).

### 6. Renders para aprobación

- Render de frente, iso y planta (o según convenga).
- Ali aprueba visualmente **antes** de entregar los STL finales.
- Si hay cambios, volver a la etapa 2 o 3 según corresponda.

### 7. Entrega

- STL individuales + STL combinado (si aplica) + LEEME.md con medidas reales del STL (no estimadas).
- LEEME incluye: orden de impresión, soportes (sí/no), brim, velocidad recomendada, color, material, medidas finales.

---

## Reglas específicas de impresión (Bambu P2S)

| Parámetro | Valor |
|---|---|
| Cama | 256 × 256 × 256 mm |
| Pared mínima | 2 mm |
| Voladizo máximo sin soporte | 45° |
| Holgura encastre | 0.2 mm por lado |
| Holgura pasante | 0.3 mm por lado |
| Material | PLA o PETG |
| Capas | 0.2 mm |
| Relleno | 15-20% |
| Soportes | No (diseñar para imprimir sin soporte) |
| Brim | Recomendado para piezas con patas/espejones finos (Ø3 mm o menos) |

---

## Archivos de referencia en este workspace

- `shared/3d/hongo-naylin/` — lámpara casita de hongo (verificada, lista para imprimir)
- `shared/3d/lightbox-naylin/` — light box casita de duendes (verificada)
- `shared/3d/soporte-bolso-perras/` — soporte de bolso de perras en maleta (verificado, 4 torres)
- `shared/3d/hongo-naylin/_verif/` — pruebas de choque y medición
- `shared/3d/lightbox-naylin/` — referencia-hongo.png, etc.

---

## Diferencia con AnyMachine

AnyMachine exporta GLB para Blender/juegos. Aquí exportamos **STL para impresión FDM**, con chequeos de pared, voladizo y cama. El concepto es el mismo: agente diseña, verifica automáticamente, humano aprueba cada etapa.

---

## Siguiente paso

Cuando tengas un diseño nuevo en mente:
1. Me pasas la referencia (foto, boceto, prototipo).
2. Yo defino el desglose de partes y las medidas.
3. Delegamos el `.scad` a Claude Code (tú apruebas prioridad alta).
4. Claude Code ejecuta, verifica, genera renders.
5. Tú apruebas renders → entregamos STL.

¿Quieres arrancar con algún diseño nuevo, o documentar primero este pipeline en el LEEME de algún proyecto existente?