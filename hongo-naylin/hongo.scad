// hongo.scad — Lámpara "casita de hongo"
// PASO 1: forma exterior (aprobada). PASO 2 / PARTE A: base + honguitos + cajón.
// PASO 2 / PARTE B: pernos de encastre, ranura del LED (también salida del cable) y láminas.
// Referencia: shared/design/lightbox/referencia-hongo.png
// OpenSCAD 2021.01. Unidades en mm. Z hacia arriba.
//
// Partes (cada una <= 256x256x256, sin soportes, voladizos <= 45°):
//   azul       -> sombrero con tejas + chimenea + 4 huecos para los pernos de arriba del tallo
//   azul_base  -> base redondeada: ranura del tallo, 6 huecos para los pernos
//                 del tallo, 9 huecos para honguitos y alojamiento del cajón
//                 (solo si base_h alcanza, ver cajon_*). Sin pasante de cable.
//   cajon      -> cajón secreto con frente a ras de la base y pestillo
//   blanco     -> tallo (cuerpo) con costillas de corteza, nudos, puerta,
//                 4 ventanas redondas pasantes con cruz de parteluces y asiento
//                 para la lámina, ranura del LED atrás (por ahí sale el
//                 cable, sobre la base), 4 pernos arriba y
//                 6 pernos abajo (o 6 huecos, ver pernos_abajo)
//   lamina_redonda -> 4 láminas blancas para las ventanas (se imprimen planas)
//   lamina_puerta  -> 1 lámina blanca para la ventanita de la hoja de la puerta
//   pernos     -> 6 espigas sueltas, solo con pernos_abajo = "sueltos"
//   naranja    -> marco de puerta, hoja de puerta, 4 marcos de ventana, escalón
//   honguito_g / honguito_m / honguito_c
//              -> 3 honguitos de 45 / 35 / 25 mm (pie con perno + sombrerito)
//   corazon    -> corazón con 'TE AMO / CULITO' en relieve
//   armado     -> vista previa del conjunto (NO se imprime)
//   vista_azul / vista_blanco / vista_naranja / vista_honguitos
//              -> conjunto separado por color, en posición de ensamble,
//                 para armar un 3MF de muestra (NO se imprimen)
//
// Todas las piezas se imprimen en la orientación en que se exportan.

parte = "armado"; // [azul, azul_base, cajon, blanco, naranja, honguito_g, honguito_m, honguito_c, corazon, lamina_redonda, lamina_puerta, pernos, armado, vista_azul, vista_blanco, vista_naranja, vista_honguitos]

/* [Calidad] */
fn_rev = 96;          // segmentos de las piezas de revolución
$fs = 0.8;
$fa = 4;

/* [Base] */
base_r = 90;          // radio (Ø180)
base_h = 21;          // alto (21 >= 20.1 que pide el cajón; antes 15)
base_redondeo = 5;    // redondeo del borde superior
base_chaflan = 2;     // chaflán inferior a 45°
encastre_base = 3;    // profundidad de la ranura donde entra el tallo

/* [Tallo] */
tallo_h = 110;        // alto
tallo_rinf = 59;      // radio abajo (Ø118)
tallo_rsup = 51;      // radio arriba (Ø102)  -> Ø medio ~110
tallo_ensanche = 6;   // pie ensanchado tipo raíz
tallo_h_ensanche = 22;// alto del pie ensanchado
pared = 4;            // espesor de pared
corteza_n = 26;       // cantidad de vetas de corteza
corteza_r = 1.3;      // radio de la veta
corteza_prof = 1.0;   // profundidad de la veta

/* [Costillas de corteza] */
// relieve vertical de tronco, en saliente sobre la pared.
// [azimut relativo a la puerta, profundidad, ancho, z inicio, z fin, fase]
// Quedan en los 4 sectores libres entre puerta y ventanas: no cruzan ningún hueco.
costillas = [
    [ 38, 2.6, 8.0,  6, 101,  10],
    [ 55, 2.2, 7.0,  9,  97, 140],
    [123, 2.8, 9.0,  5, 103,  75],
    [136, 2.3, 7.0, 12,  99, 210],
    [149, 2.5, 8.0,  7, 102, 300],
    [212, 2.4, 8.0, 10, 100,  45],
    [225, 2.9, 9.0,  4, 104, 180],
    [238, 2.1, 7.0,  8,  96, 260],
    [305, 2.7, 8.0,  6, 102, 120],
    [321, 2.3, 7.0, 11,  98, 330],
];
costilla_vaiven = 2;  // ondulación lateral (grados)
costilla_rampa = 10;  // largo de la punta afinada (pendiente < 45°)
costilla_n = 40;      // secciones a lo alto

/* [Nudos] */
// [azimut relativo a la puerta, z en el tallo, radio, saliente]
nudos = [[90, 24, 6, 2.5], [180, 97, 4.5, 2], [270, 30, 5, 2.2]];

/* [Puerta] */
puerta_az = -70;      // azimut de la puerta (grados)
puerta_ancho = 40;
puerta_alto = 55;
puerta_z0 = encastre_base;   // la puerta arranca al nivel de la base
marco_ancho = 4;      // ancho del marco resaltado
marco_grueso = 3;     // cuánto sobresale el marco
hoja_holgura = 0.25;  // juego de la hoja dentro del hueco
hoja_ventana_d = 18;  // ventanita redonda de la hoja (pasante)
hoja_ventana_z = puerta_z0 + 30;
pomo_u = 14.5;        // posición lateral del pomo
pomo_z = puerta_z0 + 22;

/* [Ventanas] */
// 4 ventanas redondas pasantes: arriba de la puerta, izquierda, derecha y atrás
ventana_d = 30;
// Con base_h 21 suben 6 (antes 75 / 95): en el tallo quedan igual, a 63 y 83 del pie.
ventana_z_piso = 81;        // centro de las laterales y la de atrás, desde el piso
ventana_alta_z_piso = 101;  // centro de la ventana de arriba de la puerta, desde el piso
ventana_marco = 4;
cruz_ancho = 2;             // parteluces: 2 barras perpendiculares dentro del hueco
cruz_color = "blanco";      // [blanco, naranja]
// blanco  -> la cruz es parte del tallo, dentro del hueco y a ras de la pared
// naranja -> la cruz va con el marco, a ras del frente del marco

/* [Sombrero] */
som_r = 85;           // radio exterior con tejas (Ø170)
som_h = 60;           // alto del domo
som_chaflan = 6;      // chaflán inferior del alero (45°)
teja_t = 3.5;         // espesor de la teja
teja_ancho = 28;      // ancho aproximado de cada escama
tejas_th = [0, 16, 31, 45, 58, 70, 90]; // límites de cada fila (ángulo sobre el domo)
encastre_som = 4;     // cuánto entra el tallo en el sombrero
holgura = 0.3;

/* [Chimenea] */
chim_d = 22;
chim_h = 25;
chim_pos = [-16, 14];

/* [Escalón] */
esc_ancho = 46;
esc_fondo = 18;
esc_alto = 4;
esc2_ancho = 38;
esc2_fondo = 11;
esc_r0 = 67;          // distancia al eje donde arranca el escalón

/* [Pernos del tallo] */
// 6 huecos en el fondo de la ranura de la base. El radio queda dentro de la
// pared del pie del tallo en los primeros 8.5 mm (r_int(0)=55, r_ext(8.5)=60.6).
// Se saltean la puerta (azimut relativo 0) y el cajón (azimut relativo 180).
perno_tallo_r = 57.8;
perno_tallo_az = [40, 85, 130, 230, 275, 320]; // relativos a la puerta

/* [Pernos y huecos] */
perno_d = 3;          // perno de honguitos (y del tallo)
perno_l = 8;
hueco_d = 3.4;        // 0.2 de holgura por lado
hueco_l = 8.5;

/* [Pernos de encastre del tallo] */
// 6 abajo (entran en los huecos de la base) y 4 arriba (entran en el sombrero).
// pernos_abajo:
//   fijos   -> los 6 pernos de abajo salen del tallo (lo pedido). El tallo NO
//              se puede apoyar en la cama: necesita soporte o balsa.
//   sueltos -> el tallo lleva 6 huecos abajo y se imprimen 6 espigas sueltas
//              (parte 'pernos'). El tallo se imprime parado, sin soporte.
pernos_abajo = "fijos";     // [fijos, sueltos]
perno_te_l = 6;             // largo del perno que sale del tallo
perno_chaflan = 1;          // punta achaflanada a 45°
hueco_te_l = 6.5;           // huecos del sombrero (y del tallo con "sueltos")
perno_som_az = [45, 135, 225, 315];  // relativos a la puerta

/* [LED y cable] */
// La tira LED se pega directo a la pared interior del tallo: SIN repisa ni canaleta.
// El cable sale por la misma ranura del tallo, por encima de la base (la base no
// tiene pasante: chocaba con el cajón).
led_az_rel = 180;           // ranura del LED: atrás (relativo a la puerta)
led_ranura = [14, 10];      // ancho x alto del tramo recto (tira 12 + cable 6, holgados)
led_ranura_z = 6;           // piso de la ranura en el tallo (24 del piso, 3 sobre la base)
led_radio = 1;              // radio de las esquinas y de los bordes de entrada y salida

/* [Láminas blancas] */
// Placa plana: labio (lado de adentro) + boca que entra en la abertura.
// La boca copia la abertura (gota y, si la cruz es blanca, los 4 paños) con
// lam_holgura por lado. El labio asienta en un rebaje plano de la pared interior.
lam_t = 0.8;                // espesor de la boca (la parte que entra)
lam_labio_t = 0.4;          // espesor del labio -> placa total 1.2
lam_labio = 1;              // ancho del labio: Ø30 -> Ø32, Ø18 -> Ø20
lam_holgura = 0.2;          // por lado
lam_asiento = 0.4;          // profundidad del rebaje, medida desde la cara interior

/* [Honguitos] */
honguito_h = [45, 35, 25];  // g, m, c
honguito_incl = 10;         // inclinación respecto del perno
// [azimut, distancia al eje, tamaño 0=g 1=m 2=c, giro de la inclinación]
// giro 0 = hacia afuera (frente), 90 / -90 = hacia un lado o el otro.
// Fuera de la puerta+escalón (-101°..-39°) y del cajón (85°..135°).
hongos = [
    [-34, 77, 0,   0],
    [-10, 74, 2,  90],
    [ 14, 78, 1, -90],
    [ 38, 75, 0,   0],
    [ 62, 77, 2,  90],
    [146, 75, 1, -90],
    [170, 78, 0,   0],
    [194, 74, 2,  90],
    [218, 77, 1, -90],
];
// encastre pie -> sombrerito
som_encaje = 3;             // cuánto entra el pie en el sombrerito
som_holgura = 0.2;

/* [Corazón] */
corazon_ancho = 51;
corazon_alto = 47;
corazon_grueso = 10;        // total, con el relieve
corazon_relieve = 0.6;
corazon_texto = ["TE AMO", "CULITO"];
corazon_texto_y = [6.5, -5.5];  // centro de cada línea (el corazón es más ancho arriba)
corazon_letra = 8;
corazon_fuente = "Liberation Sans:style=Bold";

/* [Cajón secreto] */
cajon_az_rel = 180;         // azimut relativo a la puerta (atrás)
corazon_juego = 2.5;        // juego total del corazón dentro del cajón, por eje
cajon_pared = 1.6;
cajon_piso = 1.2;
cajon_holgura = 0.3;        // holgura lateral del cajón en el canal
cajon_holgura_techo = 0.6;  // 0.3 + margen por la flecha del puente del techo
base_piso = 1.2;            // piso de la base bajo el canal
base_techo = 1.6;           // techo mínimo sobre el canal (bajo la ranura del tallo)
cajon_frente_min = 2.5;     // espesor mínimo del frente en sus esquinas
cajon_tope = 0.6;           // carrera extra al empujar para cerrar
// pestillo: lengüeta cantilever en el piso del cajón + traba fija en la base
lengua_ancho = 14;
lengua_largo = 24;
lengua_ranura = 1.0;
traba_alto = 1.0;
traba_largo = 1.2;          // tramo plano de la traba
traba_ancho = 6;
traba_pos = 3;              // de la punta de la lengüeta a la cara de la traba
boton = [12, 12];           // ventana en el piso de la base para empujar la lengüeta
boton_pos = 9;              // desde la punta de la lengüeta
// resortes de hoja en la pared trasera
resorte_largo = 17;
resorte_flecha = 3.5;
resorte_grueso = 0.9;

/* [Colores de la vista previa] */
c_azul = [0.18, 0.42, 0.50];
c_blanco = [0.93, 0.90, 0.84];
c_naranja = [0.95, 0.45, 0.12];

// ---------------- Derivados ----------------
tallo_z0 = base_h - encastre_base;
som_z0 = tallo_z0 + tallo_h - encastre_som;
t = teja_t;
ch = som_chaflan;
R = som_r - teja_t;   // radio del domo sin tejas
Hv = som_h - som_chaflan;
vm_ro = ventana_d / 2 + ventana_marco;
vm_corte = vm_ro * 1.05;
ventana_z = ventana_z_piso - tallo_z0;            // en coordenadas del tallo
ventana_alta_z = ventana_alta_z_piso - tallo_z0;
marco_tope = tallo_h - encastre_som - 1;          // ningún marco entra al sombrero
// [azimut, altura del centro en el tallo]
ventanas = [
    [puerta_az,       ventana_alta_z],  // arriba de la puerta
    [puerta_az + 90,  ventana_z],       // lateral
    [puerta_az + 180, ventana_z],       // atrás
    [puerta_az - 90,  ventana_z],       // lateral
];

// cajón: marco local con X hacia afuera por el eje del cajón
cajon_az = puerta_az + cajon_az_rel;
cj_in = [corazon_ancho, corazon_alto, corazon_grueso] + [1, 1, 1] * corazon_juego; // interior (x = fondo)
cj_W = cj_in[1] + 2 * cajon_pared;
cj_H = cajon_piso + cj_in[2];
canal_W = cj_W + 2 * cajon_holgura;
canal_z0 = base_piso;
canal_z1 = canal_z0 + cj_H + cajon_holgura_techo;
base_h_min_cajon = canal_z1 + base_techo + encastre_base;
cajon_cabe = base_h >= base_h_min_cajon - 1e-6;
cj_xf = sqrt(base_r * base_r - pow(canal_W / 2, 2)) - cajon_frente_min; // cara interna del frente
cj_xr = cj_xf - cj_in[0] - cajon_pared;   // cara exterior de la pared trasera
cj_fondo = cj_xr - cajon_tope;            // pared del fondo del canal

// pernos y ranura del LED
perno_som_r = (r_int(tallo_h) + r_cono(tallo_h)) / 2;  // centro de la pared arriba
cable_az = puerta_az + led_az_rel;                      // la ranura del LED es la salida del cable
alfa = atan((tallo_rinf - tallo_rsup) / tallo_h);       // inclinación de la pared

// ---------------- Funciones ----------------
function r_cono(z) = tallo_rinf - (tallo_rinf - tallo_rsup) * z / tallo_h;
function r_ext(z) = r_cono(z) + tallo_ensanche * pow(max(0, 1 - z / tallo_h_ensanche), 2);
function r_int(z) = r_cono(z) - pared;
function lista_ext(off, n) = [for (i = [0:n]) let(z = tallo_h * i / n) [r_ext(z) + off, z]];
function lista_cono(off, n) = [for (i = [0:n]) let(z = tallo_h * i / n) [r_cono(z) + off, z]];
function rev(l) = [for (i = [len(l) - 1:-1:0]) l[i]];
function dif_ang(a, b) = abs(((a - b) % 360 + 540) % 360 - 180);
// azimut libre de puerta y ventanas (para las vetas finas)
function libre(az) = dif_ang(az, puerta_az) > 27
                  && min([for (v = ventanas) dif_ang(az, v[0])]) > 22;

// domo del sombrero
function p_dom(th, off) = [R * cos(th) + off, ch + Hv * sin(th)];
function r_dom(z) = R * sqrt(max(0, 1 - pow((z - ch) / Hv, 2)));
function z_dom(r) = ch + Hv * sqrt(max(0, 1 - pow(r / R, 2)));

// ---------------- Utilidades 2D ----------------
// gota: círculo con punta a 45° arriba (imprime sin soporte)
module gota(r) {
    hull() {
        circle(r = r);
        polygon([[-r / sqrt(2), r / sqrt(2)], [0, r * sqrt(2)], [r / sqrt(2), r / sqrt(2)]]);
    }
}

// silueta de la puerta en arco (u = lateral, v = altura del tallo)
module puerta2d() {
    a = puerta_ancho / 2;
    hr = puerta_alto - a * sqrt(2);
    translate([0, puerta_z0]) {
        translate([-a, 0]) square([puerta_ancho, hr]);
        translate([0, hr]) gota(a);
    }
}

// cruz de parteluces (centrada en el centro de la ventana)
module cruz2d() {
    translate([-cruz_ancho / 2, -100]) square([cruz_ancho, 200]);
    translate([-100, -cruz_ancho / 2]) square([200, cruz_ancho]);
}

// hueco pasante de una ventana: gota (punta a 45° arriba) dividida en 4 paños.
// El parteluz horizontal queda como puente corto (~14 mm) entre el aro y el vertical.
module hueco2d(z) {
    translate([0, z]) difference() {
        gota(ventana_d / 2);
        if (cruz_color == "blanco") cruz2d();
    }
}

// proyecta un perfil 2D hacia afuera del tallo en el azimut dado
module radial(az) {
    rotate([0, 0, az]) rotate([90, 0, 90])
        linear_extrude(height = tallo_rinf + tallo_ensanche + 20) children();
}

// marco local sobre la cara interior del tallo, en el azimut az y la altura zc:
// X normal a la pared hacia afuera (x = 0 en la cara interior), Y lateral,
// Z a lo largo de la pared (sigue la inclinación del cono)
module en_pared(az, zc) {
    rotate([0, 0, az]) translate([r_int(zc), 0, zc]) rotate([0, -alfa, 0]) children();
}

// cáscaras de revolución que copian la superficie del tallo
module cascara_ext(a, b) {
    rotate_extrude($fn = fn_rev) polygon(concat(lista_ext(b, 40), rev(lista_ext(a, 40))));
}
module cascara_cono(a, b) {
    rotate_extrude($fn = fn_rev) polygon(concat(lista_cono(b, 40), rev(lista_cono(a, 40))));
}

// ================= BASE =================
module base_solida() {
    rotate_extrude($fn = fn_rev) polygon(concat(
        [[0, 0], [base_r - base_chaflan, 0], [base_r, base_chaflan]],
        [for (j = [0:8]) let(a = 90 * j / 8)
            [base_r - base_redondeo + base_redondeo * cos(a),
             base_h - base_redondeo + base_redondeo * sin(a)]],
        [[0, base_h]]));
}

// hueco ciego para perno, desde z hacia abajo
module hueco_perno(z) {
    translate([0, 0, z - hueco_l]) cylinder(h = hueco_l + 0.01, d = hueco_d, $fn = 24);
}

// perno de encastre: eje +Z, base en z = 0, punta achaflanada a 45°
module perno_te() {
    cylinder(h = perno_te_l - perno_chaflan + 0.01, d = perno_d, $fn = 24);
    translate([0, 0, perno_te_l - perno_chaflan])
        cylinder(h = perno_chaflan, d1 = perno_d, d2 = perno_d - 2 * perno_chaflan, $fn = 24);
}

// hueco para perno_te: desde z = 0 hacia +Z, techo cónico a 45° (imprime sin soporte)
module hueco_te() {
    translate([0, 0, -0.01]) cylinder(h = hueco_te_l + 0.01, d = hueco_d, $fn = 24);
    translate([0, 0, hueco_te_l - 0.01]) cylinder(h = hueco_d / 2, d1 = hueco_d, d2 = 0, $fn = 24);
}

// traba fija del pestillo (marco del cajón): cara vertical hacia adentro,
// rampa a 45° hacia afuera para que la lengüeta suba al cerrar
module traba() {
    x0 = cj_xr + traba_pos;
    translate([0, traba_ancho / 2, canal_z0 - 0.01]) rotate([90, 0, 0])
        linear_extrude(height = traba_ancho) polygon([
            [x0, 0], [x0, traba_alto], [x0 + traba_largo, traba_alto],
            [x0 + traba_largo + traba_alto, 0]]);
}

module base() {
    difference() {
        base_solida();
        // ranura donde se encastra el pie del tallo
        rotate_extrude($fn = fn_rev)
            translate([r_int(0) - holgura, base_h - encastre_base])
                square([r_ext(0) - r_int(0) + 2 * holgura, encastre_base + 1]);
        // 6 huecos para los pernos del tallo, en el fondo de la ranura
        for (a = perno_tallo_az) rotate([0, 0, puerta_az + a])
            translate([perno_tallo_r, 0, 0]) hueco_perno(base_h - encastre_base);
        // 9 huecos para los honguitos
        for (h = hongos) rotate([0, 0, h[0]]) translate([h[1], 0, 0]) hueco_perno(base_h);
        // alojamiento del cajón + ventana del botón
        if (cajon_cabe) rotate([0, 0, cajon_az]) {
            translate([cj_fondo, -canal_W / 2, canal_z0])
                cube([base_r + 10 - cj_fondo, canal_W, canal_z1 - canal_z0]);
            translate([cj_xr + boton_pos, -boton[1] / 2, -1])
                cube([boton[0], boton[1], canal_z0 + 1.01]);
        }
    }
    if (cajon_cabe) rotate([0, 0, cajon_az]) traba();
}

// ================= CAJÓN SECRETO =================
// Push-to-open con pestillo cantilever:
//  - la lengüeta del piso del cajón tiene una ventanita donde cae la traba de la base;
//  - dos resortes de hoja en la pared trasera quedan comprimidos con el cajón cerrado;
//  - por la ventana del piso de la base se empuja la lengüeta hacia arriba:
//    la traba se libera y los resortes sacan el cajón ~3 mm. Sin manija.
// Coordenadas del marco del cajón (X hacia afuera), posición cerrada.
module resorte(s) {
    y0 = s * (cj_W / 2 - 1.5);
    y1 = y0 - s * resorte_largo;
    translate([0, 0, canal_z0]) linear_extrude(height = cj_H - 1) hull() {
        translate([cj_xr + 0.5, y0]) circle(d = resorte_grueso, $fn = 12);
        translate([cj_xr - resorte_flecha + resorte_grueso / 2, y1]) circle(d = resorte_grueso, $fn = 12);
    }
}

module cajon_marco() {
    lw = lengua_ancho / 2 + lengua_ranura;
    hx0 = cj_xr + traba_pos;
    union() {
        difference() {
            union() {
                // piso
                translate([cj_xr, -cj_W / 2, canal_z0]) cube([cj_xf - cj_xr, cj_W, cajon_piso]);
                // paredes laterales
                for (s = [-1, 1]) translate([cj_xr, s > 0 ? cj_W / 2 - cajon_pared : -cj_W / 2, canal_z0])
                    cube([cj_xf - cj_xr + 0.01, cajon_pared, cj_H]);
                // pared trasera (con hueco sobre la lengüeta)
                for (s = [-1, 1]) translate([cj_xr, s > 0 ? lw : -cj_W / 2, canal_z0])
                    cube([cajon_pared, cj_W / 2 - lw, cj_H]);
            }
            // ranuras de la lengüeta
            for (s = [-1, 1]) translate([cj_xr - 1, s > 0 ? lengua_ancho / 2 : -lw, canal_z0 - 1])
                cube([lengua_largo + 1, lengua_ranura, cajon_piso + 2]);
            // ventanita de la lengüeta donde cae la traba
            translate([hx0 - 0.1, -(traba_ancho + 0.6) / 2, canal_z0 - 1])
                cube([traba_largo + traba_alto + cajon_tope + 0.4, traba_ancho + 0.6, cajon_piso + 2]);
        }
        // frente: rebanada de la base, a ras de su superficie
        intersection() {
            base_solida();
            translate([cj_xf, -cj_W / 2, canal_z0]) cube([base_r + 10 - cj_xf, cj_W, cj_H]);
        }
        for (s = [-1, 1]) resorte(s);
    }
}

// cajón en posición de ensamble
module cajon_armado() {
    if (cajon_cabe) rotate([0, 0, cajon_az]) cajon_marco();
}

// cajón en la cama: piso en z = 0, centrado
module cajon() {
    assert(cajon_cabe, str("El cajón no entra: base_h = ", base_h,
                           " y hace falta base_h >= ", base_h_min_cajon));
    translate([-(cj_xr + cj_xf) / 2, 0, -canal_z0]) cajon_marco();
}

// ================= CORAZÓN =================
module corazon2d() {
    r = 14.5;                                   // lóbulos
    d = corazon_ancho / 2 - r;
    p = corazon_alto - r;                       // punta
    translate([0, p - corazon_alto / 2]) {
        for (s = [-1, 1]) hull() {
            translate([s * d, 0]) circle(r = r, $fn = 64);
            translate([0, -p + 0.8]) circle(r = 0.8, $fn = 16);
        }
    }
}

module corazon() {
    hb = corazon_grueso - corazon_relieve;
    linear_extrude(height = hb) corazon2d();
    translate([0, 0, hb - 0.01]) linear_extrude(height = corazon_relieve + 0.01)
        intersection() {
            union() {
                for (i = [0:1]) translate([0, corazon_texto_y[i]])
                    text(corazon_texto[i], size = corazon_letra, font = corazon_fuente,
                         halign = "center", valign = "center");
            }
            offset(delta = -1.5) corazon2d();
        }
}

// ================= TALLO =================
module corteza() {
    for (k = [0:corteza_n - 1]) {
        az = k * 360 / corteza_n + 4 * sin(k * 97);
        z0 = tallo_h_ensanche + 12 * abs(sin(k * 53));
        if (libre(az))
            rotate([0, 0, az]) hull() {
                translate([r_cono(z0) + corteza_r - corteza_prof, 0, z0])
                    sphere(r = corteza_r, $fn = 8);
                translate([r_cono(tallo_h + 2) + corteza_r - corteza_prof, 0, tallo_h + 2])
                    sphere(r = corteza_r, $fn = 8);
            }
    }
}

// costilla vertical de corteza: barrido de una media elipse que sigue la pared.
// Ancho, profundidad y azimut ondulan suave (orgánico); las puntas se afinan
// hasta quedar dentro de la pared, con pendiente < 45° (imprime sin soporte).
module costilla(c) {
    th = c[0]; prof = c[1]; w = c[2]; z0 = c[3]; z1 = c[4]; f = c[5];
    N = costilla_n;
    K = 8;
    M = K + 1;
    pts = [for (j = [0:N]) let(
                z = z0 + (z1 - z0) * j / N,
                tp = min(1, (z - z0) / costilla_rampa, (z1 - z) / costilla_rampa),
                e = -0.6 + (prof * (0.85 + 0.15 * sin(z * 4.1 + f)) + 0.6) * tp,
                ww = w * (0.85 + 0.15 * sin(z * 3.3 + 2 * f)) / 2,
                az = puerta_az + th + costilla_vaiven * sin(z * 360 / (70 + f / 10) + f),
                r0 = r_ext(z) - 0.8)
            for (i = [0:K]) let(t = -90 + 180 * i / K,
                                x = r0 + (e + 0.8) * cos(t),
                                y = ww * sin(t))
                [x * cos(az) - y * sin(az), x * sin(az) + y * cos(az), z]];
    caras = concat(
        [[for (i = [0:K]) i]],
        [[for (i = [K:-1:0]) N * M + i]],
        [for (j = [0:N - 1]) for (i = [0:K])
            let(a = j * M + i, b = j * M + (i + 1) % M)
                for (tri = [[a, a + M, b + M], [a, b + M, b]]) tri]);
    polyhedron(points = pts, faces = caras);
}

// nudo: tronco de cono ovalado hacia afuera con hoyito central.
// La cara de abajo sube más de lo que sale (< 45°).
module nudo(n) {
    az = puerta_az + n[0]; z = n[1]; a = n[2]; p = n[3];
    rotate([0, 0, az]) translate([r_ext(z), 0, z]) rotate([0, 90, 0])
        difference() {
            hull() {
                translate([0, 0, -0.8]) linear_extrude(height = 0.01)
                    scale([a * 1.3, a]) circle(r = 1, $fn = 32);
                translate([0, 0, p]) linear_extrude(height = 0.01)
                    scale([a * 1.3 - p - 1.2, a - p]) circle(r = 1, $fn = 32);
            }
            // hoyito cónico a 45°
            translate([0, 0, p - 1]) cylinder(h = 1.02, r1 = 0, r2 = 1.02, $fn = 16);
        }
}

// ranura del LED y salida del cable: ventana cerrada en la pared de atrás,
// con el piso a led_ranura_z del pie del tallo (por encima de la base) y el
// techo en punta a 45° (sin puente ni soporte). No toca el pie que entra en
// la base: abajo queda el anillo entero del tallo. Esquinas con radio led_radio;
// o = cuánto se agranda el perfil (para los bordes redondeados).
module ranura_led2d(o = 0) {
    w = led_ranura[0];
    h = led_ranura[1];
    offset(r = led_radio + o, $fn = 24) offset(delta = -led_radio)
        translate([0, led_ranura_z])
            polygon([[-w / 2, 0], [w / 2, 0], [w / 2, h], [0, h + w / 2], [-w / 2, h]]);
}

// borde redondeado (radio led_radio) donde la ranura corta una cara del tallo.
// La cara se toma como plano: x0 a la altura zc, pendiente b (dx/dz);
// s = +1 si la pared queda hacia +X, -1 si queda hacia -X.
// Perfil [profundidad dentro de la pared, ensanche]: cuarto de círculo desde la
// cara y, hacia afuera, 2 mm a 45° para que donde la cara curva se aparta del
// plano el borde siga sin arista viva.
module ranura_borde(x0, b, zc, s) {
    rf = led_radio;
    pf = concat([[-2, rf + 2]], [for (a = [0:15:90]) [rf - rf * cos(a), rf - rf * sin(a)]]);
    multmatrix([[1, 0, b, -b * zc], [0, 1, 0, 0], [0, 0, 1, 0]])
        for (i = [0:len(pf) - 2]) hull() for (p = [pf[i], pf[i + 1]])
            translate([x0 + s * p[0], 0, 0]) rotate([90, 0, 90])
                linear_extrude(height = 0.01, center = true) ranura_led2d(p[1]);
}

// pendiente dr/dz de la cara exterior del tallo
function dr_ext(z) = -(tallo_rinf - tallo_rsup) / tallo_h
                     - 2 * tallo_ensanche * max(0, 1 - z / tallo_h_ensanche) / tallo_h_ensanche;

// sólido que se resta al tallo: pasaje recto + bordes redondeados adentro y afuera.
// Afuera la cara es convexa (pie ensanchado) y curva en planta: se usa la
// tangente a media altura, corrida 0.6 hacia afuera, así la cara real queda
// siempre en el tramo redondeado o en el de 45°.
module ranura_led() {
    z0 = led_ranura_z;
    z1 = led_ranura_z + led_ranura[1] + led_ranura[0] / 2;   // punta del techo
    zc = (z0 + z1) / 2;
    rotate([0, 0, cable_az]) {
        rotate([90, 0, 90]) translate([0, 0, r_int(0) - 3])
            linear_extrude(height = r_ext(0) - r_int(0) + 6) ranura_led2d();
        ranura_borde(r_int(zc), -(tallo_rinf - tallo_rsup) / tallo_h, zc, 1);
        ranura_borde(r_ext(zc) + 0.6, dr_ext(zc), zc, -1);
    }
}

// lámina plana en la cama: labio abajo, boca arriba (a = radio de la abertura)
module lamina_plana(a, cruz) {
    linear_extrude(height = lam_labio_t) offset(r = lam_labio) gota(a);
    translate([0, 0, lam_labio_t - 0.01]) linear_extrude(height = lam_t + 0.01)
        offset(delta = -lam_holgura) difference() {
            gota(a);
            if (cruz) cruz2d();
        }
}

// lámina en su lugar: labio contra el rebaje, boca dentro de la abertura
module lamina_puesta(az, zc, a, cruz) {
    en_pared(az, zc) rotate([90, 0, 90]) translate([0, 0, lam_asiento - lam_labio_t])
        lamina_plana(a, cruz);
}

// rebaje plano en la cara interior donde asienta el labio de la lámina.
// La pared es curva: el rebaje mide lam_asiento arriba y abajo de la abertura
// y más a los costados, donde la pared se aleja del plano de la lámina.
module asiento_lamina(az, zc, a) {
    intersection() {
        radial(az) translate([0, zc]) offset(r = lam_labio + lam_holgura) gota(a);
        en_pared(az, zc) translate([-30, -50, -50]) cube([30 + lam_asiento, 100, 100]);
    }
}

module laminas_ventanas() {
    for (v = ventanas) lamina_puesta(v[0], v[1], ventana_d / 2, cruz_color == "blanco");
}

module lamina_hoja() {
    lamina_puesta(puerta_az, hoja_ventana_z, hoja_ventana_d / 2, false);
}

module pernos_tallo_pos() {
    for (a = perno_tallo_az) rotate([0, 0, puerta_az + a]) translate([perno_tallo_r, 0, 0]) children();
}

module pernos_som_pos() {
    for (a = perno_som_az) rotate([0, 0, puerta_az + a]) translate([perno_som_r, 0, 0]) children();
}

module tallo() {
    difference() {
        union() {
            difference() {
                rotate_extrude($fn = fn_rev)
                    polygon(concat(lista_ext(0, 40), rev(lista_cono(-pared, 40))));
                corteza();
            }
            for (c = costillas) costilla(c);
            for (n = nudos) nudo(n);
            // 4 pernos arriba (al sombrero)
            pernos_som_pos() translate([0, 0, tallo_h - 0.01]) perno_te();
            // 6 pernos abajo (a la base)
            if (pernos_abajo == "fijos")
                pernos_tallo_pos() translate([0, 0, 0.01]) mirror([0, 0, 1]) perno_te();
        }
        radial(puerta_az) puerta2d();
        for (v = ventanas) {
            radial(v[0]) hueco2d(v[1]);
            asiento_lamina(v[0], v[1], ventana_d / 2);
        }
        ranura_led();
        if (pernos_abajo == "sueltos") pernos_tallo_pos() hueco_te();
    }
}

// espiga suelta (pernos_abajo = "sueltos"): perno_te_l en el tallo + perno_te_l en la base
module espiga() {
    l = 2 * perno_te_l;
    cylinder(h = perno_chaflan, d1 = perno_d - 2 * perno_chaflan, d2 = perno_d, $fn = 24);
    translate([0, 0, perno_chaflan - 0.01]) cylinder(h = l - 2 * perno_chaflan + 0.02, d = perno_d, $fn = 24);
    translate([0, 0, l - perno_chaflan])
        cylinder(h = perno_chaflan, d1 = perno_d, d2 = perno_d - 2 * perno_chaflan, $fn = 24);
}

// ================= PIEZAS NARANJAS DEL TALLO =================
module marco_puerta() {
    intersection() {
        cascara_ext(0, marco_grueso);
        radial(puerta_az) intersection() {
            difference() {
                offset(r = marco_ancho) puerta2d();
                puerta2d();
                // se extiende el hueco hacia abajo para que el corte del piso
                // no coincida con el borde de la puerta (dejaba la malla abierta)
                translate([-puerta_ancho / 2, puerta_z0 - 5]) square([puerta_ancho, 5.01]);
            }
            translate([-100, puerta_z0]) square([200, 200]);
        }
    }
}

// marco resaltado de una ventana (az, z = centro en el tallo).
// Se recorta arriba en marco_tope para no chocar con el sombrero.
module marco_ventana(az, z) {
    intersection() {
        cascara_ext(0, marco_grueso);
        radial(az) intersection() {
            translate([0, z]) {
                difference() {
                    intersection() {
                        // círculo con puntas a 45° arriba y abajo, base plana para imprimir
                        hull() {
                            circle(r = vm_ro);
                            polygon([[-vm_ro / sqrt(2), vm_ro / sqrt(2)], [0, vm_ro * sqrt(2)], [vm_ro / sqrt(2), vm_ro / sqrt(2)]]);
                            polygon([[-vm_ro / sqrt(2), -vm_ro / sqrt(2)], [vm_ro / sqrt(2), -vm_ro / sqrt(2)], [0, -vm_ro * sqrt(2)]]);
                        }
                        translate([-50, -vm_corte]) square([100, 100]);
                    }
                    gota(ventana_d / 2);
                }
                if (cruz_color == "naranja") intersection() {
                    cruz2d();
                    offset(delta = 0.5) gota(ventana_d / 2);
                }
            }
            translate([-50, -50]) square([100, marco_tope + 50]);
        }
    }
}

module marcos_ventanas() {
    for (v = ventanas) marco_ventana(v[0], v[1]);
}

module hoja_puerta() {
    difference() {
        intersection() {
            cascara_cono(-pared, 0);
            radial(puerta_az) offset(delta = -hoja_holgura) puerta2d();
        }
        // ventanita redonda pasante + rebaje para el labio de su lámina
        radial(puerta_az) translate([0, hoja_ventana_z]) gota(hoja_ventana_d / 2);
        asiento_lamina(puerta_az, hoja_ventana_z, hoja_ventana_d / 2);
        // tablas: ranuras verticales
        intersection() {
            cascara_cono(-0.8, 1);
            radial(puerta_az) for (u = [-10, 0, 10]) translate([u - 0.5, 0]) square([1, 200]);
        }
    }
    // pomo cónico (cara inferior a 45°)
    rotate([0, 0, puerta_az])
        translate([sqrt(pow(r_cono(pomo_z), 2) - pomo_u * pomo_u) - 0.5, pomo_u, pomo_z])
            rotate([0, 90, 0]) cylinder(h = 2.5, r1 = 3, r2 = 0.5, $fn = 24);
}

// ================= SOMBRERO =================
// perfil de una fila de tejas (sección de revolución)
module perfil_fila(i) {
    th0 = tejas_th[i];
    th1 = tejas_th[i + 1];
    ultima = (i == len(tejas_th) - 2);
    z0 = ch + Hv * sin(th0);
    n = 12;
    // cara inferior de la teja a 45° (sin soporte)
    abajo = (i == 0) ? [[0, 0], [R + t - ch, 0]]
                     : [[0, z0 - t], [r_dom(z0 - t), z0 - t]];
    // cara superior: la teja se afina hacia arriba
    arriba = [for (j = [0:n])
        p_dom(th0 + (th1 - th0) * j / n, ultima ? t * (1 - j / n) : t * (1 - 0.7 * j / n))];
    cierre = ultima ? [] : [[0, ch + Hv * sin(th1)]];
    polygon(concat(abajo, arriba, cierre));
}

// planta festoneada: cada círculo es una escama (paredes verticales)
module festones2d(i) {
    rl = R * cos(tejas_th[i]) + t;
    n = max(5, round(2 * PI * rl / teja_ancho));
    a = 360 / n;
    rt = rl * sin(a / 2) * 1.15;
    rc = rl - rt;
    circle(r = rc, $fn = fn_rev);
    for (k = [0:n - 1]) rotate(k * a + (i % 2) * a / 2) translate([rc, 0]) circle(r = rt, $fn = 32);
}

module chimenea() {
    rp = norm(chim_pos);
    r = chim_d / 2;
    zb = z_dom(min(R, rp + r)) - 2;
    zt = z_dom(rp) + chim_h;
    translate([chim_pos[0], chim_pos[1], 0]) {
        translate([0, 0, zb]) cylinder(h = zt - 3 - zb, r1 = r * 1.08, r2 = r);
        translate([0, 0, zt - 4.5]) cylinder(h = 1.5, r1 = r, r2 = r + 1.5);
        translate([0, 0, zt - 3]) cylinder(h = 3, r = r + 1.5);
    }
}

module sombrero() {
    filas = len(tejas_th) - 1;
    difference() {
        union() {
            // núcleo del domo
            rotate_extrude($fn = fn_rev) polygon(concat(
                [[0, 0], [R + t - ch, 0], [R, ch - t]],
                [for (j = [0:24]) p_dom(90 * j / 24, 0)]));
            // filas de tejas en escamas, alternadas media escama
            for (i = [0:filas - 1])
                if (i < filas - 1)
                    intersection() {
                        rotate_extrude($fn = fn_rev) perfil_fila(i);
                        translate([0, 0, -1]) linear_extrude(height = som_h + 2) festones2d(i);
                    }
                else
                    rotate_extrude($fn = fn_rev) perfil_fila(i);
            chimenea();
        }
        // ranura de encastre del tallo, techo a 45°
        rotate_extrude($fn = fn_rev) {
            ri = r_int(tallo_h) - holgura;
            ro = r_cono(tallo_h) + holgura;
            w = ro - ri;
            polygon([[ri, -1], [ro, -1], [ro, encastre_som],
                     [(ri + ro) / 2, encastre_som + w / 2], [ri, encastre_som]]);
        }
        // 4 huecos para los pernos de arriba del tallo
        pernos_som_pos() translate([0, 0, encastre_som]) hueco_te();
    }
}

// ================= ESCALÓN Y HONGUITOS =================
module tabla(w, d, h) {
    linear_extrude(height = h) offset(r = 1.2) offset(delta = -1.2)
        translate([-w / 2, 0]) square([w, d]);
}

// y = 0 es el borde que mira a la puerta
module escalon() {
    difference() {
        union() {
            tabla(esc_ancho, esc_fondo, esc_alto);
            translate([0, 0, esc_alto]) tabla(esc2_ancho, esc2_fondo, esc_alto);
        }
        // vetas de madera (solo en caras superiores a la vista)
        translate([-esc_ancho / 2 - 1, esc2_fondo + 3, esc_alto - 0.6]) cube([esc_ancho + 2, 0.8, 1]);
        for (y = [3.5, 7.5]) translate([-esc2_ancho / 2 - 1, y, 2 * esc_alto - 0.6]) cube([esc2_ancho + 2, 0.8, 1]);
    }
}

// Honguito en dos piezas que encajan (cada una imprime sin soporte):
//  - pie: tallito + perno Ø3 x 8. El tallito está inclinado 10° respecto del
//    perno. Se imprime cabeza abajo (punta del tallito en la cama, perno arriba).
//  - sombrerito: ala a 45° + aro + domo, con encaje para el tallito. Se imprime
//    con la boca del ala en la cama.
// Medidas en el eje del honguito (sin inclinar), z = 0 en el pie.
function hg_rs(h) = 1.75 + 0.05 * h;            // radio del tallito
function hg_rc(h) = 4.25 + 0.15 * h;            // radio del sombrerito
function hg_hs(h) = h - (hg_rc(h) - hg_rs(h)) - 1.2 - 0.7 * hg_rc(h);
function hg_z0(h) = hg_hs(h) + 1.2;             // donde empieza el sombrerito
function hg_top(h) = hg_z0(h) + som_encaje - 0.3; // punta del tallito (dentro del sombrerito)

// pie en el marco del perno: perno vertical, cara de apoyo en z = 0
module honguito_pie(h) {
    rs = hg_rs(h);
    e = 1.15 * rs * tan(honguito_incl) + 1;
    intersection() {
        rotate([0, honguito_incl, 0]) {
            translate([0, 0, -e]) cylinder(h = e + 0.01, r = rs * 1.15);
            cylinder(h = hg_hs(h), r1 = rs * 1.15, r2 = rs);
            translate([0, 0, hg_hs(h) - 0.01]) cylinder(h = hg_top(h) - hg_hs(h) + 0.01, r = rs);
        }
        translate([-50, -50, 0]) cube([100, 100, 100]);
    }
    // perno con punta achaflanada
    translate([0, 0, -perno_l]) {
        translate([0, 0, 0.5]) cylinder(h = perno_l - 0.5 + 0.01, d = perno_d, $fn = 24);
        cylinder(h = 0.5, d1 = perno_d - 1, d2 = perno_d, $fn = 24);
    }
}

// sombrerito en el eje del honguito, apoyado en su boca (z = hg_z0)
module honguito_sombrero(h) {
    rs = hg_rs(h);
    rc = hg_rc(h);
    ra = rs + 1.2;                              // boca del ala
    rk = rs + som_holgura;                      // encaje del tallito
    translate([0, 0, hg_z0(h)]) difference() {
        union() {
            cylinder(h = rc - ra, r1 = ra, r2 = rc);       // ala inferior a 45°
            translate([0, 0, rc - ra]) cylinder(h = 1.2, r = rc);
            translate([0, 0, rc - ra + 1.2]) rotate_extrude()
                polygon(concat([[0, 0]], [for (a = [0:10:90]) [rc * cos(a), 0.7 * rc * sin(a)]]));
        }
        // encaje con techo cónico a 45°
        translate([0, 0, -1]) cylinder(h = som_encaje + 1, r = rk, $fn = 32);
        translate([0, 0, som_encaje - 0.01]) cylinder(h = rk, r1 = rk, r2 = 0, $fn = 32);
    }
}

// honguito armado, en el marco del perno (inclinado hacia +X)
module honguito_armado(h) {
    color(c_blanco) honguito_pie(h);
    color(c_naranja) rotate([0, honguito_incl, 0]) honguito_sombrero(h);
}

// 3 honguitos de un tamaño, acomodados para imprimir: 3 pies y 3 sombreritos
module honguitos_cama(i) {
    h = honguito_h[i];
    rc = hg_rc(h);
    paso = 2 * rc + 8;
    for (k = [0:2]) {
        // pie cabeza abajo: punta del tallito en z = 0, perno hacia arriba
        translate([k * paso, 0, hg_top(h)]) rotate([180, 0, 0])
            rotate([0, -honguito_incl, 0]) honguito_pie(h);
        // sombrerito con la boca en la cama
        translate([k * paso, paso, -hg_z0(h)]) honguito_sombrero(h);
    }
}

// lleva una pieza del tallo a la cama: de frente a +X, apoyada en z = 0
module a_cama(x, y, az, zmin) {
    translate([x, y, -zmin]) translate([-45, 0, 0]) rotate([0, 0, -az]) children();
}

// ================= SALIDA =================
// los 9 honguitos en su lugar sobre la base
module honguitos_armados() {
    for (h = hongos) rotate([0, 0, h[0]]) translate([h[1], 0, base_h])
        rotate([0, 0, h[3]]) honguito_armado(honguito_h[h[2]]);
}

module armado() {
    color(c_azul) base();
    color(c_azul) cajon_armado();
    color(c_blanco) translate([0, 0, tallo_z0]) { tallo(); laminas_ventanas(); lamina_hoja(); }
    color(c_azul) translate([0, 0, som_z0]) sombrero();
    color(c_naranja) {
        translate([0, 0, tallo_z0]) {
            marco_puerta();
            marcos_ventanas();
            hoja_puerta();
        }
        rotate([0, 0, puerta_az]) translate([esc_r0, 0, base_h]) rotate([0, 0, -90]) escalon();
    }
    honguitos_armados();
}

// Vistas de ensamble por color: misma ubicación que armado(), pero separadas
// por material para exportar a STL y armar un 3MF de muestra (NO se imprimen así).
module vista_azul() {
    base();
    cajon_armado();
    translate([0, 0, som_z0]) sombrero();
}

module vista_honguitos() {
    honguitos_armados();
}

module vista_blanco() {
    translate([0, 0, tallo_z0]) { tallo(); laminas_ventanas(); lamina_hoja(); }
}

// láminas de las 4 ventanas en la cama, en fila
module laminas_redondas_cama() {
    paso = ventana_d + 2 * lam_labio + 6;
    for (i = [0:len(ventanas) - 1])
        translate([i * paso, 0, 0]) lamina_plana(ventana_d / 2, cruz_color == "blanco");
}

// 6 espigas paradas, en una fila
module pernos_cama() {
    for (i = [0:len(perno_tallo_az) - 1]) translate([i * 8, 0, 0]) espiga();
}

module vista_naranja() {
    translate([0, 0, tallo_z0]) {
        marco_puerta();
        marcos_ventanas();
        hoja_puerta();
    }
    rotate([0, 0, puerta_az]) translate([esc_r0, 0, base_h]) rotate([0, 0, -90]) escalon();
}

// posiciones en la cama de los 4 marcos de ventana (mismo orden que 'ventanas')
cama_ventanas = [[-60, -40], [-120, 25], [-90, 25], [-60, 25]];

module naranja() {
    a_cama(-120, -40, puerta_az, puerta_z0) marco_puerta();
    a_cama(-90, -40, puerta_az, puerta_z0 + hoja_holgura) hoja_puerta();
    for (i = [0:len(ventanas) - 1])
        a_cama(cama_ventanas[i][0], cama_ventanas[i][1], ventanas[i][0], ventanas[i][1] - vm_corte)
            marco_ventana(ventanas[i][0], ventanas[i][1]);
    translate([10, -60, 0]) escalon();
}

echo(str("Alto total aprox: ", som_z0 + z_dom(norm(chim_pos)) + chim_h, " mm"));
echo(str("Ventanas: centro laterales/atrás a ", ventana_z + tallo_z0, " mm del piso; ",
         "arriba de la puerta a ", ventana_alta_z + tallo_z0, " mm del piso"));
echo(str("Luz entre marco de puerta y marco de ventana alta: ",
         (ventana_alta_z - vm_corte) - (puerta_z0 + puerta_alto + marco_ancho), " mm"));
echo(str("Cajón: interior ", cj_in, " / exterior ", [cj_xf - cj_xr, cj_W, cj_H],
         " / base_h mínimo ", base_h_min_cajon, " / base_h actual ", base_h));
if (!cajon_cabe)
    echo(str("AVISO: el cajón NO entra con base_h = ", base_h, " (hace falta >= ",
             base_h_min_cajon, "). La base sale sin cajón."));
echo(str("Pernos: ", len(perno_tallo_az), " abajo (", pernos_abajo, ") a r ", perno_tallo_r,
         " / ", len(perno_som_az), " arriba a r ", perno_som_r,
         " (pared arriba ", r_int(tallo_h), "..", r_cono(tallo_h), ")"));
echo(str("Ranura LED / salida del cable: ", led_ranura[0], " x ", led_ranura[1],
         " + techo a 45°, piso a ", tallo_z0 + led_ranura_z, " del piso (",
         tallo_z0 + led_ranura_z - base_h, " sobre la base), punta a ",
         tallo_z0 + led_ranura_z + led_ranura[1] + led_ranura[0] / 2));
assert(led_ranura_z > encastre_base, "La ranura del LED no puede bajar al encastre de la base");

if (parte == "azul") sombrero();
else if (parte == "azul_base") base();
else if (parte == "cajon") cajon();
else if (parte == "blanco") tallo();
else if (parte == "naranja") naranja();
else if (parte == "honguito_g") honguitos_cama(0);
else if (parte == "honguito_m") honguitos_cama(1);
else if (parte == "honguito_c") honguitos_cama(2);
else if (parte == "corazon") corazon();
else if (parte == "lamina_redonda") laminas_redondas_cama();
else if (parte == "lamina_puerta") lamina_plana(hoja_ventana_d / 2, false);
else if (parte == "pernos") {
    assert(pernos_abajo == "sueltos", "La parte 'pernos' solo existe con pernos_abajo = \"sueltos\"");
    pernos_cama();
}
else if (parte == "vista_azul") vista_azul();
else if (parte == "vista_blanco") vista_blanco();
else if (parte == "vista_naranja") vista_naranja();
else if (parte == "vista_honguitos") vista_honguitos();
else if (parte != "ninguna") armado();   // "ninguna": para incluir el archivo desde otro .scad
