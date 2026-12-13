// duendes.scad — 3 duendes para light box "Casita de duendes" de Naylin
// OpenSCAD 2021.01. Unidades en mm.
// Impresión: Bambu Lab P2S, un solo color, sin soportes, voladizos <= 45°
// Pernito Ø3mm para encajar en la base de la light box.
//
// Los 3 duendes en una sola placa, uno al lado del otro.
// Cada uno imprime sin soporte, paredes >= 2 mm, cama 256x256x256.

/* [Parámetros comunes] */
perno_d = 3;          // pernito de encastre Ø3
perno_l = 8;          // largo del pernito
base_d = 22;          // diámetro de la base circular
base_h = 3;           // alto de la base
paso = 55;            // separación entre duendes en la placa
$fn = 32;

/* =============================
   DUENDE 1 — Barba y bastón
   Sombrero puntiagudo, barba, cinturón, bastón en la mano derecha
   ============================= */
module duende_barba() {
    // Base + pernito
    union() {
        cylinder(h = base_h, d = base_d);
        translate([0, 0, base_h]) cylinder(h = perno_l, d = perno_d);
    }

    translate([0, 0, base_h + perno_l + 1]) {
        // Piernas
        translate([-3, 0, 0]) cylinder(h = 8, d = 6, $fn = 16);
        translate([ 3, 0, 0]) cylinder(h = 8, d = 6, $fn = 16);

        // Torso
        cylinder(h = 14, d1 = 15, d2 = 13, $fn = 24);

        // Cinturón
        translate([0, 0, 10]) cylinder(h = 2, d = 16, $fn = 24);

        // Cabeza
        translate([0, 0, 16]) sphere(r = 6.5, $fn = 24);

        // Barba
        translate([0, -1, 13]) hull() {
            sphere(r = 5.5, $fn = 20);
            translate([0, -6, 0]) sphere(r = 5.5, $fn = 20);
        }

        // Sombrero puntiagudo
        translate([0, 0, 19]) hull() {
            cylinder(h = 16, d1 = 13, d2 = 0, $fn = 24);
        }

        // Bastón (mano derecha, hacia afuera)
        translate([9, 0, 11]) rotate([0, 35, 0]) cylinder(h = 18, d = 2.2, $fn = 12);
        translate([9, 0, 11]) rotate([0, 35, 0]) sphere(r = 3, $fn = 16);
    }
}

/* =============================
   DUENDE 2 — Linterna
   Cuerpo rechoncho, sombrero curvo, sin barba, linterna en la mano izquierda
   ============================= */
module duende_linterna() {
    // Base + pernito
    union() {
        cylinder(h = base_h, d = base_d);
        translate([0, 0, base_h]) cylinder(h = perno_l, d = perno_d);
    }

    translate([0, 0, base_h + perno_l + 1]) {
        // Piernas rechonchas
        translate([-4, 0, 0]) cylinder(h = 6, d = 7, $fn = 16);
        translate([ 4, 0, 0]) cylinder(h = 6, d = 7, $fn = 16);

        // Torso rechoncho
        cylinder(h = 12, d1 = 19, d2 = 17, $fn = 32);

        // Cinturón
        translate([0, 0, 8]) cylinder(h = 2, d = 20, $fn = 32);

        // Cabeza
        translate([0, 0, 14]) sphere(r = 7.5, $fn = 24);

        // Sombrero curvo (tipo copa caída)
        translate([0, 0, 16]) rotate([0, 0, 12]) hull() {
            cylinder(h = 10, d1 = 15, d2 = 7, $fn = 24);
        }

        // Linterna (mano izquierda)
        translate([-10, 0, 9]) rotate([0, 25, 0]) cylinder(h = 14, d = 2.8, $fn = 12);
        translate([-10, 0, 9]) rotate([0, 25, 0]) sphere(r = 3.2, $fn = 16);
    }
}

/* =============================
   DUENDE 3 — Hongo
   Cuerpo esbelto, sombrero ancho tipo hongo, sostiene un hongo pequeño
   ============================= */
module duende_hongo() {
    // Base + pernito
    union() {
        cylinder(h = base_h, d = base_d);
        translate([0, 0, base_h]) cylinder(h = perno_l, d = perno_d);
    }

    translate([0, 0, base_h + perno_l + 1]) {
        // Piernas esbeltas
        translate([-2.5, 0, 0]) cylinder(h = 9, d = 5, $fn = 16);
        translate([ 2.5, 0, 0]) cylinder(h = 9, d = 5, $fn = 16);

        // Torso esbelto
        cylinder(h = 15, d1 = 12, d2 = 11, $fn = 24);

        // Cinturón delgado
        translate([0, 0, 11]) cylinder(h = 2, d = 13, $fn = 24);

        // Cabeza
        translate([0, 0, 17]) sphere(r = 5.5, $fn = 24);

        // Sombrero ancho tipo hongo (ala amplia)
        translate([0, 0, 19]) cylinder(h = 3, d1 = 18, d2 = 18, $fn = 24);
        translate([0, 0, 20]) cylinder(h = 9, d1 = 18, d2 = 0, $fn = 24);

        // Hongo pequeño en la mano derecha
        translate([8, 0, 13]) rotate([0, 40, 0]) cylinder(h = 10, d = 2.5, $fn = 12);
        translate([8, 0, 13]) rotate([0, 40, 0]) sphere(r = 3.8, $fn = 16);
    }
}

/* =============================
   PLACA — 3 duendes en fila
   ============================= */
module placa_duendes() {
    translate([0,        0, 0]) duende_barba();
    translate([paso,     0, 0]) duende_linterna();
    translate([2*paso,   0, 0]) duende_hongo();
}

/* =============================
   SALIDA
   openscad duendes.scad        -> placa con los 3 duendes (una placa)
   openscad duende_barba_ind.scad  -> solo duende 1
   openscad duende_linterna_ind.scad -> solo duende 2
   openscad duende_hongo_ind.scad  -> solo duende 3
   ============================= */
placa_duendes();
