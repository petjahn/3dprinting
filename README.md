# 3D Nyomtatási Katalógus (`petjahn/3dprinting`)

Nyomtatható 3D modellek, paraméterezhető OpenSCAD források, kész STL/3MF fájlok és interaktív webes 3D böngésző.

🌐 **Élő 3D modell böngésző (GitHub Pages):** https://petjahn.github.io/3dprinting/

## Modellek

- **[Polc alá csíptethető 4-es távirányító tartó](under-shelf-remote-holder/)** — moduláris, fecskefarkas, támaszmentesen nyomtatható PLA tartó 30 mm-es faliszekrény-polchoz.

## Új modell hozzáadása a böngészőhöz

1. Hozz létre egy új projektmappát a repó gyökerében (pl. `uj-projekt/`), és tedd bele az `.stl` (és opcionálisan `.3mf`, `.scad`, `previews/*.png`, `README.md`, `project.json`) fájlokat.
2. Frissítsd a katalógust:
   ```bash
   python3 scripts/build_catalog.py
   ```
3. Commitold és pushold a `main` ágra — a GitHub Pages automatikusan frissül.
