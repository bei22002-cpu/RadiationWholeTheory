"""Batch-export every RWT-OB-001 custom part from the master CAD.

Reads the part list from ``fabrication/custom_parts_schedule.csv`` so the export
set can never drift out of step with the fabrication schedule, then calls
OpenSCAD once per part to produce an STL.

The STLs are fit-check and CAM-input models. They carry geometry only -- the
material, finish, and tolerance requirements live in the schedule and must be
sent to the shop alongside them.

Usage
-----
    python export_parts.py                  # all parts + assembly
    python export_parts.py RWT-101 RWT-107  # named parts only
    python export_parts.py --assembly       # assembly only
    python export_parts.py --explode 60     # exploded assembly render
    python export_parts.py --list           # show what would be exported

OpenSCAD must be on PATH, or set the OPENSCAD environment variable to its
executable. Download: https://openscad.org/downloads.html
"""

from __future__ import annotations

import argparse
import csv
import os
import shutil
import subprocess
import sys
from pathlib import Path

CAD_DIR = Path(__file__).resolve().parent
MASTER = CAD_DIR / "rwt_ob_001_master.scad"
SCHEDULE = CAD_DIR.parent / "fabrication" / "custom_parts_schedule.csv"
OUT_DIR = CAD_DIR / "stl"

# Machined retainer rings live on the fastener schedule (F-14/F-15) rather than
# the parts schedule, but they still need exporting.
EXTRA_PARTS = ["RWT-111-R", "RWT-112-R"]


def find_openscad() -> str | None:
    """Locate the OpenSCAD executable, checking PATH then common install dirs."""
    env = os.environ.get("OPENSCAD")
    if env and Path(env).exists():
        return env

    for name in ("openscad", "openscad.com", "OpenSCAD"):
        found = shutil.which(name)
        if found:
            return found

    candidates = [
        Path(r"C:\Program Files\OpenSCAD\openscad.com"),
        Path(r"C:\Program Files\OpenSCAD\openscad.exe"),
        Path(r"C:\Program Files (x86)\OpenSCAD\openscad.exe"),
        Path("/usr/bin/openscad"),
        Path("/usr/local/bin/openscad"),
        Path("/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD"),
    ]
    for path in candidates:
        if path.exists():
            return str(path)
    return None


def read_part_numbers() -> list[str]:
    """Read part numbers from the fabrication schedule, in schedule order."""
    if not SCHEDULE.exists():
        raise SystemExit(f"Parts schedule not found: {SCHEDULE}")

    parts: list[str] = []
    with SCHEDULE.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            pn = (row.get("pn") or "").strip()
            if pn:
                parts.append(pn)

    # RWT-114/116 are purchased extrusion and panels; they have no CAD module.
    parts = [p for p in parts if p not in {"RWT-114", "RWT-116"}]
    return parts + EXTRA_PARTS


def export(openscad: str, part: str, explode: int = 0) -> bool:
    """Render one part (or the assembly) to STL. Returns True on success."""
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    target = OUT_DIR / (
        f"{part}.stl" if part != "ALL"
        else (f"RWT-OB-001_assembly_exploded.stl" if explode else "RWT-OB-001_assembly.stl")
    )

    cmd = [
        openscad,
        "-o", str(target),
        "-D", f'PART="{part}"',
        "-D", f"EXPLODE={explode}",
        str(MASTER),
    ]

    print(f"  {part:<12} -> {target.name}", end="", flush=True)
    result = subprocess.run(cmd, capture_output=True, text=True)

    if result.returncode != 0:
        print("  FAILED")
        stderr = (result.stderr or "").strip()
        if stderr:
            for line in stderr.splitlines()[-6:]:
                print(f"      {line}")
        return False

    size_kb = target.stat().st_size / 1024 if target.exists() else 0
    print(f"  ok ({size_kb:,.0f} KB)")
    return True


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Export RWT-OB-001 parts to STL from the master CAD."
    )
    parser.add_argument("parts", nargs="*", help="Specific part numbers to export")
    parser.add_argument("--assembly", action="store_true", help="Export the assembly only")
    parser.add_argument("--explode", type=int, default=0, metavar="MM",
                        help="Explode offset for the assembly render")
    parser.add_argument("--list", action="store_true",
                        help="List parts without exporting")
    args = parser.parse_args()

    all_parts = read_part_numbers()

    if args.list:
        print(f"{len(all_parts)} parts in export set:")
        for pn in all_parts:
            print(f"  {pn}")
        return 0

    openscad = find_openscad()
    if not openscad:
        print("OpenSCAD not found.", file=sys.stderr)
        print("Install from https://openscad.org/downloads.html, or set the",
              file=sys.stderr)
        print("OPENSCAD environment variable to the executable path.", file=sys.stderr)
        print("\nThe master CAD is still fully usable by opening", file=sys.stderr)
        print(f"  {MASTER}", file=sys.stderr)
        print("directly in the OpenSCAD GUI.", file=sys.stderr)
        return 2

    print(f"OpenSCAD: {openscad}")
    print(f"Master:   {MASTER.name}")
    print(f"Output:   {OUT_DIR}\n")

    if args.assembly:
        targets = ["ALL"]
    elif args.parts:
        unknown = [p for p in args.parts if p not in all_parts]
        if unknown:
            print(f"Unknown part(s): {', '.join(unknown)}", file=sys.stderr)
            print(f"Known: {', '.join(all_parts)}", file=sys.stderr)
            return 2
        targets = args.parts
    else:
        targets = all_parts + ["ALL"]

    failures = [p for p in targets if not export(openscad, p, args.explode)]

    print(f"\n{len(targets) - len(failures)}/{len(targets)} exported to {OUT_DIR}")
    if failures:
        print(f"Failed: {', '.join(failures)}", file=sys.stderr)
        return 1

    print("\nSend these STLs to the shop together with:")
    print("  fabrication/custom_parts_schedule.csv   (material, finish, tolerance)")
    print("  fabrication/FABRICATION_PACKAGE.md      (datums, tolerance standard)")
    print("STL geometry alone is NOT a sufficient fabrication release.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
