# Light box "Casita de duendes" — regalo de aniversario

Archivo: `lightbox.scad` (OpenSCAD 2021.01). Todos los parámetros están arriba, comentados.

```
openscad -D 'parte="carbon"'  -o carbon.stl  lightbox.scad        # las 4 placas juntas
openscad -D 'parte="carbon"'  -D placa=2 -o carbon2.stl lightbox.scad   # solo la placa 2
openscad -D 'parte="blanco"'  -o blanco.stl  lightbox.scad
openscad -D 'parte="naranja"' -o naranja.stl lightbox.scad
openscad -D 'parte="azul"'    -o azul.stl    lightbox.scad
openscad -D 'parte="armado"'  -o armado.png  lightbox.scad        # solo vista, NO se imprime
```

Con `placa=0` (por defecto) salen todas las placas de ese color, una al lado de la otra y separadas 270 mm. Ese STL junto mide más de 256 mm, pero **ninguna pieza sola pasa de 256×256×256**. En Bambu Studio: *Dividir → en objetos* y repartirlas en placas, o exportar con `placa=N`.

## Medidas finales

| Pieza | Ancho (X) | Prof. (Y) | Alto (Z) |
|---|---|---|---|
| **Total armado** | 172 (ala del techo) / 160 cuerpo | 132 / 120 | **230** |
| Base / pedestal | 160 | 120 | 45 |
| Cuerpo / cámara de luz | 160 | 120 | 140 |
| Techo hongo | 172 | 132 | 45 |
| Cajón (por fuera) | 62 | 100 | 18 (frente 41.7) |
| Interior del cajón | 58 | 93 | 16 |
| Escena iluminada (difusor 1) | 132 | — | 107 |
| Puerta redonda | Ø45, marco de 4 mm | | |
| Corazón | **51.2** | **46.8** | 10 |

**El corazón quedó más grande que 40×40.** "TE AMO CULITO" en dos líneas no entraba legible en 40 mm. Va así:
- "TE AMO" arriba, de 34 mm de ancho.
- "CULITO" abajo, de 28 mm de ancho.
- Letras en relieve de 0.6 mm, DejaVu Serif Bold, en mayúsculas.

Entra en el cajón con 3 mm de juego por lado.

## Placas por color

| Color | Placa | Piezas |
|---|---|---|
| Carbón | 1 | Base / pedestal (parada, abierta arriba) |
| Carbón | 2 | Cuerpo (acostado sobre el frente) |
| Carbón | 3 | Techo hongo (con la cara plana de abajo sobre la cama) |
| Carbón | 4 | Tapa trasera, cajón, botón secreto, 8 pines Ø5×12 |
| Blanco | 1 | 2 forros laterales y el forro frontal superior (con la canaleta LED) |
| Blanco | 2 | Forro trasero y difusor 2 (el del techo) |
| Blanco | 3 | Forro del piso y difusor 1 (el de la escena) |
| Naranja | 1 | Corazón "TE AMO CULITO" y 2 hongos decorativos |
| Azul | 1 | Marco de la puerta redonda y 3 piedritas |

### Cómo se reparte el color
- **Blanco: todo lo que deja pasar luz.** La tira es RGB y el blanco deja ver sus colores:
  - los difusores;
  - los forros internos de la cámara;
  - la escena: tronco, centro de la puerta, hongos, helechos y luciérnagas. Son recortes en el frente negro con el difusor blanco detrás.
- **Carbón:** el exterior: base, cuerpo, techo y tapa trasera. El marco negro hace de contraste para que la escena resalte.
- **Naranja:** el corazón y dos honguitos de adorno en la franja del suelo. Están a los costados, lejos de la luz, así que se ven como acento cálido sobre el negro.
- **Azul:** el marco de la puerta y tres piedritas en el suelo. Es un acento frío al lado del naranja.

El techo es un sombrero de hongo con 7 "pintas" caladas. Por las pintas se ve el difusor 2 iluminado, como un hongo amanita.

## El cajón secreto: qué mecanismo elegí y por qué

**Elegí el plan B: pestillo por fricción con liberación escondida atrás.** No hice el push-to-open de ballesta, por dos motivos:

1. **Creep del PLA.** Un push-to-open necesita un resorte impreso que quede cargado todo el tiempo que el cajón está cerrado, o sea casi siempre. El PLA bajo carga constante se deforma de a poco, más en una mesa de noche con una tira que calienta. En semanas el resorte pierde fuerza y el cajón deja de salir.
2. **La leva del push-push.** Es la pista con forma de corazón que traba y destraba. Necesita tolerancias de décimas y una pieza que flexione de lado con precisión. Impresa en FDM falla seguido: se traba o no engancha.

**Cómo funciona el que hice**
- **Retén:** cada costado del cajón tiene una lengüeta flexible con un diente en V. Cuando el cajón cierra, el diente cae en una ranura de la guía y hace "clic". Cerrado, la lengüeta queda **sin carga**, así que no sufre creep. Solo se flexiona 0.5 mm al pasar.
- **Botón secreto:** atrás de la base asoma un botón redondo de 6 mm, negro sobre negro, sin manija. Al apretarlo empuja el cajón desde atrás, el diente sale de la ranura y el frente del cajón asoma 6 mm. De ahí se tira con los dedos.
- **Se rearma solo:** al cerrar el cajón, el cajón empuja el botón de nuevo hacia afuera. El botón también hace de tope para que el cajón no entre de más.
- **Disimulo:** el frente del cajón es uno de tres paneles iguales en el zócalo. Los otros dos son ranuras falsas, así que no se nota cuál abre.
- **Tope:** al tirar, el cajón sale 65 mm y frena. Una paleta atrás del cajón choca contra un diente que cuelga del piso del cuerpo, así que no se sale del todo.
- **Holgura:** 0.3 mm por lado.

## LED y cable
- **Canaleta:** 12.6 mm de ancho para la tira de 12 mm, entre dos nervios de 1.6 × 2 mm. Está en los forros blancos, con la tira a 120 mm sobre el piso del cuerpo.
- **Recorrido:** sigue por el frente (arriba de la escena) y los dos laterales.
- **La tapa trasera no lleva canaleta, a propósito.** Si la tira se pega ahí, la tapa ya no se puede sacar para el service. Ali corta la tira al largo de esas 3 caras: unos 135 + 78 + 78 mm.
- **Espacio libre:** delante de la tira no hay PLA más cerca de 5 mm. Quedan 8 mm hasta el difusor y 7.4 mm hasta el techo.
- **Pasante del cable:** Ø8 en la tapa trasera, abajo a la derecha (mirando de frente), con el centro a 12 mm del piso del cuerpo. El borde de afuera lleva radio 1 mm. El de adentro lleva chaflán de 1 mm a 45°, porque un radio de ese lado quedaría en el aire al imprimir.
- **Controlador:** queda afuera; por el pasante entra solo el cable.

## Orden de ensamble
1. **Limpiar:** quitar cualquier hilo de las ranuras del cajón y de los rieles de la tapa trasera.
2. **Botón secreto:** desde arriba de la base, que está abierta, meter el botón por el agujero trasero. La punta va hacia adentro y el collar apoya en la pared por dentro.
3. **Cajón:** ponerlo desde arriba en la guía y empujarlo hasta el "clic". Probar que el botón lo destrabe.
4. **Difusor 1:** en el rebaje de la cara interior del frente del cuerpo, a ras. Pegar con gotitas de cianoacrilato en el borde, **nunca en la zona que se ilumina**.
5. **Piezas de fachada:** el marco azul de la puerta, las piedritas y los hongos naranja van por fuera, con sus pines en los agujeros. Un punto de pegamento en la cara plana.
6. **Forros blancos:** primero el del piso, después los laterales (nervios hacia adentro) y por último el frontal superior. Los nervios de los tres tienen que quedar a la misma altura.
7. **Base con cuerpo:** 4 pines en los agujeros de arriba de la base. Pegamento en las caras planas y bajar el cuerpo. El diente de tope del piso entra detrás del cajón, así que **el cajón tiene que estar cerrado**.
8. **Tira LED:** pegarla en la canaleta. Bajar el cable por la esquina trasera derecha hasta el pasante.
9. **Tapa trasera:** pegarle el forro trasero blanco por dentro. Pasar el cable por el agujero y deslizar la tapa **de arriba hacia abajo** por los rieles hasta que apoye en el piso.
10. **Techo:** pegar el difusor 2 en el rebaje de abajo del techo, con el chaflán hacia arriba. Poner 4 pines arriba del cuerpo y apoyar el techo. **El techo NO se pega:** sostiene la tapa trasera.
11. **Service:** levantar el techo, deslizar la tapa trasera hacia arriba con el tirador y desenchufar el cable del controlador para sacarla.

## Advertencias de impresión
- **Sin soportes en todas las piezas**, siempre que se impriman en la posición del STL.
- **Huecos horizontales en gota:** los agujeros de pines del cuerpo y el del botón tienen forma de gota para no necesitar soporte.
- **Ángulos de 45°:** los rieles de la tapa trasera, el diente de tope y el techo interior del hongo tienen chaflanes a 45°.
- **Cuerpo, placa carbón 2:** se imprime **acostado sobre el frente**, porque así los recortes de la escena salen como agujeros en la primera capa.
  - Usar brim y la cama bien limpia: tiene 152 mm de alto.
  - El diente de tope del cajón queda arriba, en el borde.
- **Escena:** hay detalles finos (tallos de helecho de 1.8 mm), así que conviene la primera capa a 0.2 mm y la boquilla de 0.4.
- **Difusores de 0.8 mm:** imprimirlos con 100 % de relleno, en 4 capas de 0.2, para que la luz quede pareja. Los forros pueden ir con relleno normal.
- **Corazón:** con AMS se puede hacer que las letras salgan en otro color, con cambio de filamento en la capa de 9.4 mm, donde empieza el relieve. Por defecto sale todo naranja.
- **Calor:** la tira 12 V levanta 40-50 °C. El PLA aguanta pero se ablanda cerca de 55-60 °C, así que no conviene dejar la tira a máxima potencia horas seguidas con el box cerrado. PETG en los forros blancos aguantaría más.
- **Pines:** Ø5 en agujeros de Ø5.4 (0.2 por lado). Si la impresora deja los agujeros chicos, repasar con una broca de 5.5.

## Verificación
- **Compilación:** no la corrí en esta pasada porque no tenía permiso para ejecutar OpenSCAD. La valida el wrapper, que guarda un STL por parte.
- **Comprobaciones dentro del `.scad`:** tiene `assert` que frenan la compilación si se rompe alguna medida crítica:
  - holguras de 0.2 y 0.3 mm;
  - paredes de 2 mm o más;
  - alto total de 230;
  - canaleta de 12.6;
  - 5 mm libres delante de la tira;
  - pasante de Ø8 a 12 mm;
  - que el corazón entre y se pueda sacar;
  - que las piezas entren en 256.
