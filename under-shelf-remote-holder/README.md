# Moduláris, polc alá csíptethető 4-es távirányító tartó

30 mm vastag nyitott faliszekrény-polc alá csíptethető, **PLA / PLA+ anyaghoz** optimalizált, **100% támaszmentesen (support nélkül)** nyomtatható, fecskefarkas (dovetail) moduláris távirányító tartó.

![Összeszerelt elölnézet](previews/assembly_front.png)
![Alulnézet távirányítókkal](previews/assembly_bottom_remotes.png)

---

## Fő jellemzők

- **4 külön modul + 2 szélső szorítóbilincs + 1 középső támasztófül:** a fecskefarkas illesztéseknek köszönhetően a 4 rekesz **tetszőleges sorrendben** összecsúsztatható, és egy távirányító cseréjekor elég csak az adott modult újranyomtatni.
- **PLA-biztos csavaros rögzítés:** alulról tekerhető, durva 45°-os menettel készült 3D nyomtatott recézett szorítócsavar (alul pénzérmés horonnyal) és a végére pattintható, **elforduló védőtalp** (nem karcolja a polc alját, és PLA-ban nem fárad el idővel).
- **27–33 mm polcvastagság-tartomány:** 30 mm-es polchoz hangolva, 1 mm extra hézaggal opcionális csúszásgátló filc- vagy szilikoncsíknak. A felső csipeszszár mindössze **4 mm vastag**, így a polc teteje szinte teljesen sík marad.
- **Egységes, letisztult megjelenés:** mind a 4 rekesz azonos belső (26 mm) és külső (~33,6 mm) magasságú, nyitott tetejű U-csatorna (maga a polc alja a mennyezet).
- **Ergonómia:** 1,5°-os hátrafelé dőlés + hátsó ütköző (nem csúszik ki magától, elöl ~15–20 mm-t kilógva egy mozdulattal kivehető), elülső alsó ujjkivágás, könnyített/pormentes áttört alj és diszkrét süllyesztett feliratok (`TV`, `BOX`, `SOUND`, `ATV`).

---

## Alapértelmezett rekeszméretek

Minden méret közvetlenül módosítható a [`remote_holder.scad`](remote_holder.scad) fájl elején (OpenSCAD Customizer-kompatibilis).

| Modul / Felirat | Eszköz | Becslés / gyári méret (Sz × V × H) | Rekesz belső méret (Sz × M × Mélység) | Elülső kilógás |
| :--- | :--- | :---: | :---: | :---: |
| **`bay_tv`** (`TV`) | Samsung UE70AU8002 (TM2180E SolarCell) | 38,6 × 15,7 × 163,6 mm | **43 × 26 × 146 mm** | ~18 mm |
| **`bay_box`** (`BOX`) | One (Vodafone TV) set-top box | ~45–48 × 18–24 × 175–195 mm | **52 × 26 × 162 mm** | ~15–30 mm |
| **`bay_sound`** (`SOUND`) | Samsung Soundbar (AH81/AH59) | ~40 × 15–19 × 165–180 mm | **46 × 26 × 150 mm** | ~15–30 mm |
| **`bay_atv`** (`ATV`) | Apple TV Siri Remote (2./3. gen) | 35,0 × 9,25 × 136,0 mm | **40 × 26 × 118 mm** | ~18 mm |

Teljes összeszerelt szélesség a polc élén: **~275 mm**.

---

## Fájlok és alkatrészlista

Minden alkatrész elérhető kész **STL** (`stl/`) és **3MF** (`3mf/`) formátumban, **nyomtatásra kész orientációba forgatva** (`Z = 0` síkon fekve):

| Fájl | Darabszám | Megjegyzés |
| :--- | :---: | :--- |
| `test_fit` | 1 db (ajánlott elsőre!) | ~15–20 perces tolerancia-próba (fecskefarok + vízszintes menet + rövid csavar + védőtalp) |
| `clamp_left` | 1 db | Bal szélső szorítóbilincs (oldalára fektetve -> max. PLA szilárdság) |
| `clamp_right` | 1 db | Jobb szélső szorítóbilincs (oldalára fektetve -> max. PLA szilárdság) |
| `center_hook` | 1 db | 12 mm-es középső támasztófül kétoldali függőleges fecskefarokkal |
| `clamp_screw` | **2 db** | 3D nyomtatott recézett szorítócsavar (48°-os önfenntartó menet) |
| `clamp_pad` | **2 db** | Csavar tetejére pattintható, teljesen sík aljú elforduló védőtalp |
| `bay_tv`, `bay_box`, `bay_sound`, `bay_atv` | 1–1 db | A 4 távirányító-rekesz (dupla függőleges fecskefarok -> 0 lebegő rész!) |
| **`plate_clamps`** | 1 tálca | Összes rögzítőelem egyben (250×250 mm tárgyasztalra: 2 bilincs + középső fül + 2 csavar + 2 talp) |
| **`plate_bays`** | 1 tálca | Mind a 4 rekesz egyben (250×250 mm tárgyasztalra, ~235 × 166 mm) |

![1. nyomtatótálca — Bilincsek és csavarok](previews/plate_clamps.png)
![2. nyomtatótálca — 4 rekesz](previews/plate_bays.png)

---

## Ajánlott nyomtatási beállítások (PLA / PLA+, 0,4 mm fúvóka)

1. **Kezdd a `test_fit` próbanyomtatással!**
   - Ellenőrizd, hogy az apa függőleges fecskefarok kézzel, határozottan becsúszik-e az anya horonyba, és a rövid csavar simán betekerhető-e a vízszintes menetbe.
   - Ha túl szoros vagy túl laza a nyomtatódon, állítsd a `dovetail_clear` (alap: `0.30 mm`) vagy `thread_clear` (alap: `0.35 mm`) értéket a `remote_holder.scad` tetején.
2. **Szeletelő beállítások:**
   - **Anyag:** PLA / PLA+
   - **Fúvóka:** 0,4 mm
   - **Rétegmagasság:** **0,20 mm** (a csavaroknál és bilincseknél opcionálisan 0,16 mm még simább menetet ad)
   - **Falvastagság (Perimeters / Walls):** **4 fal** (különösen fontos a `clamp_left`, `clamp_right`, `center_hook` és `clamp_screw` daraboknál a maximális szilárdsághoz!)
   - **Kitöltés (Infill):** 20–25% Gyroid vagy Cubic (rekeszeknél 15% is bőven elég)
   - **Támasz (Supports):** **KIKAPCSOLVA (OFF)** — minden alkatrész 100% támaszmentes, lebegő részek nélküli orientációban van exportálva.
   - **Brim:** nem szükséges (tiszta tárgyasztalon), legfeljebb a 2 db `clamp_screw` alá 3 mm-es külső brim ajánlott, ha gyenge a tapadás.

---

## Összeszerelés

1. **Távirányító-rekeszek összecsúsztatása (függőleges fecskefarkakkal):**
   - Csúsztasd fel alulról felfelé a **`TV`** rekeszt a bal bilincs (`clamp_left`) két függőleges fecskefarkára ütközésig, majd ugyanígy a **`BOX`** rekeszt a `TV`-re.
   - Csúsztasd alulról felfelé a középső támasztófület (`center_hook`) a `BOX` jobb oldalára, majd a **`SOUND`** és **`ATV`** rekeszeket ugyanígy tovább, végül zárd le alulról a jobb bilincsel (`clamp_right`).
   - A rekeszek tetszőleges sorrendben variálhatók; a polc aljához érve a rendszer minden irányban (fel/le/előre/hátra/oldalra) stabilan rögzül.
2. **Szorítócsavarok és védőtalpak:** Tekerd be a 2 db `clamp_screw` csavart alulról a két szélső bilincsbe, majd **felülről pattintsd rá** a 2 db `clamp_pad` védőtalpat a csavarok gömbcsapjára (határozott kattanással a helyére ugrik, miközben szabadon elfordul).
3. **Karcvédelem (opcionális):** A felső 4 mm-es csipeszszárak aljára és a védőtalpak tetejére ragaszthatsz 1 mm-es vékony szilikon- vagy filccsíkot.
4. **Felszerelés a polcra:** Csúsztasd fel az összeállított tartót a 30 mm-es polc elülső élére ütközésig, majd húzd meg alulról a két szorítócsavart kézzel (vagy pénzérmével) stabilra — ne tépd túl, PLA-nál a kézzel meghúzott stabil szorítás bőven elegendő!

---

## Testreszabás és újraexportálás OpenSCAD-del

Ha bármelyik távirányító méretét, a polcvastagságot (`shelf_thickness`) vagy a feliratokat módosítanád:

```bash
# Egy konkrét modul újraexportálása (pl. szélesebb BOX rekesz):
openscad -D 'part="bay_box"' -D 'box_inner_w=54' -o stl/bay_box.stl remote_holder.scad
```
