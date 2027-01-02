#!/usr/bin/env python3
"""draw_figure.py -- static SVG figure for the bellrig dossier (reads check_pure.json).

Panel A: the 41 Bell supports realized by pure 2-qubit states under the identical-copy law,
         as an inclusion (Hasse) diagram; class by column, colour and fill; ring = origin excluded
         (an exact c = 1 constraint exists).
Panel B: the manuscript's witness psi = (1,2,2,3i)/sqrt18 under the two two-copy laws, with the
         value of its c = 1 polynomial f_M = q^T M q + 1 (M = [15,14,4,8], script reading) on each label.
Palette: dataviz reference slots 1-3 (validated all-pairs, light surface) + neutral context gray;
status 'critical' for violations, always with a mark and a text label.
Run: python3 draw_figure.py   (writes bellrig_figure.svg)
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bellcore import pauli_name, pauli_from_name, tt_eval  # noqa: E402
import check_pure as cp  # noqa: E402

INK, INK2, HAIR, AXIS = "#191919", "#666666", "#e7e7e7", "#c2c2c2"
BLUE, ORANGE, AQUA, GRAY = "#257de0", "#f47230", "#00b894", "#8c8c8c"
CRIT = "#dc3c3d"
TINT = "#cce3fd"
FONT = 'system-ui, -apple-system, "Segoe UI", sans-serif'


def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def text(x, y, s, size=12, fill=INK, anchor="start", weight="normal", style=""):
    return (f'<text x="{x:.1f}" y="{y:.1f}" font-family=\'{FONT}\' font-size="{size}" fill="{fill}" '
            f'text-anchor="{anchor}" font-weight="{weight}" {style}>{esc(s)}</text>')


def main():
    data = json.load(open(os.path.join(HERE, "check_pure.json")))
    lat = data["lattice_n2_ID"]
    W, H = 1300, 860
    out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">',
           f'<rect width="{W}" height="{H}" fill="#ffffff"/>',
           text(32, 40, "Quadratic Bell rigidity, exact check at n = 2 (paper-07, Dec 19)", 20, INK, weight="600"),
           text(32, 64, "Left: every Bell support of a pure 2-qubit state met in 925 exact states (identical-copy law). "
                        "Right: the manuscript's c = 1 witness under both two-copy laws.", 13, INK2)]
    # ---------------- Panel A ----------------
    cols = {4: 110, 6: 300, 9: 500, 10: 660}
    top, bottom = 150, 790
    groups = {}
    for e in lat:
        groups.setdefault(e["size"], []).append(e)
    pos = {}
    for size, items in groups.items():
        items.sort(key=lambda e: (not e["c1"] or e["c1"] == [False], e["supp"]))
        m = len(items)
        for i, e in enumerate(items):
            y = (top + bottom) / 2 if m == 1 else top + i * (bottom - top) / (m - 1)
            pos[e["supp"]] = (cols[size], y)
    # Hasse edges among realized supports
    supps = [e["supp"] for e in lat]
    edges = []
    for a in supps:
        for b in supps:
            if a != b and a & b == a:
                if not any(c not in (a, b) and a & c == a and c & b == c for c in supps):
                    edges.append((a, b))
    for a, b in edges:
        (x1, y1), (x2, y2) = pos[a], pos[b]
        out.append(f'<line x1="{x1}" y1="{y1:.1f}" x2="{x2}" y2="{y2:.1f}" stroke="{AXIS}" stroke-width="0.8" '
                   f'stroke-opacity="0.55"/>')
    heads = {4: ("4 labels", "stabilizer states", "k = 2, dim K = 7", GRAY),
             6: ("6 labels", "one stabilizer", "k = 1, dim K = 5", ORANGE),
             9: ("9 labels", "hidden product, 2 blocks", "k = 0, dim K = 2", BLUE),
             10: ("10 labels", "generic, 1 block", "k = 0, dim K = 1", AQUA)}
    for size, (l1, l2, l3, col) in heads.items():
        x = cols[size]
        out.append(text(x, 102, l1, 13, INK, "middle", "600"))
        out.append(text(x, 118, l2, 12, INK, "middle"))
        out.append(text(x, 133, l3, 12, INK2, "middle"))
        n = len(groups.get(size, []))
        out.append(text(x, 812, f"{n} support{'s' if n != 1 else ''}", 12, INK2, "middle"))
    witness_supp = None
    wl = set(data["partA_witness"]["supp_ID"])
    for e in lat:
        if set(e["labels"]) == wl:
            witness_supp = e["supp"]
    for e in lat:
        x, y = pos[e["supp"]]
        size = e["size"]
        col = heads[size][3]
        c1 = True in e["c1"]
        if c1:
            out.append(f'<circle cx="{x}" cy="{y:.1f}" r="13" fill="none" stroke="{INK}" stroke-width="1.6"/>')
        if size == 4:
            out.append(f'<circle cx="{x}" cy="{y:.1f}" r="8" fill="#ffffff" stroke="{GRAY}" stroke-width="2.5"/>')
        else:
            out.append(f'<circle cx="{x}" cy="{y:.1f}" r="9" fill="{col}" stroke="#ffffff" stroke-width="2"/>')
    if witness_supp is not None:
        x, y = pos[witness_supp]
        out.append(f'<line x1="{x + 13}" y1="{y + 8:.1f}" x2="{x + 38}" y2="{y + 34:.1f}" stroke="{INK}" stroke-width="1"/>')
        out.append(text(x + 42, y + 40, "witness support", 12, INK, weight="600"))
        out.append(text(x + 42, y + 55, "II excluded, so c = 1", 12, INK2))
    # legend for ring
    lx, ly = 40, 836
    out.append(f'<circle cx="{lx}" cy="{ly - 4}" r="9" fill="none" stroke="{INK}" stroke-width="1.6"/>')
    out.append(text(lx + 16, ly, "ring: the origin II is outside the support, so an exact c = 1 constraint exists "
                                  "(at n = 2 this happens exactly when psi^T psi = 0)", 12, INK2))
    # ---------------- Panel B ----------------
    bx = 800
    out.append(text(bx, 102, "The witness psi = (1, 2, 2, 3i)/sqrt18", 14, INK, weight="600"))
    out.append(text(bx, 120, "number in a cell: value of f_M = q^T M q + 1,  M = [15,14,4,8]", 12, INK2))
    out.append(text(bx, 136, "(script bit reading); an exact constraint needs f_M = 0 on the support", 12, INK2))
    n = 2
    f = cp.quad_tt([15, 14, 4, 8], 1, n, "script_interleaved_lsb")
    letters = "IXYZ"
    suppID = set(data["partA_witness"]["supp_ID"])
    suppCJ = set(data["partA_witness"]["supp_CJ"])
    cell = 40

    def grid(gx, gy, supp, title, verdict, ok):
        g = [text(gx, gy - 30, title, 13, INK, weight="600")]
        for j, b in enumerate(letters):
            g.append(text(gx + 30 + j * cell + cell / 2, gy - 8, b, 12, INK2, "middle"))
        for i, a in enumerate(letters):
            g.append(text(gx + 14, gy + i * cell + cell / 2 + 4, a, 12, INK2, "middle"))
            for j, b in enumerate(letters):
                name = a + b
                v = pauli_from_name(name)
                val = tt_eval(f, v)
                x0, y0 = gx + 30 + j * cell, gy + i * cell
                ins = name in supp
                fill = TINT if ins else "#ffffff"
                g.append(f'<rect x="{x0 + 1}" y="{y0 + 1}" width="{cell - 2}" height="{cell - 2}" rx="3" '
                         f'fill="{fill}" stroke="{HAIR}" stroke-width="1"/>')
                if ins and val == 1:
                    g.append(f'<rect x="{x0 + 2}" y="{y0 + 2}" width="{cell - 4}" height="{cell - 4}" rx="3" '
                             f'fill="none" stroke="{CRIT}" stroke-width="2.2"/>')
                    g.append(text(x0 + cell - 8, y0 + 13, "x", 11, CRIT, "middle", "700"))
                g.append(text(x0 + cell / 2, y0 + cell / 2 + 5, str(val), 13, INK if ins else "#b0b0b0", "middle"))
        bad = [a + b for a in letters for b in letters if (a + b) in supp and tt_eval(f, pauli_from_name(a + b))]
        if bad:
            verdict = verdict.replace("BAD", ", ".join(bad))
        g.append(text(gx, gy + 4 * cell + 22, verdict, 12, CRIT if not ok else INK, weight="600"))
        return g

    out += grid(bx + 10, 196, suppID, "Identical copies  b(q) ~ |psi^T P_q psi|^2  (primary papers)",
                "9 labels in support, f_M = 0 on all of them: exact", True)
    out.append(text(bx + 10, 196 + 4 * cell + 38, "f_M = partial swap of the plane {IY, YX, YZ} (manuscript: {YI, XY, ZY}):", 12, INK2))
    out.append(text(bx + 10, 196 + 4 * cell + 54, "unit purity on that plane, T^2 = T, Arf(kappa) = 1 gives c = 1", 12, INK2))
    out += grid(bx + 10, 500, suppCJ, "Conjugated copy  b(q) ~ |psi^dag P_q psi|^2  (main.tex line 26)",
                "16 labels in support; f_M = 1 at BAD: fails (x)", False)
    out.append(text(bx + 10, 500 + 4 * cell + 38, "under this law the witness satisfies no quadratic constraint at all "
                                                   "(kernel = 0)", 12, INK2))
    out.append(text(bx + 10, 500 + 4 * cell + 60, "tinted = label in the Bell support; rows = qubit 0, columns = qubit 1;", 11, INK2))
    out.append(text(bx + 10, 500 + 4 * cell + 75, "the manuscript script numbers qubits the other way round", 11, INK2))
    out.append(text(W - 20, H - 10, "exact arithmetic in Z[zeta24]; data: check_pure.json (check_pure.py, seed 20270101)",
                    10, INK2, "end"))
    out.append("</svg>")
    path = os.path.join(HERE, "bellrig_figure.svg")
    with open(path, "w") as fh:
        fh.write("\n".join(out) + "\n")
    print(f"wrote {path}: {len(lat)} supports, {len(edges)} inclusion edges")


if __name__ == "__main__":
    main()
