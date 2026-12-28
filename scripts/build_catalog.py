#!/usr/bin/env python3
"""Scan 3D printing project folders in this repo and generate catalog.json for the web browser."""
import json
import os
import struct
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
IGNORE_DIRS = {".git", ".github", "vendor", "scripts", "node_modules"}
PLA_DENSITY_G_CM3 = 1.24
# Effective solid fraction for typical 0.4mm nozzle, 4 walls, 20% infill prints
EFFECTIVE_INFILL_FACTOR = 0.52


def parse_stl_stats(path: Path) -> dict:
    data = path.read_bytes()
    tris = []
    if data[:5] == b"solid" and b"endsolid" in data[-256:]:
        verts = []
        for line in data.decode("utf-8", errors="ignore").splitlines():
            s = line.strip()
            if s.startswith("vertex "):
                parts = s.split()
                verts.append((float(parts[1]), float(parts[2]), float(parts[3])))
                if len(verts) == 3:
                    tris.append(tuple(verts))
                    verts = []
    else:
        n = struct.unpack("<I", data[80:84])[0]
        off = 84
        for _ in range(n):
            v = struct.unpack("<12fH", data[off : off + 50])
            tris.append(((v[3], v[4], v[5]), (v[6], v[7], v[8]), (v[9], v[10], v[11])))
            off += 50

    if not tris:
        return {"triangles": 0, "size": [0, 0, 0], "volumeCm3": 0, "estGramsPla": 0}

    min_x = min_y = min_z = float("inf")
    max_x = max_y = max_z = float("-inf")
    vol6 = 0.0

    for (x1, y1, z1), (x2, y2, z2), (x3, y3, z3) in tris:
        if x1 < min_x: min_x = x1
        if x2 < min_x: min_x = x2
        if x3 < min_x: min_x = x3
        if x1 > max_x: max_x = x1
        if x2 > max_x: max_x = x2
        if x3 > max_x: max_x = x3

        if y1 < min_y: min_y = y1
        if y2 < min_y: min_y = y2
        if y3 < min_y: min_y = y3
        if y1 > max_y: max_y = y1
        if y2 > max_y: max_y = y2
        if y3 > max_y: max_y = y3

        if z1 < min_z: min_z = z1
        if z2 < min_z: min_z = z2
        if z3 < min_z: min_z = z3
        if z1 > max_z: max_z = z1
        if z2 > max_z: max_z = z2
        if z3 > max_z: max_z = z3

        # Signed tetrahedron volume * 6
        vol6 += (
            x1 * (y2 * z3 - y3 * z2)
            - y1 * (x2 * z3 - x3 * z2)
            + z1 * (x2 * y3 - x3 * y2)
        )

    vol_cm3 = abs(vol6) / 6000.0
    est_g = vol_cm3 * PLA_DENSITY_G_CM3 * EFFECTIVE_INFILL_FACTOR
    return {
        "triangles": len(tris),
        "size": [
            round(max_x - min_x, 1),
            round(max_y - min_y, 1),
            round(max_z - min_z, 1),
        ],
        "volumeCm3": round(vol_cm3, 1),
        "estGramsPla": round(est_g, 1),
    }


def discover_project(proj_dir: Path) -> dict | None:
    stl_files = sorted(proj_dir.glob("stl/*.stl")) or sorted(proj_dir.glob("*.stl"))
    if not stl_files:
        return None

    meta_path = proj_dir / "project.json"
    meta = json.loads(meta_path.read_text(encoding="utf-8")) if meta_path.exists() else {}
    parts_meta = meta.get("parts", {})

    readme_path = proj_dir / "README.md"
    readme_rel = readme_path.relative_to(ROOT).as_posix() if readme_path.exists() else None
    scad_files = sorted(proj_dir.glob("*.scad"))
    scad_rel = scad_files[0].relative_to(ROOT).as_posix() if scad_files else None

    # Previews
    previews = []
    if meta.get("previews"):
        for item in meta["previews"]:
            p = proj_dir / item["file"]
            if p.exists():
                previews.append({
                    "path": p.relative_to(ROOT).as_posix(),
                    "caption": item.get("caption", p.stem),
                })
    else:
        for p in sorted(proj_dir.glob("previews/*.png")) + sorted(proj_dir.glob("*.png")):
            previews.append({
                "path": p.relative_to(ROOT).as_posix(),
                "caption": p.stem.replace("_", " ").capitalize(),
            })

    # Parts (ordered by project.json keys first, then alphabetical)
    ordered_stems = list(parts_meta.keys())
    found_map = {p.stem: p for p in stl_files}
    for stem in sorted(found_map.keys()):
        if stem not in ordered_stems:
            ordered_stems.append(stem)

    parts = []
    for stem in ordered_stems:
        stl_path = found_map.get(stem)
        if not stl_path:
            continue
        pmeta = parts_meta.get(stem, {})
        threemf_path = proj_dir / "3mf" / f"{stem}.3mf"
        if not threemf_path.exists():
            alt = proj_dir / f"{stem}.3mf"
            threemf_path = alt if alt.exists() else None

        stats = parse_stl_stats(stl_path)
        category = pmeta.get("category")
        if not category:
            if "plate" in stem:
                category = "plate"
            elif "test" in stem:
                category = "test"
            elif "bay" in stem:
                category = "bay"
            else:
                category = "hardware"

        parts.append({
            "id": stem,
            "label": pmeta.get("label", stem.replace("_", " ").capitalize()),
            "category": category,
            "qty": pmeta.get("qty", "1×"),
            "note": pmeta.get("note", ""),
            "stl": stl_path.relative_to(ROOT).as_posix(),
            "stlBytes": stl_path.stat().st_size,
            "threemf": threemf_path.relative_to(ROOT).as_posix() if threemf_path else None,
            "threemfBytes": threemf_path.stat().st_size if threemf_path else None,
            **stats,
        })

    return {
        "id": proj_dir.name,
        "title": meta.get("title", proj_dir.name.replace("-", " ").title()),
        "subtitle": meta.get("subtitle", ""),
        "material": meta.get("material", "PLA / PETG"),
        "nozzle": meta.get("nozzle", "0.4 mm"),
        "layerHeight": meta.get("layerHeight", "0.20 mm"),
        "supports": meta.get("supports", "Nem szükséges"),
        "tags": meta.get("tags", []),
        "defaultPart": meta.get("defaultPart", parts[0]["id"]),
        "readme": readme_rel,
        "scad": scad_rel,
        "thumbnail": previews[0]["path"] if previews else None,
        "previews": previews,
        "parts": parts,
    }


def main():
    projects = []
    for entry in sorted(ROOT.iterdir()):
        if entry.is_dir() and entry.name not in IGNORE_DIRS and not entry.name.startswith("."):
            proj = discover_project(entry)
            if proj:
                projects.append(proj)

    catalog = {
        "repo": "petjahn/3dprinting",
        "repoUrl": "https://github.com/petjahn/3dprinting",
        "generatedAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "projects": projects,
    }
    out = ROOT / "catalog.json"
    out.write_text(json.dumps(catalog, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Generated {out} with {len(projects)} project(s), {sum(len(p['parts']) for p in projects)} part(s).")


if __name__ == "__main__":
    main()
