// ============================================================================
// Moduláris, polc alá csíptethető 4-es távirányító tartó
// (Under-Shelf Modular Clip-On 4-Remote Holder for 30 mm Shelf)
// ============================================================================
// Tervezve: PLA / PLA+, 0.4 mm fúvóka, 100% támaszmentes (support-free) nyomtatás
// Kompatibilis OpenSCAD Customizer-rel — minden fő méret itt alul módosítható.
// ============================================================================

/* [Alkatrész kiválasztása / Part Selection] */
// Melyik alkatrész vagy összeállítás jelenjen meg / exportálódjon
part = "assembly"; // [assembly:Teljes összeszerelt előnézet, clamp_left:Bal szorítóbilincs, clamp_right:Jobb szorítóbilincs, clamp_screw:Szorítócsavar (2 db kell), clamp_pad:Védőtalp csavarra (2 db kell), center_hook:Középső támasztófül, bay_tv:Rekesz - TV, bay_box:Rekesz - BOX, bay_sound:Rekesz - SOUND, bay_atv:Rekesz - ATV, test_fit:Tolerancia teszt darab, plate_clamps:Nyomtatótálca - Bilincsek + csavarok, plate_bays:Nyomtatótálca - 4 rekesz]

// Összeszerelt előnézetnél mutassa-e a 30 mm-es polc szellemképét
show_shelf_ghost = true;

// Összeszerelt előnézetnél mutassa-e a távirányítók helykitöltő szellemképét
show_remotes_ghost = false;

/* [Polc és karcvédelem / Shelf & Protection] */
// A faliszekrény alsó polcának vastagsága [mm]
shelf_thickness = 30.0; // [20:0.5:45]

// Extra hely opcionális 1 mm-es csúszásgátló / filc csíknak a polc tetején [mm]
top_pad_gap = 1.0; // [0:0.2:3]

// Felső csipeszszár vastagsága (alacsony profil, hogy a polc teteje használható maradjon) [mm]
clamp_top_thick = 4.0; // [3.5:0.2:6]

// Felső csipeszszár mélysége a polc tetején [mm]
clamp_top_depth = 80.0; // [55:5:110]

// Elülső gerinc vastagsága (a polc elülső éle előtt) [mm]
clamp_spine_thick = 8.0; // [6:0.5:12]

/* [Rekeszek egységes geometriája / Uniform Bay Geometry] */
// Egységes belső magasság az elülső nyílásnál (mind a 4 távirányító elfér benne) [mm]
bay_inner_h = 26.0; // [18:1:36]

// Enyhe hátrafelé dőlés (gravitáció benntartja a távirányítókat) [fok]
tilt_angle = 1.5; // [0:0.25:3]

// Elülső alsó homloklap vastagsága (felirat + szerkezeti merevség) [mm]
bay_floor_front = 7.6; // [6.5:0.2:10]

// Bal oldalfal vastagsága (anya fecskefarok horonynak) [mm]
bay_wall_left = 5.2; // [4.5:0.2:7]

// Jobb oldalfal vastagsága (apa fecskefarokhoz) [mm]
bay_wall_right = 2.8; // [2.2:0.2:4.5]

// Hátsó ütközőfal vastagsága [mm]
bay_back_wall = 3.2; // [2.4:0.2:5]

// Elülső süllyesztett felirat mélysége [mm]
label_depth = 0.7; // [0.4:0.1:1.2]

// Felirat betűmérete [mm]
label_size = 4.5; // [3.5:0.2:5.5]

/* [4 távirányító rekesz méretei / Remote Bay Dimensions] */
// 1. Samsung TV (UE70AU8002 / TM2180E SolarCell: ~38.6 x 15.7 x 163.6 mm)
tv_inner_w = 43.0;
tv_inner_d = 146.0;
tv_label   = "TV";

// 2. One (Vodafone TV) set-top box (~45-48 x 18-24 x 175-195 mm)
box_inner_w = 52.0;
box_inner_d = 162.0;
box_label   = "BOX";

// 3. Samsung Soundbar (AH81/AH59: ~40 x 15-19 x 165-180 mm)
sound_inner_w = 46.0;
sound_inner_d = 150.0;
sound_label   = "SOUND";

// 4. Apple TV Siri Remote 2./3. gen (35.0 x 9.25 x 136.0 mm)
atv_inner_w = 40.0;
atv_inner_d = 118.0;
atv_label   = "ATV";

/* [Toleranciák (0.4 mm fúvóka, PLA) / Print Tolerances] */
// Fecskefarok oldalsó illesztési hézag [mm] (0.20 szoros, 0.25 lazább)
dovetail_clear = 0.22; // [0.12:0.02:0.35]

// Szorítócsavar menet sugárirányú hézag [mm]
thread_clear = 0.35; // [0.20:0.05:0.55]

// Védőtalp csap illesztési hézag [mm]
pad_snap_clear = 0.25; // [0.15:0.05:0.45]

/* [Rejtett belső paraméterek / Internal Parameters] */
$fn = 48;
eps = 0.05;

// Egységes külső lelógás a polc alja alatt (Z = 0 -> Z = -bay_outer_h)
bay_outer_h = bay_inner_h + bay_floor_front; // 33.6 mm

// Bilincsek geometriája
clamp_w          = 28.0;  // Szorítóbilincs szélessége [mm]
clamp_jaw_depth  = 64.0;  // Alsó pofa mélysége [mm]
clamp_jaw_top_z  = -10.0; // Alsó pofa teteje (10 mm hely a talpnak + állításnak)
clamp_jaw_bot_z  = -28.0; // Alsó pofa alja (18 mm vastag menet!)
clamp_screw_y    = 34.0;  // Szorítócsavar tengely Y pozíciója

// Középső támasztófül szélessége
center_hook_w     = 10.0;
center_hook_depth = 62.0;

// Fecskefarok (dovetail) paraméterek — minden modulnál azonos
dt_y_start   = 4.0;   // Elülső vak ütköző (garantáltan egy síkban az eleje!)
dt_len       = 52.0;  // Fecskefarok hossza Y mentén (4..56 mm)
dt_z_center  = -19.0; // Függőleges közepe (pont a bilincs alsó pofájában: -28..-10)
dt_neck      = 8.4;   // Keskeny nyak Z irányban
dt_depth     = 2.6;   // Kiállás X irányban
dt_angle     = 60.0;  // Fecskefarok dőlésszöge (30° a függőlegestől -> támaszmentes!)
dt_flare     = dt_depth / tan(dt_angle);
dt_head      = dt_neck + 2 * dt_flare; // ~11.4 mm

// Szorítócsavar (durva 45°-os trapézmenet — 0.4 mm PLA-hoz optimalizálva)
screw_od       = 14.0; // Külső átmérő [mm]
screw_pitch    = 3.0;  // Menetemelkedés [mm]
screw_t_depth  = 1.25; // Menetmélység [mm]
screw_r_major  = screw_od / 2;
screw_r_minor  = screw_r_major - screw_t_depth;
screw_shaft_l  = 25.0; // Menetes szár hossza [mm]
screw_knob_d   = 23.0; // Recézett fej átmérője [mm]
screw_knob_h   = 6.8;  // Lapos fej magassága [mm]

// Védőtalp (csavar tetejére pattintható, elforduló talp)
pad_d          = 22.0; // Talp átmérője [mm]
pad_h          = 5.0;  // Talp magassága [mm]
pad_post_d     = 6.2;  // Csap átmérője a csavar végén [mm]
pad_ball_d     = 7.2;  // Pattintó perem átmérője [mm]
pad_post_h     = 4.2;  // Csap magassága [mm]

// Származtatott rekesz külső szélességek
function bay_outer_w(inner_w) = bay_wall_left + inner_w + bay_wall_right;

// ============================================================================
// SEGÉDMODULOK / HELPER MODULES
// ============================================================================

// Lekerekített 2D téglalap
module rounded_rect_2d(w, h, r) {
    rr = min(r, min(w, h) / 2 - 0.01);
    offset(r = rr) offset(r = -rr) square([w, h]);
}

// Lekerekített 2D sáv (pill / stadium) két pont között
module stadium_2d(w, l) {
    r = min(w, l) / 2;
    hull() {
        translate([r, r]) circle(r = r);
        translate([w - r, r]) circle(r = r);
        translate([r, l - r]) circle(r = r);
        translate([w - r, l - r]) circle(r = r);
    }
}

// ----------------------------------------------------------------------------
// Fecskefarok profil (X-Z síkban 2D-ben, majd Y irányban extrudálva)
// Lokális koordináta: X=0 a csatlakozó fal síkja, +X felé nyúlik ki (apa)
// ----------------------------------------------------------------------------
module dovetail_male(len = dt_len, taper_end = 0.0) {
    // Alap prizma X=0-tól +dt_depth-ig, enyhe 0.25 mm-es beágyazással -X felé
    // Első 1.2 mm (hátsó belépő él, y=len-nél) letörve a könnyű becsúsztatáshoz
    cham = 1.2;
    translate([0, dt_y_start, dt_z_center])
    union() {
        // Fő szakasz
        rotate([90, 0, 0])
        translate([0, 0, -(len - cham)])
        linear_extrude(height = len - cham)
        polygon([
            [-0.4,          -dt_neck / 2],
            [dt_depth,      -dt_head / 2],
            [dt_depth,       dt_head / 2],
            [-0.4,           dt_neck / 2]
        ]);
        // Hátsó bevezető letörés (y = len - cham .. len)
        hull() {
            translate([0, len - cham, 0])
            rotate([90, 0, 0])
            linear_extrude(height = 0.05)
            polygon([
                [-0.4,          -dt_neck / 2],
                [dt_depth,      -dt_head / 2],
                [dt_depth,       dt_head / 2],
                [-0.4,           dt_neck / 2]
            ]);
            translate([0, len, 0])
            rotate([90, 0, 0])
            linear_extrude(height = 0.05)
            polygon([
                [-0.4,               -(dt_neck / 2 - 0.5)],
                [dt_depth - 0.5,     -(dt_head / 2 - 0.8)],
                [dt_depth - 0.5,      (dt_head / 2 - 0.8)],
                [-0.4,                (dt_neck / 2 - 0.5)]
            ]);
        }
    }
}

// Anya fecskefarok horony (X=0 falba vágva +X irányba, hátulról nyitott)
// print_bed_roof=true esetén a horony fenekén 45°-os csúcsot hagy (hídmentes oldalra fektetett nyomtatáshoz)
module dovetail_female_cut(len = dt_len, print_bed_roof = false) {
    c = dovetail_clear;
    z_off = c / sin(dt_angle); // merőleges hézag átváltása Z irányba
    depth_cut = dt_depth + c + 0.18;
    neck_c = dt_neck + 2 * z_off;
    head_c = dt_head + 2 * z_off;
    cham_in = 1.6;
    back_extra = 40.0; // biztosan átvágja a hátsó nyitott végét

    translate([0, dt_y_start - 0.2, dt_z_center])
    union() {
        // Fő horony (Y = -0.2 .. len + 0.2 + back_extra)
        rotate([-90, 0, 0])
        linear_extrude(height = len + 0.2 + back_extra)
        if (print_bed_roof) {
            // 45°-os hídmentes tető a horony mélyén (X=+depth_cut felé)
            roof_h = min(1.4, head_c / 4);
            polygon([
                [-0.5,                -neck_c / 2],
                [depth_cut,           -head_c / 2],
                [depth_cut + roof_h,  -(head_c / 2 - roof_h)],
                [depth_cut + roof_h,   (head_c / 2 - roof_h)],
                [depth_cut,            head_c / 2],
                [-0.5,                 neck_c / 2]
            ]);
        } else {
            polygon([
                [-0.5,      -neck_c / 2],
                [depth_cut, -head_c / 2],
                [depth_cut,  head_c / 2],
                [-0.5,       neck_c / 2]
            ]);
        }

        // Hátsó tölcséres bevezető (könnyű összecsúsztatáshoz)
        translate([0, len - cham_in, 0])
        hull() {
            rotate([-90, 0, 0])
            linear_extrude(height = 0.05)
            polygon([
                [-0.5,      -neck_c / 2],
                [depth_cut, -head_c / 2],
                [depth_cut,  head_c / 2],
                [-0.5,       neck_c / 2]
            ]);
            translate([0, cham_in + 0.4, 0])
            rotate([-90, 0, 0])
            linear_extrude(height = 0.05)
            polygon([
                [-0.5,            -(neck_c / 2 + 0.7)],
                [depth_cut + 0.4, -(head_c / 2 + 0.7)],
                [depth_cut + 0.4,  (head_c / 2 + 0.7)],
                [-0.5,             (neck_c / 2 + 0.7)]
            ]);
        }
    }
}

// ----------------------------------------------------------------------------
// 3D nyomtatható 45°-os trapézmenet (tiszta, vízzáró polyhedron, könyvtár nélkül)
// ----------------------------------------------------------------------------
module helical_thread(r_minor, r_major, pitch, height, crest_flat = 0.30, steps_per_rev = 36) {
    // Egy menetemelkedésen belüli fogprofil ellenőrzése:
    // r_base kicsit beljebb nyúlik a magba (0.18 mm), hogy garantáltan egybeolvadjon vele
    r_base = r_minor - 0.18;
    flank_z = (r_major - r_base); // 45°-os oldalprofil (dr == dz)
    tooth_base_z = 2 * flank_z + crest_flat;
    // Biztonsági korlát: szomszédos menetek soha ne érjenek össze (manifold garancia!)
    eff_flank = (tooth_base_z >= pitch - 0.08) ? (pitch - 0.08 - crest_flat) / 2 : flank_z;

    turns = (height + pitch * 2) / pitch;
    total_steps = ceil(turns * steps_per_rev);
    z_start = -pitch;

    // 4 pont minden szöglépésnél: [p0(base_bot), p1(crest_bot), p2(crest_top), p3(base_top)]
    pts = [
        for (i = [0 : total_steps])
            let(
                ang = i * (360 / steps_per_rev),
                zb  = z_start + (i / steps_per_rev) * pitch,
                ca  = cos(ang),
                sa  = sin(ang)
            )
            each [
                [r_base  * ca, r_base  * sa, zb],
                [r_major * ca, r_major * sa, zb + eff_flank],
                [r_major * ca, r_major * sa, zb + eff_flank + crest_flat],
                [r_base  * ca, r_base  * sa, zb + 2 * eff_flank + crest_flat]
            ]
    ];

    // Oldallapok (kifelé mutató normálvektorokkal, CCW külső nézetből)
    side_faces = [
        for (i = [0 : total_steps - 1])
            let(a = i * 4, b = (i + 1) * 4)
            each [
                // Alsó ferde oldal (0 -> 1)
                [a + 0, a + 1, b + 1], [a + 0, b + 1, b + 0],
                // Külső lap (1 -> 2)
                [a + 1, a + 2, b + 2], [a + 1, b + 2, b + 1],
                // Felső ferde oldal (2 -> 3)
                [a + 2, a + 3, b + 3], [a + 2, b + 3, b + 2],
                // Belső mag felőli lap (3 -> 0)
                [a + 3, a + 0, b + 0], [a + 3, b + 0, b + 3]
            ]
    ];

    end_i = total_steps * 4;
    cap_faces = [
        // Kezdő zárólap (i = 0)
        [0, 3, 2], [0, 2, 1],
        // Vég zárólap (i = total_steps)
        [end_i + 0, end_i + 1, end_i + 2], [end_i + 0, end_i + 2, end_i + 3]
    ];

    intersection() {
        union() {
            cylinder(r = r_minor + 0.05, h = height, $fn = steps_per_rev);
            polyhedron(points = pts, faces = concat(side_faces, cap_faces), convexity = 10);
        }
        // Tiszta vágás [0 .. height] közé, alul-felül 45°-os bevezető letöréssel
        union() {
            // Alsó letörés
            cylinder(r1 = r_minor - 0.1, r2 = r_major + 0.5, h = r_major - r_minor + 0.6, $fn = steps_per_rev);
            // Középső henger
            translate([0, 0, r_major - r_minor + 0.5])
            cylinder(r = r_major + 0.5, h = max(0.1, height - 2 * (r_major - r_minor + 0.5)), $fn = steps_per_rev);
            // Felső letörés
            translate([0, 0, height - (r_major - r_minor + 0.6)])
            cylinder(r1 = r_major + 0.5, r2 = r_minor - 0.1, h = r_major - r_minor + 0.6, $fn = steps_per_rev);
        }
    }
}

// Belső (anya) menetes furat kivágó (opcionális 45°-os cseppalakú tetővel vízszintes nyomtatáshoz)
// teardrop_dir: +1 (+X felé néz a nyomtatási csúcs), -1 (-X felé), 0 (függőleges nyomtatás)
module internal_thread_cut(height, teardrop_dir = 0) {
    r_min_c = screw_r_minor + thread_clear;
    r_maj_c = screw_r_major + thread_clear;
    union() {
        // Kicsit túllógó menetes kivágás
        translate([0, 0, -1.0])
        helical_thread(
            r_minor = r_min_c,
            r_major = r_maj_c,
            pitch = screw_pitch,
            height = height + 2.0,
            crest_flat = 0.45,
            steps_per_rev = 36
        );
        // Alul-felül tölcséres bevezető kúpok a csavar könnyű bekapásához
        translate([0, 0, -0.1])
        cylinder(r1 = r_maj_c + 0.8, r2 = r_min_c, h = 1.6, $fn = 36);
        translate([0, 0, height - 1.5])
        cylinder(r1 = r_min_c, r2 = r_maj_c + 0.8, h = 1.6, $fn = 36);

        // Vízszintes furat tetejének 45°-os csepp-könnyítése (támaszmentes PLA nyomtatáshoz)
        if (teardrop_dir != 0) {
            translate([0, 0, -0.5])
            linear_extrude(height = height + 1.0)
            hull() {
                circle(r = r_min_c * 0.72, $fn = 24);
                translate([teardrop_dir * (r_maj_c * 1.12), 0])
                circle(r = 0.6, $fn = 12);
            }
        }
    }
}

// ============================================================================
// 1. SZORÍTÓBILINCS MODULOK (Bal és Jobb)
// ============================================================================
// Világkoordinátában: X = [0 .. clamp_w], Y = [-clamp_spine_thick .. clamp_top_depth],
// Z = [clamp_jaw_bot_z .. shelf_thickness + top_pad_gap + clamp_top_thick]
module clamp_body_2d() {
    z_top_in  = shelf_thickness + top_pad_gap;
    z_top_out = z_top_in + clamp_top_thick;
    offset(r = 0.01) offset(r = -0.01)
    union() {
        // Felső szár (4 mm vékony, polc teteje sík marad!)
        translate([-clamp_spine_thick, z_top_in])
        rounded_rect_2d(clamp_spine_thick + clamp_top_depth, clamp_top_thick, 1.4);

        // Elülső függőleges gerinc
        translate([-clamp_spine_thick, clamp_jaw_bot_z])
        rounded_rect_2d(clamp_spine_thick, z_top_out - clamp_jaw_bot_z, 2.2);

        // Alsó pofa (18 mm vastag menetes test)
        translate([-clamp_spine_thick, clamp_jaw_bot_z])
        rounded_rect_2d(clamp_spine_thick + clamp_jaw_depth, clamp_jaw_top_z - clamp_jaw_bot_z, 2.2);

        // Belső merevítő borda/ív az alsó sarokban (nem ütközik a polccal, mert Z < -10!)
        translate([-0.5, clamp_jaw_top_z - 0.5])
        polygon([
            [0, 0],
            [5.5, 0],
            [0, 5.5]
        ]);

        // Külső sarkok kitöltése, hogy ne legyen bemetszés a gerinc és szárak között
        translate([-clamp_spine_thick + 2.2, z_top_in - 2.2])
        square([clamp_spine_thick - 2.2, 4.4]);
        translate([-clamp_spine_thick + 2.2, clamp_jaw_top_z - 2.2])
        square([clamp_spine_thick - 2.2, 4.4]);
    }
}

module clamp_module(side = "left") {
    is_left = (side == "left");
    // Jobb bilincsnél a csavar +1.5 mm-rel kifelé tolva, hogy a bal oldali anya fecskefarok mellett >5 mm fal maradjon
    screw_x = is_left ? (clamp_w / 2) : (clamp_w / 2 + 1.5);
    jaw_h = clamp_jaw_top_z - clamp_jaw_bot_z;

    difference() {
        union() {
            // Alap C-test extrudálása X mentén [0 .. clamp_w]
            rotate([0, 90, 0])
            rotate([0, 0, 90])
            linear_extrude(height = clamp_w, convexity = 6)
            clamp_body_2d();

            // Bal bilincsnél APA fecskefarok a +X oldalon
            if (is_left) {
                translate([clamp_w, 0, 0])
                dovetail_male();
            }
        }

        // Jobb bilincsnél ANYA fecskefarok horony a -X (X=0) oldalon
        if (!is_left) {
            dovetail_female_cut(print_bed_roof = false);
        }

        // Belső menet az alsó pofán át (függőleges Z irányban)
        // Oldalra fektetett nyomtatáskor: bal bilincs -X-en fekszik (+X a csúcs), jobb +X-en fekszik (-X a csúcs)
        translate([screw_x, clamp_screw_y, clamp_jaw_bot_z])
        internal_thread_cut(height = jaw_h, teardrop_dir = is_left ? 1 : -1);
    }
}

// ============================================================================
// 2. KÖZÉPSŐ TÁMASZTÓFÜL (10 mm vékony C-kampó, kétoldali fecskefarokkal)
// ============================================================================
module center_hook_2d() {
    z_top_in  = shelf_thickness + top_pad_gap;
    z_top_out = z_top_in + clamp_top_thick;
    offset(r = 0.01) offset(r = -0.01)
    union() {
        // Felső 4 mm-es támasztó szár
        translate([-clamp_spine_thick, z_top_in])
        rounded_rect_2d(clamp_spine_thick + clamp_top_depth, clamp_top_thick, 1.4);

        // Elülső gerinc (teljes magasság a rekeszek aljáig, -bay_outer_h)
        translate([-clamp_spine_thick, -bay_outer_h])
        rounded_rect_2d(clamp_spine_thick, z_top_out + bay_outer_h, 2.0);

        // Alsó fecskefarkas tartótest (Z = -bay_outer_h .. 0, Y = 0 .. center_hook_depth)
        translate([-clamp_spine_thick + 1.0, -bay_outer_h])
        rounded_rect_2d(clamp_spine_thick - 1.0 + center_hook_depth, bay_outer_h, 2.0);

        // Sarok-kitöltés a felső szár és a gerinc találkozásánál (ne maradjon bemetszés!)
        translate([-clamp_spine_thick + 2.0, z_top_in - 2.0])
        square([clamp_spine_thick - 2.0, 4.0]);
        translate([-clamp_spine_thick + 2.0, -2.0])
        square([clamp_spine_thick - 2.0, 4.0]);
    }
}

module center_hook() {
    difference() {
        union() {
            rotate([0, 90, 0])
            rotate([0, 0, 90])
            linear_extrude(height = center_hook_w, convexity = 6)
            center_hook_2d();

            // APA fecskefarok a +X oldalon
            translate([center_hook_w, 0, 0])
            dovetail_male();
        }
        // ANYA fecskefarok a -X oldalon (oldalra fektetett nyomtatáshoz 45°-os hídmentes tetővel!)
        dovetail_female_cut(print_bed_roof = true);
    }
}

// ============================================================================
// 3. SZORÍTÓCSAVAR ÉS PATTINTHATÓ VÉDŐTALP (2-2 db szükséges)
// ============================================================================
// Nyomtatási orientációban készül: lapos feje a Z=0 síkon fekszik, menet felfelé (+Z)
module clamp_screw() {
    knurl_n = 12;
    union() {
        // Recézett, ergonomikus lapos fej + alul pénzérme horony
        difference() {
            union() {
                // Alap henger alul-felül letöréssel
                cylinder(r1 = screw_knob_d / 2 - 1.0, r2 = screw_knob_d / 2, h = 1.0, $fn = 48);
                translate([0, 0, 1.0])
                cylinder(r = screw_knob_d / 2, h = screw_knob_h - 2.0, $fn = 48);
                translate([0, 0, screw_knob_h - 1.0])
                cylinder(r1 = screw_knob_d / 2, r2 = screw_knob_d / 2 - 1.0, h = 1.0, $fn = 48);
            }
            // 12 db ujjbarát hullámos bemarás a peremen
            for (i = [0 : knurl_n - 1]) {
                rotate([0, 0, i * 360 / knurl_n])
                translate([screw_knob_d / 2 + 1.1, 0, -0.5])
                cylinder(r = 2.0, h = screw_knob_h + 1.0, $fn = 16);
            }
            // Pénzérme / lapos csavarhúzó horony alul
            translate([-(screw_knob_d - 7) / 2, -1.3, -0.1])
            cube([screw_knob_d - 7, 2.6, 2.5]);
        }

        // Kis váll a fej felett
        translate([0, 0, screw_knob_h - eps])
        cylinder(r1 = screw_r_major + 1.2, r2 = screw_r_minor, h = 1.2, $fn = 36);

        // Menetes szár
        translate([0, 0, screw_knob_h + 0.8])
        helical_thread(
            r_minor = screw_r_minor,
            r_major = screw_r_major,
            pitch = screw_pitch,
            height = screw_shaft_l - 0.8,
            crest_flat = 0.30,
            steps_per_rev = 36
        );

        // Felső pattintó gömbcsap a védőtalp rögzítéséhez (szabadon elfordul!)
        z_tip = screw_knob_h + screw_shaft_l;
        translate([0, 0, z_tip - 0.3])
        union() {
            // Nyak
            cylinder(d = pad_post_d, h = 2.0, $fn = 32);
            // Bővülő pattintó gallér (45° alul-felül -> támaszmentes!)
            translate([0, 0, 1.8])
            cylinder(d1 = pad_post_d, d2 = pad_ball_d, h = 0.8, $fn = 32);
            translate([0, 0, 2.6])
            cylinder(d = pad_ball_d, h = 0.6, $fn = 32);
            translate([0, 0, 3.2])
            cylinder(d1 = pad_ball_d, d2 = pad_post_d - 0.6, h = 1.0, $fn = 32);
        }
    }
}

// Védőtalp (a polc aljával érintkező sík oldala fekszik a Z=0 tárgyasztalon!)
module clamp_pad() {
    c = pad_snap_clear;
    outer_ring_d = pad_ball_d + 2 * c + 4.4;
    difference() {
        union() {
            // Széles védőtányér (alul 0.8 mm letörés)
            cylinder(d1 = pad_d - 1.2, d2 = pad_d, h = 0.8, $fn = 48);
            translate([0, 0, 0.8])
            cylinder(d = pad_d, h = 2.4, $fn = 48);
            // Pattintó hüvely felfelé
            translate([0, 0, 2.8])
            cylinder(d1 = outer_ring_d + 1.0, d2 = outer_ring_d, h = pad_h - 2.8, $fn = 36);
        }

        // Belső pattintó üreg a csavar gömbcsapjának
        translate([0, 0, 1.4])
        union() {
            // Belső tágabb kamra a pattintó gallérnak
            cylinder(d = pad_ball_d + 2 * c + 0.2, h = 1.7, $fn = 32);
            // Szűkítő nyak (ez pattan át a galléron)
            translate([0, 0, 1.7])
            cylinder(d1 = pad_ball_d + 2 * c + 0.2, d2 = pad_post_d + 2 * c + 0.25, h = 0.8, $fn = 32);
            translate([0, 0, 2.5])
            cylinder(d = pad_post_d + 2 * c + 0.25, h = 0.8, $fn = 32);
            // Bevezető kúp a könnyű rápattintáshoz
            translate([0, 0, 3.1])
            cylinder(d1 = pad_post_d + 2 * c + 0.25, d2 = pad_ball_d + 2 * c + 1.0, h = 1.2, $fn = 32);
        }

        // 4 rugalmas bevágás a hüvelyen (PLA-ban könnyen, törés nélkül rápattan!)
        for (a = [0, 90]) {
            rotate([0, 0, a])
            translate([-(outer_ring_d + 2) / 2, -0.7, 2.5])
            cube([outer_ring_d + 2, 1.4, pad_h]);
        }

        // Sekély 0.4 mm-es süllyesztés a tányér polc felőli oldalán (opcionális csúszásgátló matricának)
        translate([0, 0, -0.1])
        cylinder(d = pad_d - 3.6, h = 0.5, $fn = 48);
    }
}

// ============================================================================
// 4. TÁVIRÁNYÍTÓ REKESZ MODUL (Nyitott tetejű U-csatorna, 1.5° lejtés, felirat)
// ============================================================================
// Világkoordinátában: X = [0 .. outer_w], Y = [0 .. inner_d + bay_back_wall],
// Z = [-bay_outer_h .. 0]
module remote_bay(inner_w, inner_d, label_text) {
    outer_w = bay_outer_w(inner_w);
    outer_d = inner_d + bay_back_wall;
    slope_drop = inner_d * tan(tilt_angle);

    // Elülső padló teteje Z = -bay_inner_h, hátsó padló teteje Z = -bay_inner_h - slope_drop
    // Külső alja egységesen Z = -bay_outer_h minden rekesznél!
    difference() {
        union() {
            // Alap tömb (külső befoglaló)
            translate([0, 0, -bay_outer_h])
            cube([outer_w, outer_d, bay_outer_h]);

            // APA fecskefarok a +X oldalon
            translate([outer_w, 0, 0])
            dovetail_male();
        }

        // 1. Belső U-csatorna kivágása (1.5° hátrafelé lejtő padlóval!)
        translate([bay_wall_left, -1.0, 0])
        rotate([0, 90, 0])
        rotate([0, 0, 90])
        linear_extrude(height = inner_w)
        polygon([
            [-1.0,       -bay_inner_h],
            [inner_d,    -bay_inner_h - slope_drop],
            [inner_d,     2.0],
            [-1.0,        2.0]
        ]);

        // 2. Elülső bevezető letörés a belső oldalfalakon és padlón (könnyű becsúsztatás)
        translate([bay_wall_left, 0, -bay_inner_h])
        rotate([0, 0, 45])
        translate([-1.4, -1.4, -1])
        cube([2.8, 2.8, bay_inner_h + 3]);

        translate([bay_wall_left + inner_w, 0, -bay_inner_h])
        rotate([0, 0, 45])
        translate([-1.4, -1.4, -1])
        cube([2.8, 2.8, bay_inner_h + 3]);

        // Felső elülső él letörése a padló elején (Z = -bay_inner_h, Y = 0)
        translate([bay_wall_left - 0.5, 0, -bay_inner_h])
        rotate([45, 0, 0])
        translate([0, -1.0, -1.0])
        cube([inner_w + 1.0, 2.0, 2.0]);

        // 3. ANYA fecskefarok horony a -X (X=0) oldalon
        dovetail_female_cut(print_bed_roof = false);

        // 4. Elülső alsó ujjkivágás (a 7 mm-es felirat-sáv MÖGÖTT, kényelmes megfogáshoz)
        finger_w = min(inner_w - 10.0, 30.0);
        finger_l = 22.0;
        translate([bay_wall_left + (inner_w - finger_w) / 2, 7.5, -bay_outer_h - 1.0])
        linear_extrude(height = bay_floor_front + 6.0)
        stadium_2d(finger_w, finger_l);

        // 5. Könnyített, áttört alj (ovális nyílások: kevesebb PLA, nem gyűlik a por)
        slot_w = inner_w - 12.0;
        slot_start_y = 37.0;
        slot_end_y = inner_d - 11.0;
        avail_l = slot_end_y - slot_start_y;
        n_slots = (avail_l >= 75) ? 3 : 2;
        rib_w = 7.5;
        slot_l = (avail_l - (n_slots - 1) * rib_w) / n_slots;

        if (slot_w >= 14 && slot_l >= 14) {
            for (k = [0 : n_slots - 1]) {
                sy = slot_start_y + k * (slot_l + rib_w);
                translate([bay_wall_left + (inner_w - slot_w) / 2, sy, -bay_outer_h - 1.0])
                linear_extrude(height = bay_floor_front + 8.0)
                stadium_2d(slot_w, slot_l);
            }
        }

        // 6. Diszkrét süllyesztett felirat az elülső homloklapon (Y = 0)
        if (len(label_text) > 0) {
            translate([bay_wall_left + inner_w / 2, label_depth - eps, -bay_outer_h + 3.7])
            rotate([90, 0, 0])
            linear_extrude(height = label_depth + 0.5)
            text(
                label_text,
                size = min(label_size, 4.2),
                font = "DejaVu Sans:style=Bold",
                halign = "center",
                valign = "center",
                spacing = 1.08
            );
        }

        // 7. Finom 0.6 mm-es alsó elülső élletörés (nem vág bele a feliratba!)
        translate([-1, 0, -bay_outer_h])
        rotate([45, 0, 0])
        translate([0, -0.5, -0.5])
        cube([outer_w + 2, 1.0, 1.0]);
    }
}

// ============================================================================
// 5. TOLERANCIA TESZT DARAB (15-20 perc alatt nyomtatható illesztés-ellenőrzés!)
// ============================================================================
// Tartalmaz: 1 teljes menetes szeletet a jobb bilincsből (vízszintes menet + anya fecskefarok),
// 1 külön apa fecskefarok próbadarabot, 1 rövid csavart és 1 teljes védőtalpat.
module test_fit_set() {
    // 1) Valódi jobb bilincs alsó pofájának 26 mm-es szelete, pontosan a menetközép körül!
    // print_clamp_right-ban a menetközép Y = clamp_spine_thick + clamp_screw_y = 42 mm
    slice_len = 26.0;
    y_center_clamp = clamp_spine_thick + clamp_screw_y;
    translate([0, 0, 0])
    intersection() {
        translate([0, -(y_center_clamp - slice_len / 2), 0])
        print_clamp_right();
        cube([clamp_jaw_top_z - clamp_jaw_bot_z + 0.5, slice_len, clamp_w + 2]);
    }

    // 2) Különálló apa fecskefarok próbadarab (fekve nyomtatva, pontosan mint a rekeszek!)
    translate([28, 2, 0])
    union() {
        cube([7, 22, 14]);
        translate([7, -dt_y_start, 26.0])
        dovetail_male(len = 22);
    }

    // 3) Rövid próba csavar (14 mm menet + teljes fej + gömbcsap teszt nélkül)
    translate([56, 13, 0])
    intersection() {
        clamp_screw();
        cylinder(d = 30, h = screw_knob_h + 15, $fn = 36);
    }

    // 4) Teljes védőtalp
    translate([88, 13, 0])
    clamp_pad();
}

// ============================================================================
// NYOMTATÁSI ORIENTÁCIÓK (100% támaszmentes, maximális PLA szilárdság!)
// Minden alkatrész pozitív X, Y koordinátákban, pontosan a Z=0 síkon fekszik.
// ============================================================================
clamp_profile_h = (shelf_thickness + top_pad_gap + clamp_top_thick) - clamp_jaw_bot_z;
hook_profile_h  = (shelf_thickness + top_pad_gap + clamp_top_thick) + bay_outer_h;

module print_clamp_left() {
    // Bal külső oldalára (-X) fektetve -> C-ív az XY síkban, apa fecskefarok felfelé (+Z)!
    translate([shelf_thickness + top_pad_gap + clamp_top_thick, clamp_spine_thick, 0])
    rotate([0, -90, 0])
    clamp_module("left");
}

module print_clamp_right() {
    // Jobb külső oldalára (+X) fektetve -> C-ív az XY síkban, anya fecskefarok felfelé (+Z)!
    translate([-clamp_jaw_bot_z, clamp_spine_thick, 0])
    rotate([0, 90, 0])
    translate([-clamp_w, 0, 0])
    clamp_module("right");
}

module print_center_hook() {
    // Bal (-X) oldalára fektetve -> C-ív az XY síkban, hídmentes anya horony alul, apa felfelé!
    translate([shelf_thickness + top_pad_gap + clamp_top_thick, clamp_spine_thick, 0])
    rotate([0, -90, 0])
    center_hook();
}

module print_bay(w, d, lbl) {
    // Sima alsó lapjára fektetve (Z=0 a tárgyasztal) -> hatalmas tapadás, 0 híd, 0 támasz!
    translate([0, 0, bay_outer_h])
    remote_bay(w, d, lbl);
}

// ============================================================================
// ÖSSZESZERELT ELŐNÉZET ÉS NYOMTATÓTÁLCÁK (250x250 mm-re optimalizálva)
// ============================================================================
module full_assembly() {
    gap = 0.15; // kis vizuális illesztési hézag a modulok között
    x0 = 0;
    x1 = x0 + clamp_w + gap;
    x2 = x1 + bay_outer_w(tv_inner_w) + gap;
    x3 = x2 + bay_outer_w(box_inner_w) + gap;
    x4 = x3 + center_hook_w + gap;
    x5 = x4 + bay_outer_w(sound_inner_w) + gap;
    x6 = x5 + bay_outer_w(atv_inner_w) + gap;
    total_w = x6 + clamp_w;

    // 1. Bal bilincs + csavar + védőtalp
    color("#3B4252")
    translate([x0, 0, 0]) clamp_module("left");

    color("#D08770")
    translate([x0 + clamp_w / 2, clamp_screw_y, -pad_h - screw_shaft_l - screw_knob_h])
    clamp_screw();

    color("#88C0D0")
    translate([x0 + clamp_w / 2, clamp_screw_y, 0])
    rotate([180, 0, 0])
    clamp_pad();

    // 2. TV rekesz
    color("#4C566A")
    translate([x1, 0, 0]) remote_bay(tv_inner_w, tv_inner_d, tv_label);

    // 3. BOX rekesz
    color("#5E81AC")
    translate([x2, 0, 0]) remote_bay(box_inner_w, box_inner_d, box_label);

    // 4. Középső támasztófül
    color("#3B4252")
    translate([x3, 0, 0]) center_hook();

    // 5. SOUND rekesz
    color("#4C566A")
    translate([x4, 0, 0]) remote_bay(sound_inner_w, sound_inner_d, sound_label);

    // 6. ATV rekesz
    color("#5E81AC")
    translate([x5, 0, 0]) remote_bay(atv_inner_w, atv_inner_d, atv_label);

    // 7. Jobb bilincs + csavar + védőtalp
    color("#3B4252")
    translate([x6, 0, 0]) clamp_module("right");

    color("#D08770")
    translate([x6 + clamp_w / 2 + 1.5, clamp_screw_y, -pad_h - screw_shaft_l - screw_knob_h])
    clamp_screw();

    color("#88C0D0")
    translate([x6 + clamp_w / 2 + 1.5, clamp_screw_y, 0])
    rotate([180, 0, 0])
    clamp_pad();

    // Opcionális szellemkép: 30 mm-es polc
    if (show_shelf_ghost) {
        %color("#D8B888", 0.35)
        translate([-25, 0, 0])
        cube([total_w + 50, 220, shelf_thickness]);
    }

    // Opcionális szellemkép: 4 távirányító a helyén (~18 mm kilógással elöl)
    if (show_remotes_ghost) {
        // TV (38.6 x 15.7 x 163.6)
        %color("#222222", 0.70)
        translate([x1 + bay_wall_left + (tv_inner_w - 38.6)/2, tv_inner_d - 163.6, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([38.6, 163.6, 15.7]);

        // BOX (~46 x 20 x 182)
        %color("#1A1A1A", 0.70)
        translate([x2 + bay_wall_left + (box_inner_w - 46)/2, box_inner_d - 182, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([46, 182, 20]);

        // SOUND (~40 x 17 x 170)
        %color("#2B2B2B", 0.70)
        translate([x4 + bay_wall_left + (sound_inner_w - 40)/2, sound_inner_d - 170, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([40, 170, 17]);

        // ATV (35 x 9.25 x 136)
        %color("#CCCCCC", 0.85)
        translate([x5 + bay_wall_left + (atv_inner_w - 35)/2, atv_inner_d - 136, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([35, 136, 9.25]);
    }
}

// 1. nyomtatótálca (~218 x 135 mm): bal/jobb bilincs + középső fül + 2 csavar + 2 védőtalp
module plate_clamps() {
    translate([0, 0, 0])       print_clamp_left();
    translate([74, 0, 0])      print_clamp_right();
    translate([148, 0, 0])     print_center_hook();
    translate([20, 108, 0])    clamp_screw();
    translate([55, 108, 0])    clamp_screw();
    translate([92, 108, 0])    clamp_pad();
    translate([126, 108, 0])   clamp_pad();
}

// 2. nyomtatótálca (~236 x 166 mm): mind a 4 rekesz egymás mellett!
module plate_bays() {
    sp = 7.5;
    b1 = bay_outer_w(tv_inner_w);
    b2 = bay_outer_w(box_inner_w);
    b3 = bay_outer_w(sound_inner_w);
    translate([0, 0, 0])                         print_bay(tv_inner_w, tv_inner_d, tv_label);
    translate([b1 + sp, 0, 0])                   print_bay(box_inner_w, box_inner_d, box_label);
    translate([b1 + b2 + 2*sp, 0, 0])            print_bay(sound_inner_w, sound_inner_d, sound_label);
    translate([b1 + b2 + b3 + 3*sp, 0, 0])       print_bay(atv_inner_w, atv_inner_d, atv_label);
}

// ============================================================================
// BELÉPÉSI PONT / DISPATCH
// ============================================================================
if (part == "assembly")          full_assembly();
else if (part == "clamp_left")   print_clamp_left();
else if (part == "clamp_right")  print_clamp_right();
else if (part == "clamp_screw")  clamp_screw();
else if (part == "clamp_pad")    clamp_pad();
else if (part == "center_hook")  print_center_hook();
else if (part == "bay_tv")       print_bay(tv_inner_w, tv_inner_d, tv_label);
else if (part == "bay_box")      print_bay(box_inner_w, box_inner_d, box_label);
else if (part == "bay_sound")    print_bay(sound_inner_w, sound_inner_d, sound_label);
else if (part == "bay_atv")      print_bay(atv_inner_w, atv_inner_d, atv_label);
else if (part == "test_fit")     test_fit_set();
else if (part == "plate_clamps") plate_clamps();
else if (part == "plate_bays")   plate_bays();
else echo("ISMERETLEN ALKATRÉSZ:", part);
