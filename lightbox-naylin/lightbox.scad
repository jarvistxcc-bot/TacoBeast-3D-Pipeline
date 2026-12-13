// =====================================================================
//  LIGHT BOX "Casita de duendes" — regalo de aniversario para Naylin
//  OpenSCAD 2021.01 (sin funciones nuevas: no mide texto, usa resize)
// =====================================================================
//
//  Exportar (cada color es una o más placas de 256x256):
//    openscad -D 'parte="carbon"'  -o carbon.stl  lightbox.scad   (todas)
//    openscad -D 'parte="carbon"'  -D placa=1 -o carbon1.stl lightbox.scad
//    openscad -D 'parte="blanco"'  -o blanco.stl  lightbox.scad
//    openscad -D 'parte="naranja"' -o naranja.stl lightbox.scad
//    openscad -D 'parte="azul"'    -o azul.stl    lightbox.scad
//    openscad -D 'parte="armado"'  -o armado.png  lightbox.scad   (solo vista)
//
//  placa = 0 -> todas las placas del color, una al lado de la otra
//               (separadas 270 mm; en Bambu Studio se pasan a placas
//               distintas). placa = N -> solo la placa N.
//  carbon: 4 placas | blanco: 3 placas | naranja: 1 | azul: 1
//
//  Ejes del ARMADO: X = ancho, Y = profundidad (frente en Y=0),
//  Z = alto. Cada pieza se modela en su lugar y la placa la gira a su
//  posición de impresión (sin soportes, nada con voladizo > 45°).
// =====================================================================

parte = "armado";   // carbon | blanco | naranja | azul | armado
placa = 0;          // 0 = todas las placas del color, N = solo la placa N
cajon_abierto = 0;  // solo para la vista armado: mm que sale el cajón

$fn = 48;

// ---------------- Medidas generales ----------------
ancho       = 160;  // X total del cuerpo y la base
prof        = 120;  // Y total del cuerpo y la base
alto_base   = 45;   // pedestal con el cajón
alto_cuerpo = 140;  // cámara de luz
alto_tapa   = 45;   // techo tipo sombrero de hongo
alto_total  = alto_base + alto_cuerpo + alto_tapa;   // 230

// ---------------- Paredes ----------------
pared        = 2.4;  // laterales del cuerpo
pared_frente = 3.2;  // frente del cuerpo (queda 2.4 detrás del rebaje del difusor)
piso         = 2.4;  // piso del cuerpo (tapa también la base)
pared_base   = 3;    // paredes de la base
piso_base    = 3;    // piso de la base
pared_canal  = 2.4;  // paredes de la guía del cajón

// ---------------- Holguras ----------------
holg_pin   = 0.2;   // por lado, pin y agujero
holg_cajon = 0.3;   // por lado, cajón en su guía

// ---------------- Pines de encastre (cuerpo <-> base y techo) ----------------
pin_d    = 5;       // pin suelto (tarugo) impreso parado
pin_l    = 12;      // largo del pin
pin_prof = 7;       // profundidad de cada agujero (7 + 7 > 12: las caras apoyan)
col      = 10;      // columnas internas en las esquinas del cuerpo
// centros de los pines (iguales en base, cuerpo y techo)
pin_x = [pared + col/2, ancho - pared - col/2];      // 7.4 y 152.6
pin_y = [pared_frente + col/2, 107];                 // 8.2 y 107
col_y_tras = 102;   // columna trasera: de 102 a 112 (chaflán desde 92)

// pines chicos de las piezas decorativas
pin_deco_d = 2;
pin_deco_l = 2;

// ---------------- Tapa trasera (corrediza hacia arriba) ----------------
tt_t   = 3;                       // espesor de la tapa trasera
tt_y0  = prof - 4.5;              // cara interior de la tapa (115.5)
tt_w   = ancho - 2*pared - 2*holg_pin;   // 154.8
tt_h   = alto_cuerpo - piso - 0.2;       // 137.4
tt_cha = 2;                       // chaflán 45° de los bordes exteriores
cab_d  = 8;     // pasante del cable
cab_r  = 1;     // radio del borde del pasante
cab_z  = 12;    // altura del centro del pasante sobre el piso del cuerpo
cab_x  = 140;   // posición X del pasante (esquina trasera derecha)

// ---------------- Cámara de luz: forros blancos y LED ----------------
forro_t   = 1.2;   // espesor de los forros blancos
led_ancho = 12;    // ancho de la tira
led_canal = 12.6;  // ancho de la canaleta (12 + 0.3 por lado)
led_z     = 120;   // altura (en el cuerpo) del borde inferior de la tira
nervio_w  = 1.6;   // ancho de los nervios que forman la canaleta
nervio_h  = 2;     // alto de los nervios
led_sep   = 5;     // separación mínima libre delante de la tira

// ---------------- Difusores (0.8 mm, blancos) ----------------
dif_t  = 0.8;
dif_x0 = 14;   dif_w = 132;   // difusor 1, detrás de la escena del frente
dif_z0 = 5;    dif_h = 107;
est_c  = 25;   // difusor 2 (bajo el techo): estadio de 120 x 70
est_r  = 35;

// ---------------- Escena (frente del cuerpo, coords X-Z) ----------------
suelo_z  = 25;                 // franja de "suelo" negra
puerta_r = 22.5;               // puerta redonda Ø45 (marco azul)
puerta_m = 4;                  // ancho del marco de la puerta
puerta_c = [ancho/2, suelo_z + puerta_r - 3];   // apoya 3 mm en el suelo
tronco_pts = [
    [46,25],[52,33],[54,48],[56,72],[56,90],[52,98],[44,103],[45,106],
    [55,102],[58,108],[66,104],[73,109],[80,104],[87,109],[94,104],
    [102,108],[105,102],[115,106],[116,103],[108,98],[104,90],[104,72],
    [106,48],[108,33],[114,25]];
luciernagas = [[34,95],[44,84],[28,106],[126,95],[116,84],[132,106]];

// ---------------- Base y cajón ----------------
caj_w        = 62;    // ancho del cajón (frente y caja)
caj_d        = 100;   // largo total del cajón (frente incluido)
caj_h        = 18;    // alto de la caja
caj_pared    = 2;
caj_piso     = 2;
caj_frente_t = pared_base;                         // frente a ras de la base
caj_frente_h = alto_base - piso_base - holg_cajon; // 41.7
canal_x0     = ancho/2 - caj_w/2 - holg_cajon;     // 48.7
canal_x1     = ancho/2 + caj_w/2 + holg_cajon;     // 111.3
caj_x0       = ancho/2 - caj_w/2;                  // 49

// tope: diente colgando del piso del cuerpo + paleta atrás del cajón
tope_w   = 20;
tope_h   = 12;
tope_y   = 33;                          // cara de tope (Y del cuerpo)
caj_tope_h = alto_base - piso_base - 2; // paleta trasera del cajón (40)
recorrido  = caj_d - caj_pared - tope_y; // cuánto sale el cajón (65)

// retén por fricción (lengüeta flexible + diente en V)
ret_y     = 90;    // centro del diente, medido desde el frente
ret_len   = 10;    // ancho de la lengüeta
ret_ran   = 0.8;   // ranuras a los lados de la lengüeta
ret_dien  = 0.8;   // cuánto sobresale el diente

// botón secreto trasero (empuja el cajón desde atrás)
boton_d    = 7;
boton_sale = 6;                        // lo que asoma por atrás = lo que sale el cajón
boton_z    = piso_base + 9;            // 12
boton_l    = (prof - caj_d) + boton_sale;   // 26
collar_d   = 12;
collar_t   = 3;

// ---------------- Corazón ----------------
cor_s      = 30;     // lado del cuadrado base del corazón
cor_h      = 10;     // espesor total
relieve    = 0.6;    // relieve del texto
cor_ancho  = cor_s * (1 + 1/sqrt(2));                  // 51.2
cor_alto   = cor_s * (1/sqrt(2) + 1/(2*sqrt(2)) + 0.5); // 46.8
fuente     = "DejaVu Serif:style=Bold";
texto1     = "TE AMO";   texto1_w = 34;
texto2     = "CULITO";   texto2_w = 28;

// ---------------- Techo (sombrero de hongo) ----------------
ala = 6;   // cuánto sobresale el ala del techo alrededor del cuerpo
pintas = [[-38,8,5],[-18,-12,6],[5,12,7],[28,-10,5],[42,10,4],[-3,-16,4],[20,20,3]];

// ---------------- Colores de la vista ----------------
c_carbon  = [0.15,0.15,0.16];
c_blanco  = [0.97,0.97,0.95];
c_naranja = [1.0,0.5,0.1];
c_azul    = [0.15,0.35,0.8];

// =====================================================================
//  COMPROBACIONES (si alguna falla, no compila)
// =====================================================================
assert(parte == "carbon" || parte == "blanco" || parte == "naranja" ||
       parte == "azul" || parte == "armado", "parte debe ser carbon|blanco|naranja|azul|armado");
assert(holg_pin == 0.2, "holgura de pines: 0.2 por lado");
assert(holg_cajon == 0.3, "holgura del cajón: 0.3 por lado");
assert(min(pared, pared_frente - dif_t, piso, pared_base, piso_base,
           pared_canal, caj_pared, caj_piso, tt_t) >= 2, "paredes >= 2 mm");
assert(abs(alto_total - 230) < 1e-6, "alto total 230");
assert(abs((led_canal - led_ancho) - 0.6) < 1e-6, "canaleta LED = tira + 0.6");
assert(led_z - (dif_z0 + dif_h) >= led_sep, "tira a >= 5 mm del difusor");
assert(alto_cuerpo - (led_z + led_canal) >= led_sep, "tira a >= 5 mm del techo");
assert(cab_d == 8 && cab_z == 12 && cab_r == 1, "pasante de cable Ø8 a 12 mm");
assert(cor_ancho + 4 <= caj_w - 2*caj_pared, "el corazón entra a lo ancho");
assert(cor_alto + 4 <= caj_d - caj_frente_t - caj_pared, "el corazón entra a lo largo");
assert(cor_h + 2 <= caj_h - caj_piso, "el corazón entra a lo alto");
assert(recorrido >= cor_alto + 10, "el cajón sale lo suficiente para sacar el corazón");
assert(boton_sale > ret_dien * 2 + 1, "el botón destraba el retén");
assert(tt_w <= 256 && tt_h <= 256 && ancho + 2*ala <= 256 && prof + 2*ala <= 256,
       "piezas dentro de 256");

// =====================================================================
//  2D AUXILIARES
// =====================================================================
module rr(w, d, r) { offset(r) square([w - 2*r, d - 2*r], center = true); }

// gota: agujero horizontal sin soporte (punta hacia +Y del 2D)
module gota(r) {
    hull() { circle(r); translate([0, r*sqrt(2)]) circle(0.01); }
}

module estadio() { hull() for (s = [-1, 1]) translate([s*est_c, 0]) circle(est_r); }

module medio_ovalo(rx, ry) {
    intersection() { scale([rx, ry]) circle(1); translate([-rx, 0]) square([2*rx, ry]); }
}

module hongo2d(p, rx, ry, sw, sh) {
    translate([p[0] - sw/2, p[1] - 0.5]) square([sw, sh + 1]);
    translate([p[0], p[1] + sh]) medio_ovalo(rx, ry);
}

function hel_p(b, h, lean, t) = [b[0] + lean*t*t, b[1] + h*t];
module helecho2d(b, h, lean, n = 10) {
    for (i = [0:n-1]) hull() {
        translate(hel_p(b, h, lean, i/n)) circle(0.9);
        translate(hel_p(b, h, lean, (i+1)/n)) circle(0.9);
    }
    for (i = [1:n-1]) {
        t = i/n;  L = 6*(1 - t) + 1.5;
        translate(hel_p(b, h, lean, t))
            for (a = [40, 140]) rotate(a) translate([L/2, 0]) scale([L/2, 1.3]) circle(1);
    }
}

// recortes del frente que se iluminan (todo lo que se ve blanco/de color)
module escena2d() {
    difference() {
        polygon(tronco_pts);
        translate(puerta_c) circle(puerta_r);          // marco de la puerta (queda negro)
        translate([69, 80]) square([2.5, 40]);         // vetas de corteza
        translate([88.5, 74]) square([2.5, 46]);
    }
    translate(puerta_c) circle(puerta_r - puerta_m);   // centro de la puerta, iluminado
    hongo2d([40, suelo_z], 10, 10, 8, 20);
    hongo2d([120, suelo_z], 10, 10, 8, 20);
    helecho2d([22, suelo_z], 60, 4);
    helecho2d([138, suelo_z], 60, -4);
    for (p = luciernagas) translate(p) circle(1.5);
}

// posiciones (X-Z del frente) de los pines de las piezas decorativas
anillo_pins = [for (a = [90, 210, 330]) puerta_c + (puerta_r - puerta_m/2)*[cos(a), sin(a)]];
hongo_deco_pos = [[24, 4], [136, 4]];   // base del tallo
piedras = [[60, 10, 6, 3.5], [100, 8, 5, 3], [113, 15, 4, 2.5]];  // x, z, rx, rz

module corazon2d() {
    translate([0, -cor_s*(1 - 1/sqrt(2))/4]) {
        rotate(45) square(cor_s, center = true);
        for (s = [-1, 1]) translate([s*cor_s/(2*sqrt(2)), cor_s/(2*sqrt(2))]) circle(cor_s/2, $fn = 96);
    }
}

module texto_corazon2d() {
    translate([0, 10]) resize([texto1_w, 0], auto = true)
        text(texto1, font = fuente, halign = "center", valign = "center");
    translate([0, -1]) resize([texto2_w, 0], auto = true)
        text(texto2, font = fuente, halign = "center", valign = "center");
}

// lleva un 2D del plano X-Z (frente) a una pieza con espesor en Y
module en_frente(y0, t) { translate([0, y0 + t, 0]) rotate([90, 0, 0]) linear_extrude(t) children(); }

// =====================================================================
//  PIEZAS CARBÓN
// =====================================================================

// ---- BASE / PEDESTAL (se imprime parada, abierta arriba) ----
module base() {
    difference() {
        union() {
            difference() {
                cube([ancho, prof, alto_base]);
                translate([pared_base, pared_base, piso_base]) cube([ancho - 2*pared_base, prof - 2*pared_base, alto_base]);
            }
            // postes de esquina con los agujeros de los pines
            for (x = [0, ancho - 13]) {
                translate([x, 0, 0]) cube([13, 14, alto_base]);
                translate([x, 100, 0]) cube([13, prof - 100, alto_base]);
            }
            // paredes de la guía del cajón
            translate([canal_x0 - pared_canal, 0, 0]) cube([pared_canal, prof, alto_base]);
            translate([canal_x1, 0, 0]) cube([pared_canal, prof, alto_base]);
            // apoyo del botón
            translate([ancho/2 - 6, 101, 0]) cube([12, 3, boton_z - boton_d/2 - 0.2]);
        }
        // boca del cajón (abierta hasta arriba: la cierra el piso del cuerpo)
        translate([canal_x0, -1, piso_base]) cube([canal_x1 - canal_x0, pared_base + 1.01, alto_base]);
        // ranuras en V del retén
        for (m = [0, 1]) translate([ancho/2, 0, 0]) mirror([m, 0, 0]) translate([-ancho/2, 0, piso_base])
            linear_extrude(alto_base)
                polygon([[canal_x0 + 0.01, ret_y - 1], [canal_x0 - 0.9, ret_y], [canal_x0 + 0.01, ret_y + 1]]);
        // agujero del botón secreto (gota, sin soporte)
        translate([ancho/2, prof - pared_base/2, boton_z]) rotate([90, 0, 0])
            linear_extrude(pared_base + 2, center = true) gota(boton_d/2 + holg_pin);
        // agujeros de pines arriba
        for (x = pin_x, y = pin_y) translate([x, y, alto_base - pin_prof])
            cylinder(d = pin_d + 2*holg_pin, h = pin_prof + 1);
        // zócalo: paneles falsos a los lados, iguales al frente del cajón
        for (x0 = [8, 116]) {
            for (x = [x0, x0 + 36]) translate([x, -0.01, piso_base]) cube([0.6, 0.81, alto_base]);
            translate([x0, -0.01, piso_base - 0.3]) cube([36.6, 0.81, 0.6]);
        }
    }
}

// ---- CAJÓN (coordenadas propias: frente en Y=0, se imprime parado) ----
module cajon() {
    difference() {
        union() {
            cube([caj_w, caj_frente_t, caj_frente_h]);
            cube([caj_w, caj_d, caj_h]);
            // paleta de tope atrás
            translate([caj_w/2 - tope_w/2, caj_d - caj_pared, 0]) cube([tope_w, caj_pared, caj_tope_h]);
            // dientes del retén (V a 45°)
            for (m = [0, 1]) translate([caj_w/2, 0, 0]) mirror([m, 0, 0]) translate([-caj_w/2, 0, caj_h - 6])
                linear_extrude(6) polygon([[0.01, ret_y - ret_dien], [-ret_dien, ret_y], [0.01, ret_y + ret_dien]]);
        }
        translate([caj_pared, caj_frente_t, caj_piso])
            cube([caj_w - 2*caj_pared, caj_d - caj_frente_t - caj_pared, caj_h]);
        // ranuras de las lengüetas flexibles
        for (x = [-1, caj_w - caj_pared - 0.1], y = [ret_y - ret_len/2 - ret_ran, ret_y + ret_len/2])
            translate([x, y, caj_piso + 3]) cube([caj_pared + 1.1, ret_ran, caj_h]);
    }
}

// ---- BOTÓN SECRETO (se imprime parado, punta abajo) ----
// el collar apoya en la cara interior de la pared trasera de la base
collar_z = boton_l - boton_sale - pared_base - collar_t;   // 14
module boton() {
    cylinder(d = boton_d, h = boton_l);
    translate([0, 0, collar_z - 2.5]) cylinder(d1 = boton_d, d2 = collar_d, h = 2.5);
    translate([0, 0, collar_z]) cylinder(d = collar_d, h = collar_t);
}

module pin() {
    cylinder(d1 = pin_d - 1, d2 = pin_d, h = 0.5);
    translate([0, 0, 0.5]) cylinder(d = pin_d, h = pin_l - 1);
    translate([0, 0, pin_l - 0.5]) cylinder(d1 = pin_d, d2 = pin_d - 1, h = 0.5);
}

// perfil del riel de la tapa trasera: u = hacia adentro, v = Y
module riel_tt2d() {
    polygon([[0, tt_y0 - 2.2], [2, tt_y0 - 0.2], [0, tt_y0 - 0.2]]);   // tope interior
    polygon([[0, tt_y0 + 1.2], [2, tt_y0 + 3.2], [2, prof], [0, prof]]); // labio exterior
}

// ---- CUERPO / CÁMARA (se imprime acostado sobre el frente) ----
module cuerpo() {
    difference() {
        union() {
            difference() {
                cube([ancho, prof, alto_cuerpo]);
                translate([pared, pared_frente, piso]) cube([ancho - 2*pared, prof, alto_cuerpo]);
            }
            // columnas de esquina
            for (x = [pared, ancho - pared - col]) translate([x, pared_frente, 0]) cube([col, col, alto_cuerpo]);
            for (m = [0, 1]) translate([ancho/2, 0, 0]) mirror([m, 0, 0]) translate([-ancho/2, 0, 0])
                linear_extrude(alto_cuerpo)
                    polygon([[pared, col_y_tras - 10], [pared + col, col_y_tras], [pared + col, 112], [pared, 112]]);
            // rieles de la tapa trasera: laterales y piso
            for (m = [0, 1]) translate([ancho/2, 0, 0]) mirror([m, 0, 0]) translate([pared - ancho/2, 0, piso])
                linear_extrude(alto_cuerpo - piso) riel_tt2d();
            translate([pared, 0, piso]) rotate([90, 0, 90]) linear_extrude(ancho - 2*pared)
                multmatrix([[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 1, 0]]) riel_tt2d();
            // diente de tope del cajón (cuelga del piso, chaflán 45°)
            translate([ancho/2 - tope_w/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(tope_w)
                polygon([[tope_y - tope_h, 0], [tope_y, -tope_h], [tope_y, 0]]);
        }
        // escena recortada en el frente
        en_frente(-1, pared_frente + 2) escena2d();
        // rebaje del difusor 1 (cara interior del frente)
        translate([dif_x0 - 0.2, pared_frente - dif_t, dif_z0 - 0.2]) cube([dif_w + 0.4, dif_t + 0.01, dif_h + 0.4]);
        // agujeros de pines decorativos (pasantes)
        en_frente(-1, pared_frente + 2) {
            for (p = anillo_pins) translate(p) circle(d = pin_deco_d + 2*holg_pin);
            for (p = hongo_deco_pos) translate(p + [0, 4]) circle(d = pin_deco_d + 2*holg_pin);
            for (p = piedras) translate([p[0], p[1]]) circle(d = pin_deco_d + 2*holg_pin);
        }
        // agujeros de pines abajo y arriba (gota: el cuerpo se imprime acostado)
        for (x = pin_x, y = pin_y) {
            translate([x, y, -1]) linear_extrude(pin_prof + 1) gota(pin_d/2 + holg_pin);
            translate([x, y, alto_cuerpo - pin_prof]) linear_extrude(pin_prof + 1) gota(pin_d/2 + holg_pin);
        }
    }
}

// ---- TAPA TRASERA (coords propias: X ancho, Y alto, Z espesor hacia afuera) ----
module tapa_trasera() {
    difference() {
        union() {
            hull() {
                cube([tt_w, tt_h, 1]);
                translate([tt_cha, tt_cha, tt_t - 0.01]) cube([tt_w - 2*tt_cha, tt_h - tt_cha, 0.01]);
            }
            // tirador para deslizarla hacia arriba
            translate([tt_w/2 - 15, tt_h - 14, tt_t - 0.01]) cube([30, 4, 3]);
        }
        // pasante del cable Ø8: chaflán 1 mm del lado de la cama, radio 1 mm afuera
        // la tapa se da vuelta al montarla: X queda espejado
        translate([tt_w - (cab_x - pared - holg_pin), cab_z, 0]) {
            translate([0, 0, -1]) cylinder(d = cab_d, h = tt_t + 2);
            translate([0, 0, -0.01]) cylinder(d1 = cab_d + 2*cab_r, d2 = cab_d, h = cab_r);
            rotate_extrude() difference() {
                translate([cab_d/2 - 0.01, tt_t - cab_r]) square([cab_r + 0.01, cab_r + 0.01]);
                translate([cab_d/2 + cab_r, tt_t - cab_r]) circle(cab_r);
            }
        }
    }
}

// ---- TECHO / SOMBRERO DE HONGO (coords centradas, se imprime como está) ----
module techo() {
    difference() {
        hull() {
            linear_extrude(8) rr(ancho + 2*ala, prof + 2*ala, 20);
            translate([0, 0, 26]) linear_extrude(0.01) rr(144, 104, 30);
            translate([0, 0, 38]) linear_extrude(0.01) rr(100, 66, 28);
            translate([0, 0, alto_tapa - 0.01]) linear_extrude(0.01) rr(50, 24, 11);
        }
        // rebaje del difusor 2 (bordes a 45°)
        hull() {
            translate([0, 0, -0.01]) linear_extrude(0.01) offset(1.8) estadio();
            translate([0, 0, 1.8]) linear_extrude(0.01) estadio();
        }
        // hueco interior con techo a 45°
        hull() {
            translate([0, 0, 1.79]) linear_extrude(0.01) estadio();
            translate([0, 0, 1.8 + est_r - 0.01]) linear_extrude(0.01) square([2*est_c, 0.01], center = true);
        }
        // pintas del hongo: dejan ver la luz
        for (p = pintas) translate([p[0], p[1], 10]) cylinder(r = p[2], h = alto_tapa);
        // agujeros de pines (techo cónico, sin puente)
        for (x = pin_x, y = pin_y) translate([x - ancho/2, y - prof/2, -0.01]) {
            cylinder(d = pin_d + 2*holg_pin, h = pin_prof);
            translate([0, 0, pin_prof - 0.01]) cylinder(d1 = pin_d + 2*holg_pin, d2 = 0, h = pin_d/2 + holg_pin);
        }
    }
}

// =====================================================================
//  PIEZAS BLANCAS (todas se imprimen planas, nervios hacia arriba)
// =====================================================================
lado_y0 = pared_frente + col + 0.3;   // 13.5
lado_y1 = col_y_tras - 10 - 0.5;      // 91.5
lado_z0 = piso + forro_t;             // 3.6
lado_l  = lado_y1 - lado_y0;          // 78
lado_h  = alto_cuerpo - 0.2 - lado_z0;
fr_x0   = pared + col + 0.3;          // 12.7
fr_w    = ancho - 2*fr_x0;            // 134.6
fr_z0   = dif_z0 + dif_h + 2;         // 114
fr_h    = alto_cuerpo - 0.2 - fr_z0;
bl_in   = 2.2;                        // forro trasero: margen a los rieles
bl_w    = tt_w - 2*bl_in + 2*holg_pin - 0.4;
bl_h    = tt_h - bl_in - 0.2;

module forro_lado() {
    cube([lado_l, lado_h, forro_t]);
    for (v = [led_z - nervio_w - lado_z0, led_z + led_canal - lado_z0])
        translate([0, v, forro_t - 0.01]) cube([lado_l, nervio_w, nervio_h]);
}

module forro_frente() {
    cube([fr_w, fr_h, forro_t]);
    for (v = [led_z - nervio_w - fr_z0, led_z + led_canal - fr_z0])
        translate([0, v, forro_t - 0.01]) cube([fr_w, nervio_w, nervio_h]);
}

module forro_piso() {
    difference() {
        translate([pared + 0.2, pared_frente + 0.2]) cube([ancho - 2*pared - 0.4, tt_y0 - 2.5 - pared_frente - 0.2, forro_t]);
        for (x = [pared - 1, ancho - pared - col - 0.3]) {
            translate([x, 0, -1]) cube([col + 1.3, pared_frente + col + 0.3, 3]);
            translate([x, col_y_tras - 10 - 0.3, -1]) cube([col + 1.3, 20.6, 3]);
        }
    }
}

module forro_trasero() {
    difference() {
        cube([bl_w, bl_h, forro_t]);
        translate([cab_x - (pared + holg_pin + bl_in), cab_z - bl_in, -1]) cylinder(d = cab_d + 2, h = 3);
    }
}

module difusor1() { cube([dif_w, dif_h, dif_t]); }

module difusor2() {
    hull() {
        linear_extrude(0.01) offset(1.6) estadio();
        translate([0, 0, dif_t - 0.01]) linear_extrude(0.01) offset(0.8) estadio();
    }
}

// =====================================================================
//  PIEZAS NARANJA Y AZUL (cara vista sobre la cama, pines hacia arriba)
// =====================================================================
module corazon() {
    base_h = cor_h - relieve - 1;
    linear_extrude(base_h) corazon2d();
    for (i = [0:3]) translate([0, 0, base_h + i*0.25])
        linear_extrude(0.26) offset(delta = -i*0.25) corazon2d();
    translate([0, 0, cor_h - relieve - 0.01]) linear_extrude(relieve + 0.01) texto_corazon2d();
}

module hongo_deco() {   // origen = base del tallo
    linear_extrude(3) { translate([-2.5, 0]) square([5, 9]); translate([0, 8]) medio_ovalo(8, 6); }
    translate([0, 4, 3 - 0.01]) cylinder(d = pin_deco_d, h = pin_deco_l);
}

module anillo_puerta() {   // origen = centro de la puerta
    linear_extrude(2) difference() { circle(puerta_r); circle(puerta_r - puerta_m); }
    for (p = anillo_pins) translate([p[0] - puerta_c[0], p[1] - puerta_c[1], 2 - 0.01])
        cylinder(d = pin_deco_d, h = pin_deco_l);
}

module piedra(rx, rz) {
    hull() { linear_extrude(1) scale([rx, rz]) circle(1); linear_extrude(2.5) scale([rx - 1.5, rz - 1.5]) circle(1); }
    translate([0, 0, 2.5 - 0.01]) cylinder(d = pin_deco_d, h = pin_deco_l);
}

// pieza "de cara al frente": su z=0 es la cara vista (espesor t), sus pines van hacia +Y
module al_frente(x, z, t) { translate([x, 0, z]) rotate([90, 0, 0]) mirror([0, 0, 1]) translate([0, 0, -t]) children(); }

// =====================================================================
//  PLACAS DE IMPRESIÓN
// =====================================================================
paso = 270;

module placa_carbon(n) {
    if (n == 1) base();
    // cuerpo acostado sobre el frente: la Y del armado pasa a ser la altura
    if (n == 2) multmatrix([[1, 0, 0, 0], [0, 0, -1, alto_cuerpo], [0, 1, 0, 0], [0, 0, 0, 1]]) cuerpo();
    if (n == 3) translate([ancho/2 + ala, prof/2 + ala, 0]) techo();
    if (n == 4) {
        tapa_trasera();
        translate([tt_w + 7, 0, 0]) cajon();
        translate([tt_w + 16, caj_d + 12, 0]) boton();
        for (i = [0:7]) translate([tt_w + 34 + (i % 4)*9, caj_d + 8 + floor(i/4)*9, 0]) pin();
    }
}

module placa_blanco(n) {
    if (n == 1) {
        forro_lado();
        translate([lado_l + 5, 0, 0]) forro_lado();
        translate([2*lado_l + 10 + fr_h, 0, 0]) rotate([0, 0, 90]) forro_frente();
    }
    if (n == 2) {
        forro_trasero();
        translate([bl_w + 6 + est_r + 1.6, est_c + est_r + 1.6 + 2, 0]) rotate([0, 0, 90]) difusor2();
    }
    if (n == 3) {
        translate([-pared, -pared_frente, 0]) forro_piso();
        translate([0, tt_y0 - 2.5 - pared_frente + 6, 0]) difusor1();
    }
}

module placa_naranja() {
    translate([cor_ancho/2 + 2, cor_alto/2 + 2, 0]) corazon();
    translate([cor_ancho + 14, 2, 0]) hongo_deco();
    translate([cor_ancho + 34, 2, 0]) hongo_deco();
}

module placa_azul() {
    translate([puerta_r + 2, puerta_r + 2, 0]) anillo_puerta();
    for (i = [0:2]) translate([2*puerta_r + 14, 6 + i*14, 0]) piedra(piedras[i][2], piedras[i][3]);
}

module color_placas(nmax) {
    if (placa == 0) for (n = [1:nmax]) translate([(n - 1)*paso, 0, 0]) children(n - 1);
    else children(placa - 1);
}

// =====================================================================
//  ARMADO (vista previa, no se imprime)
// =====================================================================
module armado() {
    // base y cajón
    color(c_carbon) base();
    translate([caj_x0, -cajon_abierto, piso_base]) {
        color(c_carbon) cajon();
        color(c_naranja) translate([caj_w/2, caj_frente_t + cor_alto/2 + 4, caj_piso]) corazon();
    }
    color(c_carbon) translate([ancho/2, caj_d - cajon_abierto, boton_z]) rotate([-90, 0, 0]) boton();

    // cuerpo y todo lo que va adentro
    translate([0, 0, alto_base]) {
        color(c_carbon) cuerpo();
        color(c_carbon) multmatrix([[-1, 0, 0, pared + holg_pin + tt_w], [0, 0, 1, tt_y0],
                                    [0, 1, 0, piso], [0, 0, 0, 1]]) tapa_trasera();
        color(c_blanco) {
            translate([dif_x0, pared_frente - dif_t, dif_z0]) rotate([90, 0, 0]) mirror([0, 0, 1]) difusor1();
            forro_piso_armado();
            translate([pared, lado_y0, lado_z0]) rotate([90, 0, 90]) forro_lado();
            translate([ancho - pared, lado_y0, lado_z0]) mirror([1, 0, 0]) rotate([90, 0, 90]) forro_lado();
            translate([fr_x0, pared_frente, fr_z0]) rotate([90, 0, 0]) mirror([0, 0, 1]) forro_frente();
            translate([pared + holg_pin + bl_in, tt_y0, piso + bl_in]) rotate([90, 0, 0]) forro_trasero();
        }
        color(c_azul) al_frente(puerta_c[0], puerta_c[1], 2) anillo_puerta();
        color(c_azul) for (p = piedras) al_frente(p[0], p[1], 2.5) piedra(p[2], p[3]);
        color(c_naranja) for (p = hongo_deco_pos) al_frente(p[0], p[1], 3) hongo_deco();
    }
    // techo con su difusor
    translate([ancho/2, prof/2, alto_base + alto_cuerpo]) {
        color(c_carbon) techo();
        color(c_blanco) difusor2();
    }
}

module forro_piso_armado() { translate([0, 0, piso]) forro_piso(); }

// =====================================================================
//  SALIDA
// =====================================================================
if (parte == "armado") armado();
if (parte == "carbon")  color(c_carbon)  color_placas(4) { placa_carbon(1); placa_carbon(2); placa_carbon(3); placa_carbon(4); }
if (parte == "blanco")  color(c_blanco)  color_placas(3) { placa_blanco(1); placa_blanco(2); placa_blanco(3); }
if (parte == "naranja") color(c_naranja) placa_naranja();
if (parte == "azul")    color(c_azul)    placa_azul();
