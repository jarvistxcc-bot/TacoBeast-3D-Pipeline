// =====================================================================
// SOPORTE PARA EL BOLSO DE LAS PERRAS — réplica del prototipo de cartón
// Referencia: shared/design/referencia-carton-bolso-perras.jpg
//
// Marco plano 249 x 348 que se apoya sobre la maleta y se pasa POR
// ENCIMA de los dos tubos de la empuñadura telescópica. No se une a la
// maleta. Encima apoya el bolso.
//
// La abertura tiene forma de T (igual que el cartón):
//   - franja de tubos: 161 x 26 (los tubos Ø16 entran por los costados)
//   - abertura central: 93 x 211
// Detrás de la franja queda el travesaño trasero de 33 mm y delante de
// la abertura el travesaño delantero (78 mm).
// La placa se eleva 25 mm sobre la maleta con 4 TORRES macizas de
// 30 x 30 mm, una cerca de cada esquina, metidas 10 mm hacia adentro
// desde los dos bordes exteriores. Las traseras apoyan en el larguero, al
// costado de la franja de tubos. No tocan los tubos: no llevan recortes.
//
// 348 mm no entra en la cama (256 x 256) → se parte en DOS piezas que
// encastran con colas de milano en los largueros (holgura 0.2 mm).
// Pieza A lleva las 2 torres delanteras; pieza B las 2 traseras.
//
// Sistema de coordenadas (posición de USO, visto desde arriba):
//   X = ancho (249), centrado en X = 0
//   Y = largo (348). Y = 0 es el borde delantero; los tubos están atrás.
//   Z = arriba. Z = 0 es la superficie de la maleta (pie de las torres).
//
// Uso:
//   openscad -D 'parte="pieza_a"' -o soporte_bolso_perras-A.stl soporte_bolso_perras.scad
//   openscad -D 'parte="pieza_b"' -o soporte_bolso_perras-B.stl soporte_bolso_perras.scad
//   parte = "pieza_a" | "pieza_b" → orientación de IMPRESIÓN: dada vuelta,
//                                   cara de arriba sobre la cama, torres hacia arriba
//   parte = "completo"            → el marco entero en una pieza (NO entra en la cama)
//   parte = "ensamble"            → posición de USO, con tubos de muestra
//
// Material: PLA blanco, un solo color, sin soportes.
// =====================================================================

parte = "ensamble";

// ---------- Marco (medidas del cartón) ----------
largo        = 348;    // Y
ancho        = 249;    // X
esp          = 3;      // espesor de la placa (pedido: 3 mm)

// ---------- Abertura en T ----------
abert_largo  = 211;    // abertura central, a lo largo (Y)
abert_ancho  = 93;     // abertura central, ancho (X). Medido en la foto
franja_largo = 26;     // franja de tubos (Y), escrito en el cartón
franja_muesca = 34;    // cuánto se mete la franja en cada larguero (X), escrito en el cartón
trav_trasero = 33;     // material detrás de la franja de tubos, escrito en el cartón

franja_ancho = abert_ancho + 2 * franja_muesca;             // 161
larguero     = (ancho - abert_ancho) / 2;                   // 78
y_franja     = largo - trav_trasero - franja_largo;         // 289
y_abert      = y_franja - abert_largo;                      // 78 = travesaño delantero

// ---------- Tubos de la empuñadura (medidos por Ali) ----------
diam_tubo    = 16;
tubos_ext    = 157;    // de punta a punta (borde exterior a borde exterior)
holgura_tubo = 0.3;    // por lado
x_tubo       = tubos_ext / 2 - diam_tubo / 2;               // 70.5 al centro

// ---------- Torres (4, macizas, cerca de las esquinas) ----------
elevacion    = 25;     // de la maleta a la cara de ABAJO de la placa
torre_lado   = 30;     // cuadradas 30 x 30
margen_torre = 10;     // del borde exterior a la cara de la torre, igual en X e Y
alto_torre   = elevacion;                                   // 25, directo contra la placa
x_torre      = ancho / 2 - margen_torre - torre_lado / 2;   // 99.5 al centro
y_torre_del  = margen_torre + torre_lado / 2;               // 25
y_torre_tras = largo - margen_torre - torre_lado / 2;       // 323
alto_total   = elevacion + esp;                             // 28

// ---------- Colas de milano ----------
y_corte      = largo / 2;   // 174, cae dentro de la abertura central
cola_cuello  = 22;     // ancho en la línea de corte
cola_cabeza  = 34;     // ancho en la punta
cola_largo   = 14;
holgura_cola = 0.2;    // por lado

CAMA = 256;

// ---------- Chequeos ----------
assert(esp >= 2, "pared < 2 mm");
assert(larguero - franja_muesca >= 2, "larguero junto a la franja < 2 mm");
// Tubo dentro de la franja, con holgura en todos los lados
assert(x_tubo + diam_tubo / 2 + holgura_tubo <= franja_ancho / 2, "tubo choca con el borde exterior de la muesca");
assert(x_tubo - diam_tubo / 2 - holgura_tubo >= abert_ancho / 2, "el tubo no queda dentro de la muesca lateral");
assert(diam_tubo + 2 * holgura_tubo <= franja_largo, "la franja es más angosta que el tubo");
assert(y_abert > 0, "la abertura no entra en el largo");
assert(y_corte > y_abert && y_corte + cola_largo + holgura_cola < y_franja, "el corte no cae dentro de la abertura central");
assert(cola_cabeza + 2 * holgura_cola + 4 <= larguero, "la cola de milano no entra en el larguero");
assert(ancho <= CAMA, "ancho > cama");
assert(y_corte + cola_largo <= CAMA && largo - y_corte <= CAMA, "pieza > cama");
assert(alto_total <= CAMA, "alto > cama");
// Torres
assert(torre_lado >= 2, "torre < 2 mm");
assert(alto_torre == elevacion && elevacion == 25, "la elevación no da 25 mm");
assert(margen_torre >= 5, "torre demasiado cerca de la esquina (< 5 mm del borde)");
assert(x_torre + torre_lado / 2 <= ancho / 2 - margen_torre, "torre fuera del marco o al ras (X)");
assert(y_torre_del - torre_lado / 2 >= margen_torre && y_torre_tras + torre_lado / 2 <= largo - margen_torre,
       "torre fuera del marco o al ras (Y)");
// Apoyan enteras sobre placa maciza: fuera de la abertura central y de la franja
assert(x_torre - torre_lado / 2 >= abert_ancho / 2, "torre debajo de la abertura central");
assert(y_torre_del + torre_lado / 2 <= y_abert, "torre delantera debajo de la abertura");
// La trasera queda fuera de la franja en X (al costado) o en Y (detrás)
assert(x_torre - torre_lado / 2 >= franja_ancho / 2 || y_torre_tras - torre_lado / 2 >= y_franja + franja_largo,
       "torre trasera debajo de la franja");
// No cruzan el corte ni las colas de milano
assert(y_torre_del + torre_lado / 2 < y_corte && y_torre_tras - torre_lado / 2 > y_corte + cola_largo + holgura_cola,
       "una torre cruza la línea de corte");
// No tocan los tubos (tubo + 0.3 mm por lado)
assert(x_torre - torre_lado / 2 > x_tubo + diam_tubo / 2 + holgura_tubo, "una torre toca un tubo");

// ---------- 2D ----------
module abertura_2d() {
    translate([-abert_ancho / 2, y_abert]) square([abert_ancho, abert_largo + 0.01]);
    translate([-franja_ancho / 2, y_franja]) square([franja_ancho, franja_largo]);
}

module marco_2d() {
    difference() {
        translate([-ancho / 2, 0]) square([ancho, largo]);
        abertura_2d();
    }
}

// Cola de milano en cada larguero, saliendo de la pieza A hacia +Y
module colas_2d(d = 0) {
    for (s = [-1, 1])
        translate([s * (abert_ancho / 2 + larguero / 2), y_corte])
            offset(delta = d)
                polygon([[-cola_cuello / 2, -0.01], [cola_cuello / 2, -0.01],
                         [cola_cabeza / 2, cola_largo], [-cola_cabeza / 2, cola_largo]]);
}

module pieza_a_2d() {
    intersection() {
        marco_2d();
        translate([-ancho / 2, 0]) square([ancho, y_corte]);
    }
    colas_2d();
}

module pieza_b_2d() {
    difference() {
        intersection() {
            marco_2d();
            translate([-ancho / 2, y_corte]) square([ancho, largo - y_corte]);
        }
        colas_2d(holgura_cola);
    }
}

// ---------- 3D ----------
module placa_3d() {
    translate([0, 0, elevacion]) linear_extrude(esp) children();
}

// Torre maciza de 30 x 30, de la maleta (Z = 0) a la cara de abajo de la placa
module torre_3d(xc, yc) {
    translate([xc - torre_lado / 2, yc - torre_lado / 2, 0])
        cube([torre_lado, torre_lado, alto_torre + 0.01]);
}

// Las 2 torres de una punta (izquierda y derecha)
module torres_3d(yc) {
    for (s = [-1, 1]) torre_3d(s * x_torre, yc);
}

module pieza_a() {
    placa_3d() pieza_a_2d();
    torres_3d(y_torre_del);
}

module pieza_b() {
    placa_3d() pieza_b_2d();
    torres_3d(y_torre_tras);
}

module tubos_muestra() {
    for (s = [-1, 1])
        translate([s * x_tubo, y_franja + franja_largo / 2, -60])
            cylinder(d = diam_tubo, h = 200, $fn = 48);
}

// Impresión: se da vuelta (giro 180° sobre Y) → cara de arriba sobre la cama
module para_imprimir(y0) {
    translate([ancho / 2, -y0, alto_total]) rotate([0, 180, 0]) children();
}

if (parte == "pieza_a") {
    para_imprimir(0) pieza_a();
} else if (parte == "pieza_b") {
    para_imprimir(y_corte) pieza_b();
} else if (parte == "completo") {
    pieza_a();
    pieza_b();
} else if (parte == "ensamble") {
    color("white") pieza_a();
    color("gainsboro") pieza_b();
    color("dimgray") tubos_muestra();
}
