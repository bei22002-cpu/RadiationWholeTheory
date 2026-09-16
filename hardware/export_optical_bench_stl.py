"""
Export a simplified Stage 2 optical-bench mesh as ASCII STL.

Usage:
  python hardware/export_optical_bench_stl.py
  → hardware/optical_bench.stl
"""

from __future__ import annotations

from pathlib import Path


def tri(f, n, a, b, c) -> None:
    f.write("  facet normal {:.6e} {:.6e} {:.6e}\n".format(*n))
    f.write("    outer loop\n")
    for v in (a, b, c):
        f.write("      vertex {:.6e} {:.6e} {:.6e}\n".format(*v))
    f.write("    endloop\n")
    f.write("  endfacet\n")


def normal(a, b, c):
    ux, uy, uz = b[0] - a[0], b[1] - a[1], b[2] - a[2]
    vx, vy, vz = c[0] - a[0], c[1] - a[1], c[2] - a[2]
    nx = uy * vz - uz * vy
    ny = uz * vx - ux * vz
    nz = ux * vy - uy * vx
    mag = (nx * nx + ny * ny + nz * nz) ** 0.5 or 1.0
    return (nx / mag, ny / mag, nz / mag)


def box(f, x0, y0, z0, x1, y1, z1) -> None:
    """Axis-aligned box; Y is up (STL millimetres)."""
    v = [
        (x0, y0, z0),
        (x1, y0, z0),
        (x1, y1, z0),
        (x0, y1, z0),
        (x0, y0, z1),
        (x1, y0, z1),
        (x1, y1, z1),
        (x0, y1, z1),
    ]
    faces = [
        (0, 1, 2, 3),  # bottom
        (4, 7, 6, 5),  # top
        (0, 4, 5, 1),  # front
        (3, 2, 6, 7),  # back
        (0, 3, 7, 4),  # left
        (1, 5, 6, 2),  # right
    ]
    for a, b, c, d in faces:
        n = normal(v[a], v[b], v[c])
        tri(f, n, v[a], v[b], v[c])
        tri(f, n, v[a], v[c], v[d])


def cylinder(f, cx, cy, cz, r, h, segments: int = 24, axis: str = "y") -> None:
    import math

    rings = []
    for zi, y in enumerate((cy, cy + h) if axis == "y" else (0, 0)):
        ring = []
        for i in range(segments):
            ang = 2 * math.pi * i / segments
            if axis == "y":
                ring.append((cx + r * math.cos(ang), y, cz + r * math.sin(ang)))
            elif axis == "x":
                x = cx + (0 if zi == 0 else h)
                ring.append((x, cy + r * math.cos(ang), cz + r * math.sin(ang)))
            else:
                z = cz + (0 if zi == 0 else h)
                ring.append((cx + r * math.cos(ang), cy + r * math.sin(ang), z))
        rings.append(ring)

    if axis != "y":
        rings = []
        for end in (0, 1):
            ring = []
            for i in range(segments):
                ang = 2 * math.pi * i / segments
                if axis == "x":
                    x = cx + (0 if end == 0 else h)
                    ring.append((x, cy + r * math.cos(ang), cz + r * math.sin(ang)))
                else:
                    z = cz + (0 if end == 0 else h)
                    ring.append((cx + r * math.cos(ang), cy + r * math.sin(ang), z))
            rings.append(ring)

    # side
    for i in range(segments):
        j = (i + 1) % segments
        a, b = rings[0][i], rings[0][j]
        c, d = rings[1][j], rings[1][i]
        n = normal(a, b, c)
        tri(f, n, a, b, c)
        tri(f, n, a, c, d)

    # caps
    if axis == "y":
        bottom = (cx, cy, cz)
        top = (cx, cy + h, cz)
    elif axis == "x":
        bottom = (cx, cy, cz)
        top = (cx + h, cy, cz)
    else:
        bottom = (cx, cy, cz)
        top = (cx, cy, cz + h)

    for i in range(segments):
        j = (i + 1) % segments
        n0 = normal(bottom, rings[0][j], rings[0][i])
        tri(f, n0, bottom, rings[0][j], rings[0][i])
        n1 = normal(top, rings[1][i], rings[1][j])
        tri(f, n1, top, rings[1][i], rings[1][j])


def export(path: Path) -> None:
    BENCH_L, BENCH_W, BENCH_T, BEAM_Y = 600.0, 300.0, 20.0, 100.0
    mid = BENCH_W / 2

    with path.open("w", encoding="ascii", newline="\n") as f:
        f.write("solid optical_bench\n")
        # breadboard
        box(f, 0, 0, 0, BENCH_L, BENCH_T, BENCH_W)
        # simulator housing
        box(f, 20, BEAM_Y - 50, mid - 60, 100, BEAM_Y + 50, mid + 60)
        cylinder(f, 100, BEAM_Y, mid, 20, 15, axis="x")
        # shutter
        box(f, 122, BEAM_Y - 40, mid - 40, 138, BEAM_Y + 40, mid + 40)
        cylinder(f, 130, BEAM_Y, mid, 35, 6, axis="x")
        # primary lens mount + disk
        cylinder(f, 220, BENCH_T, mid, 6, BEAM_Y - BENCH_T - 6, axis="y")
        cylinder(f, 220, BEAM_Y - 1.5, mid, 34, 3, axis="y")
        # secondary objective
        cylinder(f, 340, BENCH_T, mid, 6, BEAM_Y - BENCH_T - 14, axis="y")
        cylinder(f, 318, BEAM_Y, mid, 14, 45, axis="x")
        # stage
        box(f, 375, BEAM_Y - 26, mid - 35, 445, BEAM_Y - 14, mid + 35)
        cylinder(f, 410, BENCH_T, mid, 8, BEAM_Y - BENCH_T - 35, axis="y")
        cylinder(f, 410, BEAM_Y - 8, mid, 17.5, 8, axis="y")
        # beam dump wedge approx as box
        box(f, 480, BEAM_Y - 25, mid - 25, 530, BEAM_Y + 25, mid + 25)
        cylinder(f, 500, BENCH_T, mid, 6, BEAM_Y - BENCH_T - 25, axis="y")
        # power meter
        box(f, 385, BENCH_T, 20, 435, BENCH_T + 25, 90)
        # uniform heat panel over sample (equal emitter face)
        panel_y = BEAM_Y + 55.0
        box(f, 370, panel_y, mid - 40, 450, panel_y + 10, mid + 40)  # chassis
        box(f, 367, panel_y - 3, mid - 43, 453, panel_y + 1, mid + 43)  # frame
        cylinder(f, 410, BENCH_T, mid + 55, 7, panel_y - BENCH_T - 5, axis="y")  # post
        box(f, 404, panel_y - 4, mid, 416, panel_y + 4, mid + 55)  # boom
        # 4x4 equal emitter cells on underside
        cell = (80.0 - 8.0) / 4.0
        for ix in range(4):
            for iz in range(4):
                x0 = 410 - 40 + 4 + ix * cell
                z0 = mid - 40 + 4 + iz * cell
                box(f, x0, panel_y - 2, z0, x0 + cell - 1.5, panel_y, z0 + cell - 1.5)
        # light plates on each side encasing radiation heat
        px0, px1 = 410.0 - 40.0 - 4.0, 410.0 + 40.0 + 4.0
        ph0, ph1 = BEAM_Y - 35.0, panel_y + 4.0
        pt = 4.0
        clear = 40.0 + 6.0
        for z_sign, z_inner in ((-1, mid - clear), (1, mid + clear)):
            z0 = z_inner if z_sign > 0 else z_inner - pt
            z1 = z_inner + pt if z_sign > 0 else z_inner
            box(f, px0, ph0, z0, px1, ph1, z1)
            # posts
            cylinder(f, px0 + 8, BENCH_T, z_inner + z_sign * 8, 4, ph0 - BENCH_T, axis="y")
            cylinder(f, px1 - 8, BENCH_T, z_inner + z_sign * 8, 4, ph0 - BENCH_T, axis="y")
        # fan at side opening of light-plate enclosure
        open_z = mid - (40.0 + 6.0)
        open_y = BEAM_Y + 8.0
        fan_od = 36.0
        fan_depth = 12.0
        box(
            f,
            410 - fan_od / 2 - 3,
            open_y - fan_od / 2 - 3,
            open_z - fan_depth,
            410 + fan_od / 2 + 3,
            open_y + fan_od / 2 + 3,
            open_z,
        )
        f.write("endsolid optical_bench\n")


if __name__ == "__main__":
    out = Path(__file__).resolve().parent / "optical_bench.stl"
    export(out)
    print(f"Wrote {out}")
