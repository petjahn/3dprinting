// ============================================================================
// Moduláris, polc alá csíptethető 4-es távirányító tartó (v2 — 100% támaszmentes!)
// (Under-Shelf Modular Clip-On 4-Remote Holder for 30 mm Shelf)
// ============================================================================
// Tervezve: PLA / PLA+, 0.4 mm fúvóka, 100% támaszmentes (support-free) nyomtatás
// - Dupla függőleges fecskefarok (0 lebegő rész, 0 híd, max. 45° túlnyúlás!)
// - 48°-os önfenntartó trapézmenet (támasz nélkül, tisztán nyomtatható!)
// - Kompatibilis OpenSCAD Customizer-rel — minden fő méret itt alul módosítható.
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
bay_wall_left = 5.0; // [4.4:0.2:7]

// Jobb oldalfal vastagsága (apa fecskefarokhoz) [mm]
bay_wall_right = 2.8; // [2.2:0.2:4.5]

// Hátsó ütközőfal vastagsága [mm]
bay_back_wall = 3.2; // [2.4:0.2:5]

// Elülső süllyesztett felirat mélysége [mm]
label_depth = 0.6; // [0.4:0.1:1.0]

// Felirat betűmérete [mm]
label_size = 4.2; // [3.5:0.2:5.2]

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
// Fecskefarok oldalsó illesztési hézag [mm] (0.25 szoros, 0.30 kényelmes kézi, 0.35 laza)
dovetail_clear = 0.30; // [0.15:0.02:0.45]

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
clamp_jaw_bot_z  = -29.0; // Alsó pofa alja (19 mm vastag menet + alsó ütközőfal!)
clamp_screw_y    = 33.0;  // Szorítócsavar tengely Y pozíciója (pont a két függőleges fecskefarok között!)

// Középső támasztófül szélessége (12 mm -> 45°-os hídmentes horony + erős mag!)
center_hook_w     = 12.0;
center_hook_depth = 64.0;

// Dupla FÜGGŐLEGES fecskefarok (Z mentén csúszik össze -> 0 lebegő rész, 0 híd!)
dt_y_list   = [14.5, 51.5]; // 2 db fecskefarok: elöl (14.5 mm) és hátul (51.5 mm), csavar 33 mm-nél!
dt_depth    = 2.2;          // Kiállás X irányban [mm]
dt_neck     = 6.4;          // Keskeny nyak Y irányban [mm]
dt_angle    = 60.0;         // Fecskefarok dőlésszöge (30° a függőlegestől)
dt_flare    = dt_depth / tan(dt_angle);
dt_head     = dt_neck + 2 * dt_flare; // ~8.94 mm

// Függőleges Z tartomány a fecskefarokhoz (45°-os alsó-felső rámpákkal!)
// Apa teljes mélységű szakasz: [-24.6 .. -12.4], 45° alsó rámpa [-26.8..-24.6], 45° felső rámpa [-12.4..-10.2]
dt_z_bot_start = -26.8;
dt_z_bot_full  = dt_z_bot_start + dt_depth; // -24.6
dt_z_top_full  = -12.4;
dt_z_top_end   = dt_z_top_full + dt_depth;  // -10.2

// Szorítócsavar (durva 48°-os önfenntartó trapézmenet — 0.4 mm PLA-hoz, 0 támasz!)
screw_od       = 14.0; // Külső átmérő [mm]
screw_pitch    = 3.4;  // Durva 3.4 mm emelkedés -> >48°-os oldalprofil, selymes támaszmentes nyomtatás!
screw_t_depth  = 1.15; // Menetmélység [mm]
screw_r_major  = screw_od / 2;
screw_r_minor  = screw_r_major - screw_t_depth;
screw_shaft_l  = 26.0; // Menetes szár hossza [mm]
screw_knob_d   = 23.0; // Recézett fej átmérője [mm]
screw_knob_h   = 6.8;  // Lapos fej magassága [mm]

// Védőtalp (csavar tetejére pattintható, elforduló talp — teljesen sík alj!)
pad_d          = 22.0; // Talp átmérője [mm]
pad_h          = 5.0;  // Talp magassága [mm]
pad_post_d     = 6.2;  // Csap átmérője a csavar végén [mm]
pad_ball_d     = 7.2;  // Pattintó perem átmérője [mm]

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

// Lekerekített 2D sáv (pill / stadium)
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
// FÜGGŐLEGES (Z-tengelyű) fecskefarok profil (X-Y síkban 2D-ben, Z-ben extrudálva)
// 100% támaszmentes mind fekve (rekeszek), mind oldalra fektetve (bilincsek)!
// tip_clip > 0: az apa külső éles 60°-os sarkainak finom letörése (ne szoruljon be a fúvóka-ívbe!)
// ----------------------------------------------------------------------------
module v_dovetail_2d(depth, neck, head, embed = 0.4, roof_peak = false, tip_clip = 0.0) {
    if (roof_peak) {
        // Teljes 45°-os csúcsos tető (hídmentes oldalra fektetett center_hook nyomtatáshoz!)
        roof_h = head / 2;
        polygon([
            [-embed,         -neck / 2],
            [depth,          -head / 2],
            [depth + roof_h,  0],
            [depth,           head / 2],
            [-embed,          neck / 2]
        ]);
    } else if (tip_clip > 0) {
        dy_clip = tip_clip / tan(dt_angle);
        polygon([
            [-embed,            -neck / 2],
            [depth - tip_clip,  -(head / 2 - dy_clip)],
            [depth,             -(head / 2 - dy_clip - tip_clip)],
            [depth,              (head / 2 - dy_clip - tip_clip)],
            [depth - tip_clip,   (head / 2 - dy_clip)],
            [-embed,             neck / 2]
        ]);
    } else {
        polygon([
            [-embed, -neck / 2],
            [depth,  -head / 2],
            [depth,   head / 2],
            [-embed,  neck / 2]
        ]);
    }
}

// Egy db APA függőleges fecskefarok a +X falon (X=0 falról +X felé), 45°-os alsó/felső rámpával!
module v_dovetail_male_one() {
    // 1) Fő hasáb Z = dt_z_bot_start .. dt_z_top_end, megvágva alsó/felső 45°-os síkkal!
    intersection() {
        translate([0, 0, dt_z_bot_start])
        linear_extrude(height = dt_z_top_end - dt_z_bot_start, convexity = 4)
        v_dovetail_2d(dt_depth, dt_neck, dt_head, embed = 0.5, roof_peak = false, tip_clip = 0.25);

        // X-Z profilú 45°-os alsó-felső rámpa (X=0 -> Z=[dt_z_bot_start..dt_z_top_end],
        // X=dt_depth -> Z=[dt_z_bot_full..dt_z_top_full])
        rotate([90, 0, 0])
        translate([0, 0, -(dt_head + 4) / 2])
        linear_extrude(height = dt_head + 4)
        polygon([
            [-1.0,          dt_z_bot_start - 1.0],
            [0.0,           dt_z_bot_start],
            [dt_depth + 0.5, dt_z_bot_start + dt_depth + 0.5],
            [dt_depth + 0.5, dt_z_top_end - dt_depth - 0.5],
            [0.0,           dt_z_top_end],
            [-1.0,          dt_z_top_end + 1.0]
        ]);
    }
}

// Dupla APA fecskefarok pár a +X oldalon (Y = 14.5 és 51.5 mm)
module v_dovetail_male_pair() {
    for (yp = dt_y_list) {
        translate([0, yp, 0])
        v_dovetail_male_one();
    }
}

// Egy db ANYA függőleges fecskefarok horony a -X (X=0) falba vágva +X irányba.
// open_end = "bottom": alul nyitott (rekeszeknél -> felül 45°-os zárt ütköző, a rekesz nem eshet le!)
// open_end = "top":    felül nyitott (jobb bilincsnél és középső fülnél -> alul zárt 45°-os ütköző!)
// print_bed_roof = true: 45°-os háromszög tető a horony mélyén (center_hook hídmentes nyomtatásához!)
module v_dovetail_female_one(open_end = "bottom", print_bed_roof = false) {
    c = dovetail_clear;
    y_off = c / sin(dt_angle);
    depth_c = dt_depth + c + 0.18;
    neck_c  = dt_neck + 2 * y_off;
    head_c  = dt_head + 2 * y_off;
    z_clear = 0.28;

    z_min = (open_end == "bottom") ? (-bay_outer_h - 2.0) : (dt_z_bot_start - z_clear);
    z_max = (open_end == "top")    ? 2.0                  : (dt_z_top_end + z_clear);

    union() {
        // Fő horony: zárt vég 45°-os síkkal vágva (0 híd, 0 lebegő rész, pontos 45°-os felfekvés!)
        intersection() {
            translate([0, 0, z_min])
            linear_extrude(height = z_max - z_min, convexity = 4)
            v_dovetail_2d(depth_c, neck_c, head_c, embed = 0.6, roof_peak = print_bed_roof);

            rotate([90, 0, 0])
            translate([0, 0, -(head_c + 4) / 2])
            linear_extrude(height = head_c + 4)
            if (open_end == "bottom") {
                // Felül zárt 45°-os tető: X=0-nál z_max, +X felé 45°-kal lejt!
                polygon([
                    [-1.0, z_min - 1.0],
                    [depth_c + head_c + 2, z_min - 1.0],
                    [depth_c + head_c + 2, z_max - (depth_c + head_c + 2)],
                    [0.0,  z_max],
                    [-1.0, z_max + 1.0]
                ]);
            } else {
                // Alul zárt 45°-os talp: X=0-nál z_min, +X felé 45°-kal emelkedik!
                polygon([
                    [-1.0, z_min - 1.0],
                    [0.0,  z_min],
                    [depth_c + head_c + 2, z_min + (depth_c + head_c + 2)],
                    [depth_c + head_c + 2, z_max + 1.0],
                    [-1.0, z_max + 1.0]
                ]);
            }
        }

        // 0.6 mm-es 45°-os bevezető tölcsér az alsó nyílásnál (első réteg / elephant's foot ellen!)
        if (open_end == "bottom") {
            cham = 0.6;
            hull() {
                translate([0, 0, -bay_outer_h - 0.1])
                linear_extrude(height = 0.12)
                v_dovetail_2d(depth_c + cham, neck_c + 2 * cham, head_c + 2 * cham, embed = 0.6);

                translate([0, 0, -bay_outer_h + cham])
                linear_extrude(height = 0.05)
                v_dovetail_2d(depth_c, neck_c, head_c, embed = 0.6);
            }
        }
    }
}

// Dupla ANYA fecskefarok pár a -X (X=0) oldalon
module v_dovetail_female_pair(open_end = "bottom", print_bed_roof = false) {
    for (yp = dt_y_list) {
        translate([0, yp, 0])
        v_dovetail_female_one(open_end = open_end, print_bed_roof = print_bed_roof);
    }
}

// ----------------------------------------------------------------------------
// 3D nyomtatható >48°-os önfenntartó trapézmenet (tiszta, vízzáró polyhedron!)
// ----------------------------------------------------------------------------
module helical_thread(r_minor, r_major, pitch, height, crest_flat = 0.30, steps_per_rev = 36) {
    // r_base kicsit beljebb nyúlik a magba (0.15 mm), hogy garantáltan egybeolvadjon vele
    r_base = r_minor - 0.15;
    dr = r_major - r_base;
    // 48.5°-os oldalprofil (dz / dr = tan(48.5°) ≈ 1.13) -> 41.5° a függőlegestől (0 support!)
    flank_z = dr * 1.13;
    tooth_base_z = 2 * flank_z + crest_flat;
    // Biztonsági korlát: szomszédos menetek soha ne érjenek össze (manifold garancia!)
    eff_flank = (tooth_base_z >= pitch - 0.10) ? (pitch - 0.10 - crest_flat) / 2 : flank_z;

    turns = (height + pitch * 2) / pitch;
    total_steps = ceil(turns * steps_per_rev);
    z_start = -pitch;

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

    side_faces = [
        for (i = [0 : total_steps - 1])
            let(a = i * 4, b = (i + 1) * 4)
            each [
                [a + 0, a + 1, b + 1], [a + 0, b + 1, b + 0],
                [a + 1, a + 2, b + 2], [a + 1, b + 2, b + 1],
                [a + 2, a + 3, b + 3], [a + 2, b + 3, b + 2],
                [a + 3, a + 0, b + 0], [a + 3, b + 0, b + 3]
            ]
    ];

    end_i = total_steps * 4;
    cap_faces = [
        [0, 3, 2], [0, 2, 1],
        [end_i + 0, end_i + 1, end_i + 2], [end_i + 0, end_i + 2, end_i + 3]
    ];

    cham_h = (r_major - r_minor + 0.5) * 1.15;
    intersection() {
        union() {
            cylinder(r = r_minor + 0.05, h = height, $fn = steps_per_rev);
            polyhedron(points = pts, faces = concat(side_faces, cap_faces), convexity = 10);
        }
        // Tiszta vágás [0 .. height] közé, alul-felül ~49°-os önfenntartó bevezető letöréssel
        union() {
            cylinder(r1 = r_minor - 0.1, r2 = r_major + 0.5, h = cham_h, $fn = steps_per_rev);
            translate([0, 0, cham_h - 0.05])
            cylinder(r = r_major + 0.5, h = max(0.1, height - 2 * cham_h + 0.1), $fn = steps_per_rev);
            translate([0, 0, height - cham_h])
            cylinder(r1 = r_major + 0.5, r2 = r_minor - 0.1, h = cham_h, $fn = steps_per_rev);
        }
    }
}

// Belső (anya) menetes furat kivágó (45°-os cseppalakú tetővel vízszintes nyomtatáshoz)
module internal_thread_cut(height, teardrop_dir = 0) {
    r_min_c = screw_r_minor + thread_clear;
    r_maj_c = screw_r_major + thread_clear;
    union() {
        translate([0, 0, -1.0])
        helical_thread(
            r_minor = r_min_c,
            r_major = r_maj_c,
            pitch = screw_pitch,
            height = height + 2.0,
            crest_flat = 0.45,
            steps_per_rev = 36
        );
        // Alul-felül tölcséres bevezető kúpok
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
                translate([teardrop_dir * (r_maj_c * 1.15), 0])
                circle(r = 0.5, $fn = 12);
            }
        }
    }
}

// ============================================================================
// 1. SZORÍTÓBILINCS MODULOK (Bal és Jobb)
// ============================================================================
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

        // Alsó pofa (19 mm vastag menetes test)
        translate([-clamp_spine_thick, clamp_jaw_bot_z])
        rounded_rect_2d(clamp_spine_thick + clamp_jaw_depth, clamp_jaw_top_z - clamp_jaw_bot_z, 2.2);

        // Belső merevítő borda/ív az alsó sarokban (Z < -10 -> nem ér a polchoz)
        translate([-0.5, clamp_jaw_top_z - 0.5])
        polygon([
            [0, 0],
            [5.5, 0],
            [0, 5.5]
        ]);

        // Sarok-kitöltés a gerinc és szárak találkozásánál
        translate([-clamp_spine_thick + 2.2, z_top_in - 2.2])
        square([clamp_spine_thick - 2.2, 4.4]);
        translate([-clamp_spine_thick + 2.2, clamp_jaw_top_z - 2.2])
        square([clamp_spine_thick - 2.2, 4.4]);
    }
}

module clamp_module(side = "left") {
    is_left = (side == "left");
    // A csavar (Y=33) pont a két függőleges fecskefarok (14.5 és 51.5) között van -> középre mehet!
    screw_x = clamp_w / 2;
    jaw_h = clamp_jaw_top_z - clamp_jaw_bot_z;

    difference() {
        union() {
            rotate([0, 90, 0])
            rotate([0, 0, 90])
            linear_extrude(height = clamp_w, convexity = 6)
            clamp_body_2d();

            // Bal bilincsnél dupla APA függőleges fecskefarok a +X oldalon
            if (is_left) {
                translate([clamp_w, 0, 0])
                v_dovetail_male_pair();
            }
        }

        // Jobb bilincsnél dupla ANYA függőleges horony a -X (X=0) oldalon, ALUL ZÁRT (megtartja az ATV rekeszt!)
        if (!is_left) {
            v_dovetail_female_pair(open_end = "top", print_bed_roof = false);
        }

        // Belső menet az alsó pofán át
        translate([screw_x, clamp_screw_y, clamp_jaw_bot_z])
        internal_thread_cut(height = jaw_h, teardrop_dir = is_left ? 1 : -1);
    }
}

// ============================================================================
// 2. KÖZÉPSŐ TÁMASZTÓFÜL (12 mm vékony C-kampó, kétoldali függőleges fecskefarokkal)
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

        // Sarok-kitöltés a felső szár és a gerinc találkozásánál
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

            // Jobb oldalon (+X) dupla APA függőleges fecskefarok (tartja a SOUND rekeszt!)
            translate([center_hook_w, 0, 0])
            v_dovetail_male_pair();
        }
        // Bal oldalon (-X) dupla ANYA függőleges horony, ALUL ZÁRT (tartja a BOX rekeszt!),
        // 45°-os csúcsos tetővel a teljes hídmentességhez oldalra fektetve!
        v_dovetail_female_pair(open_end = "top", print_bed_roof = true);
    }
}

// ============================================================================
// 3. SZORÍTÓCSAVAR ÉS PATTINTHATÓ VÉDŐTALP (2-2 db szükséges)
// ============================================================================
module clamp_screw() {
    knurl_n = 12;
    slot_w = 2.4;
    slot_l = screw_knob_d - 7.0;
    union() {
        // Recézett, ergonomikus lapos fej + alul 45°-os tetejű pénzérme horony (0 híd!)
        difference() {
            union() {
                cylinder(r1 = screw_knob_d / 2 - 0.9, r2 = screw_knob_d / 2, h = 1.0, $fn = 48);
                translate([0, 0, 1.0])
                cylinder(r = screw_knob_d / 2, h = screw_knob_h - 2.0, $fn = 48);
                translate([0, 0, screw_knob_h - 1.0])
                cylinder(r1 = screw_knob_d / 2, r2 = screw_knob_d / 2 - 0.9, h = 1.0, $fn = 48);
            }
            // 12 db ujjbarát hullámos bemarás a peremen
            for (i = [0 : knurl_n - 1]) {
                rotate([0, 0, i * 360 / knurl_n])
                translate([screw_knob_d / 2 + 1.1, 0, -0.5])
                cylinder(r = 2.0, h = screw_knob_h + 1.0, $fn = 16);
            }
            // Pénzérme / csavarhúzó horony alul, 45°-os csúcsos tetővel (támasz- és hídmentes!)
            rotate([0, 90, 0])
            translate([0, 0, -slot_l / 2])
            linear_extrude(height = slot_l)
            polygon([
                [0.1,  -slot_w / 2],
                [-1.6, -slot_w / 2],
                [-1.6 - slot_w / 2, 0],
                [-1.6,  slot_w / 2],
                [0.1,   slot_w / 2]
            ]);
        }

        // Kis váll a fej felett (önfenntartó kúp)
        translate([0, 0, screw_knob_h - eps])
        cylinder(r1 = screw_r_major + 1.0, r2 = screw_r_minor, h = 1.4, $fn = 36);

        // Menetes szár (>48° profil -> 100% support-free!)
        translate([0, 0, screw_knob_h + 1.0])
        helical_thread(
            r_minor = screw_r_minor,
            r_major = screw_r_major,
            pitch = screw_pitch,
            height = screw_shaft_l - 1.0,
            crest_flat = 0.30,
            steps_per_rev = 36
        );

        // Felső pattintó gömbcsap a védőtalp rögzítéséhez (48°-os önfenntartó gallér!)
        z_tip = screw_knob_h + screw_shaft_l;
        translate([0, 0, z_tip - 0.3])
        union() {
            cylinder(d = pad_post_d, h = 1.9, $fn = 32);
            translate([0, 0, 1.8])
            cylinder(d1 = pad_post_d, d2 = pad_ball_d, h = 0.9, $fn = 32);
            translate([0, 0, 2.7])
            cylinder(d = pad_ball_d, h = 0.6, $fn = 32);
            translate([0, 0, 3.3])
            cylinder(d1 = pad_ball_d, d2 = pad_post_d - 0.6, h = 0.9, $fn = 32);
        }
    }
}

// Védőtalp (teljesen SÍK alsó lap a Z=0 tárgyasztalon -> tökéletes tapadás, 0 túlnyúlás!)
module clamp_pad() {
    c = pad_snap_clear;
    outer_ring_d = pad_ball_d + 2 * c + 4.4;
    difference() {
        union() {
            // Széles, teljesen sík aljú védőtányér (0.6 mm letörés = 45° felett)
            cylinder(d1 = pad_d - 1.0, d2 = pad_d, h = 0.7, $fn = 48);
            translate([0, 0, 0.7])
            cylinder(d = pad_d, h = 2.3, $fn = 48);
            // Pattintó hüvely felfelé
            translate([0, 0, 2.8])
            cylinder(d1 = outer_ring_d + 1.0, d2 = outer_ring_d, h = pad_h - 2.8, $fn = 36);
        }

        // Belső pattintó üreg a csavar gömbcsapjának
        translate([0, 0, 1.4])
        union() {
            cylinder(d = pad_ball_d + 2 * c + 0.2, h = 1.7, $fn = 32);
            translate([0, 0, 1.7])
            cylinder(d1 = pad_ball_d + 2 * c + 0.2, d2 = pad_post_d + 2 * c + 0.25, h = 0.9, $fn = 32);
            translate([0, 0, 2.6])
            cylinder(d = pad_post_d + 2 * c + 0.25, h = 0.7, $fn = 32);
            translate([0, 0, 3.2])
            cylinder(d1 = pad_post_d + 2 * c + 0.25, d2 = pad_ball_d + 2 * c + 1.0, h = 1.1, $fn = 32);
        }

        // 4 rugalmas bevágás a hüvelyen (PLA-ban könnyen, törés nélkül rápattan!)
        for (a = [0, 90]) {
            rotate([0, 0, a])
            translate([-(outer_ring_d + 2) / 2, -0.7, 2.5])
            cube([outer_ring_d + 2, 1.4, pad_h]);
        }
    }
}

// ============================================================================
// 4. TÁVIRÁNYÍTÓ REKESZ MODUL (Nyitott tetejű U-csatorna, 0 lebegő rész!)
// ============================================================================
module remote_bay(inner_w, inner_d, label_text) {
    outer_w = bay_outer_w(inner_w);
    outer_d = inner_d + bay_back_wall;
    slope_drop = inner_d * tan(tilt_angle);

    difference() {
        union() {
            // Alap tömb (külső befoglaló)
            translate([0, 0, -bay_outer_h])
            cube([outer_w, outer_d, bay_outer_h]);

            // Dupla FÜGGŐLEGES APA fecskefarok a +X oldalon (45°-os alsó rámpával -> 0 lebegő rész!)
            translate([outer_w, 0, 0])
            v_dovetail_male_pair();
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

        // 2. Elülső bevezető letörés a belső oldalfalakon és padlón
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

        // 3. Dupla FÜGGŐLEGES ANYA horony a -X (X=0) oldalon:
        // Alul nyitott (teljesen függőleges falak!), felül 45°-os zárt tető -> 0 lebegő rész, 0 híd!
        v_dovetail_female_pair(open_end = "bottom", print_bed_roof = false);

        // 4. Elülső alsó ujjkivágás (a 7 mm-es felirat-sáv MÖGÖTT)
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

        // 6. Diszkrét süllyesztett felirat az elülső homloklapon (Y = 0, sekély 0.6 mm)
        if (len(label_text) > 0) {
            translate([bay_wall_left + inner_w / 2, label_depth - eps, -bay_outer_h + 3.8])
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

        // 7. Finom 0.5 mm-es alsó elülső élletörés (nem vág bele a feliratba!)
        translate([-1, 0, -bay_outer_h])
        rotate([45, 0, 0])
        translate([0, -0.45, -0.45])
        cube([outer_w + 2, 0.9, 0.9]);
    }
}

// ============================================================================
// 5. TOLERANCIA TESZT DARAB (15-20 perc alatt nyomtatható illesztés-ellenőrzés!)
// ============================================================================
module test_fit_set() {
    // 1) Valódi jobb bilincs alsó pofájának szelete: vízszintes menet + 1 db függőleges anya fecskefarok!
    // print_clamp_right-ban: elülső fecskefarok Y = 8 + 14.5 = 22.5, csavar Y = 8 + 33 = 41.0
    // Vágjuk ki Y = [14 .. 53] (39 mm hosszú szelet -> benne van az elülső horony ÉS a teljes menet!)
    y_start = 14.0;
    slice_len = 39.0;
    translate([0, 0, 0])
    intersection() {
        translate([0, -y_start, 0])
        print_clamp_right();
        cube([clamp_jaw_top_z - clamp_jaw_bot_z + 0.5, slice_len, clamp_w + 2]);
    }

    // 2) Különálló APA függőleges fecskefarok próbadarab (fekve nyomtatva, pont mint a rekeszek!)
    translate([28, 6, 0])
    union() {
        cube([8, 22, 24]);
        translate([8, 11 - dt_y_list[0], bay_outer_h])
        translate([0, dt_y_list[0], 0])
        v_dovetail_male_one();
    }

    // 3) Rövid próba csavar (15 mm menet + teljes fej)
    translate([58, 16, 0])
    intersection() {
        clamp_screw();
        cylinder(d = 30, h = screw_knob_h + 15, $fn = 36);
    }

    // 4) Teljes védőtalp
    translate([90, 16, 0])
    clamp_pad();
}

// ============================================================================
// NYOMTATÁSI ORIENTÁCIÓK (100% támaszmentes, 0 lebegő rész, max. PLA szilárdság!)
// ============================================================================
module print_clamp_left() {
    // Bal külső oldalára (-X) fektetve -> C-ív az XY síkban, apa fecskefarkak felfelé (+Z)!
    translate([shelf_thickness + top_pad_gap + clamp_top_thick, clamp_spine_thick, 0])
    rotate([0, -90, 0])
    clamp_module("left");
}

module print_clamp_right() {
    // Jobb külső oldalára (+X) fektetve -> C-ív az XY síkban, anya hornyok felfelé (+Z)!
    translate([-clamp_jaw_bot_z, clamp_spine_thick, 0])
    rotate([0, 90, 0])
    translate([-clamp_w, 0, 0])
    clamp_module("right");
}

module print_center_hook() {
    // Bal (-X) oldalára fektetve -> C-ív az XY síkban, 45°-os csúcsos anya hornyok alul, apák felfelé!
    translate([shelf_thickness + top_pad_gap + clamp_top_thick, clamp_spine_thick, 0])
    rotate([0, -90, 0])
    center_hook();
}

module print_bay(w, d, lbl) {
    // Sima alsó lapjára fektetve (Z=0 a tárgyasztal) -> 0 lebegő rész, 0 híd, 0 támasz!
    translate([0, 0, bay_outer_h])
    remote_bay(w, d, lbl);
}

// ============================================================================
// ÖSSZESZERELT ELŐNÉZET ÉS NYOMTATÓTÁLCÁK (250x250 mm-re optimalizálva)
// ============================================================================
module full_assembly() {
    gap = 0.15;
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
    translate([x6 + clamp_w / 2, clamp_screw_y, -pad_h - screw_shaft_l - screw_knob_h])
    clamp_screw();

    color("#88C0D0")
    translate([x6 + clamp_w / 2, clamp_screw_y, 0])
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
        %color("#222222", 0.70)
        translate([x1 + bay_wall_left + (tv_inner_w - 38.6)/2, tv_inner_d - 163.6, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([38.6, 163.6, 15.7]);

        %color("#1A1A1A", 0.70)
        translate([x2 + bay_wall_left + (box_inner_w - 46)/2, box_inner_d - 182, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([46, 182, 20]);

        %color("#2B2B2B", 0.70)
        translate([x4 + bay_wall_left + (sound_inner_w - 40)/2, sound_inner_d - 170, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([40, 170, 17]);

        %color("#CCCCCC", 0.85)
        translate([x5 + bay_wall_left + (atv_inner_w - 35)/2, atv_inner_d - 136, -bay_inner_h + 0.5])
        rotate([-tilt_angle, 0, 0])
        cube([35, 136, 9.25]);
    }
}

// 1. nyomtatótálca (~220 x 135 mm): bal/jobb bilincs + középső fül + 2 csavar + 2 védőtalp
module plate_clamps() {
    translate([0, 0, 0])       print_clamp_left();
    translate([75, 0, 0])      print_clamp_right();
    translate([150, 0, 0])     print_center_hook();
    translate([20, 108, 0])    clamp_screw();
    translate([55, 108, 0])    clamp_screw();
    translate([92, 108, 0])    clamp_pad();
    translate([126, 108, 0])   clamp_pad();
}

// 2. nyomtatótálca (~234 x 166 mm): mind a 4 rekesz egymás mellett!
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
