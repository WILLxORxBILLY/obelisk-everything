"""Static plates for step 232 (coherent source). Agent-written, Jan 1, 2027 (Maldacena session). Deterministic: run it and compare with SHA256SUMS."""
import itertools, os
def B(u, v, m=2): return sum(((u >> 2*i) & 1) & ((v >> 2*i+1) & 1) ^ ((u >> 2*i+1) & 1) & ((v >> 2*i) & 1) for i in range(m)) & 1
COL = {"zero": "#2a7f62", "one": "#2f5d9e", "mixed": "#8a8f98"}
NAME = {"zero": "commute (all silent)", "one": "anticommute (all other)", "mixed": "no scalar relation (mixed)"}
def cls(t): return "zero" if t == (0, 0, 0, 0) else "one" if t == (1, 1, 1, 1) else "mixed"
def svg(w, h, body, title):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" font-family="Helvetica, Arial, sans-serif">\n'
            f'<title>{title}</title>\n<rect width="{w}" height="{h}" fill="#ffffff"/>\n{body}</svg>\n')
def text(x, y, s, size=13, anchor="start", weight="normal", fill="#1d1f23"):
    return f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="{anchor}" font-weight="{weight}" fill="{fill}">{s}</text>\n'
def bits(v, m=2): return "".join(str((v >> k) & 1) for k in range(2*m))
# plate 1: the criterion on all 16 cross patterns
b = text(20, 30, "Plate 1 · Two contacts on four independent parents: the four cross comparisons decide", 16, weight="bold")
b += text(20, 52, "rows: (x·z, x·w); columns: (y·z, y·w); a cell is one cross pattern M (1 = other, 0 = silent).", 12, fill="#4a4f57")
b += text(20, 68, "Criterion of MIXED-CONTACT-CONCURRENCY (32e210f9), rechecked independently in checks/CoherentSourceScan.py.", 12, fill="#4a4f57")
pairs = list(itertools.product((0, 1), repeat=2))
for r, (a, c) in enumerate(pairs):
    b += text(70, 128 + 70*r, f"{a}{c}", 14, "end")
    for k, (d, e) in enumerate(pairs):
        if r == 0: b += text(110 + 90*k + 40, 100, f"{d}{e}", 14, "middle")
        t = (a, c, d, e); cl = cls(t)
        b += f'<rect x="{110 + 90*k}" y="{105 + 70*r}" width="80" height="60" rx="6" fill="{COL[cl]}"/>\n'
        b += text(110 + 90*k + 40, 140 + 70*r, "".join(map(str, t)), 13, "middle", fill="#ffffff")
for i, cl in enumerate(("zero", "one", "mixed")):
    b += f'<rect x="{500}" y="{110 + 40*i}" width="22" height="22" rx="4" fill="{COL[cl]}"/>\n' + text(530, 126 + 40*i, NAME[cl], 13)
b += text(500, 260, "2 of 16 patterns give a scalar relation;", 12, fill="#4a4f57") + text(500, 278, "14 give none (handoff 20f037ea1).", 12, fill="#4a4f57")
p1 = svg(820, 400, b, "Plate 1: cross-matrix criterion")
# plate 2: same made things, three parent choices
b = text(20, 30, "Plate 2 · The same made things 1 and 4, from three choices of parents (linked world, 15 things)", 16, weight="bold")
b += text(20, 52, "What two contacts make does not decide how their lifts compose; the parents' four cross comparisons do (Lean: same_made_three_classes).", 12, fill="#4a4f57")
b += text(20, 66, "Bits are written first pair first; the thing's number is in brackets.", 11, fill="#4a4f57")
for i, (z, w) in enumerate(((8, 12), (13, 9), (15, 11))):
    x0 = 20 + 265*i; x, y = 2, 3; t = (B(x, z), B(x, w), B(y, z), B(y, w)); cl = cls(t)
    b += f'<rect x="{x0}" y="82" width="250" height="300" rx="8" fill="#f4f5f7" stroke="{COL[cl]}" stroke-width="3"/>\n'
    b += text(x0 + 14, 110, f"x = {bits(x)} ({x}), y = {bits(y)} ({y})", 13) + text(x0 + 14, 130, f"made x+y = {bits(x ^ y)} ({x ^ y})", 13, weight="bold")
    b += text(x0 + 14, 158, f"z = {bits(z)} ({z}), w = {bits(w)} ({w})", 13) + text(x0 + 14, 178, f"made z+w = {bits(z ^ w)} ({z ^ w})", 13, weight="bold")
    for r in range(2):
        for k in range(2):
            v = t[2*r + k]
            b += f'<rect x="{x0 + 70 + 56*k}" y="{204 + 56*r}" width="50" height="50" rx="4" fill="{"#1d1f23" if v else "#ffffff"}" stroke="#1d1f23"/>\n'
            b += text(x0 + 95 + 56*k, 235 + 56*r, str(v), 15, "middle", fill="#ffffff" if v else "#1d1f23")
    b += text(x0 + 60, 234, "x", 13, "end") + text(x0 + 60, 290, "y", 13, "end") + text(x0 + 95, 198, "z", 13, "middle") + text(x0 + 151, 198, "w", 13, "middle")
    b += text(x0 + 125, 352, NAME[cl], 13, "middle", "bold", COL[cl])
p2 = svg(820, 400, b, "Plate 2: same made things, three classes")
# plate 3: the source decides
b = text(20, 30, "Plate 3 · The source decides: pairs alone carry no coherent phase bit; one link gives a chart of four", 16, weight="bold")
b += text(20, 52, "Lines join things that are other. A chart: independent things, all other to each other (the setting of COHERENT-CONTACT-COVER).", 12, fill="#4a4f57")
import math
def ring(W, cx, cy, R, hi):
    pos = {v: (cx + R*math.cos(2*math.pi*i/len(W) - math.pi/2), cy + R*math.sin(2*math.pi*i/len(W) - math.pi/2)) for i, v in enumerate(W)}
    s = ""
    for u, v in itertools.combinations(W, 2):
        if B(u, v):
            strong = u in hi and v in hi
            s += f'<line x1="{pos[u][0]:.1f}" y1="{pos[u][1]:.1f}" x2="{pos[v][0]:.1f}" y2="{pos[v][1]:.1f}" stroke="{"#c2410c" if strong else "#c9ccd1"}" stroke-width="{3 if strong else 1}"/>\n'
    for v in W:
        s += f'<circle cx="{pos[v][0]:.1f}" cy="{pos[v][1]:.1f}" r="13" fill="{"#c2410c" if v in hi else "#ffffff"}" stroke="#1d1f23"/>\n'
        s += text(f"{pos[v][0]:.1f}", f"{pos[v][1] + 4:.1f}", str(v), 10, "middle", fill="#ffffff" if v in hi else "#1d1f23")
    return s
b += ring([1, 2, 3, 4, 8, 12], 210, 230, 120, [1, 2]) + text(210, 390, "two pairs alone: 6 things; largest chart 2 (one contact)", 13, "middle", "bold")
b += ring(list(range(1, 16)), 610, 230, 140, [1, 2, 7, 11]) + text(610, 390, "one link: 15 things; chart {1, 2, 7, 11}: 384 literal / 192 signed", 13, "middle", "bold")
p3 = svg(820, 410, b, "Plate 3: the source decides the coherent bit")
# plate 4: the four obligations of the handoff
rows = [("Progress / actual occurrence", "not forced", "countermodel: a stopped world keeps every present reading (Lincoln Happen; Origin 60, weakest monotone promise, supplied)"),
        ("Source identity / attachment", "record needed", "derived: the coherent class is a function of the parents' cross comparisons, not of what they made (same_made_three_classes)"),
        ("Lawful signed reference and control", "supplied", "the unit lifts, literal enactment and the two-sector comparator are hypotheses of the two proofs; the shadow cannot see the sign"),
        ("Source that can carry it", "linked start", "derived: pairs alone give charts of two (no bit); m − 1 links give charts of 2m (Lean: m = 2, and charts of 4 and 6; scan: m = 1 to 4)"),
        ("Time / measure", "open (other lane)", "ELLIS-measure and least-gap selection are the framework session's part of this lane")]
b = text(20, 30, "Plate 4 · The handoff's obligations, as far as this step reaches", 16, weight="bold")
for i, (o, s, d) in enumerate(rows):
    y = 60 + 62*i
    b += f'<rect x="20" y="{y}" width="780" height="54" rx="6" fill="#f4f5f7"/>\n' + text(32, y + 22, o, 14, weight="bold") + text(32, y + 42, d, 11, fill="#4a4f57")
    b += text(790, y + 22, s, 13, "end", "bold", "#c2410c" if s in ("not forced", "supplied") else "#6b7079" if s.startswith("open") else "#2a7f62")
p4 = svg(820, 380, b, "Plate 4: obligations")
# plate 5: a cycle of contacts (step 236)
b = text(20, 30, "Plate 5 · A triangle of contacts: the sign needs the cycle's holonomy, not only order and comparisons", 16, weight="bold")
b += text(20, 52, "Parents x, y, z all other to each other. W1 = e0 e1 e0 e2 and W2 = e2 e0 e1 e0: the same calls, the same signed action (Lean: twisted, untwisted).", 12, fill="#4a4f57")
b += text(20, 68, "Holonomy = product of −a·b over the three contacts. An ordinary signed readout sees it: the loop (e0 e1 e2)^k acts as nothing first at k = 4 or at k = 2.", 12, fill="#4a4f57")
for i, (signs, hol, lam, grp, k) in enumerate(((("+", "+"), "−1", "W1 = −W2", 24, 4), (("+", "−"), "+1", "W1 = +W2", 6, 2))):
    x0 = 30 + 400*i; P = {"x": (x0 + 60, 300), "y": (x0 + 300, 300), "z": (x0 + 180, 110)}
    col = "#2f5d9e" if hol == "−1" else "#2a7f62"
    b += f'<rect x="{x0 - 10}" y="84" width="380" height="300" rx="8" fill="#f4f5f7" stroke="{col}" stroke-width="3"/>\n'
    for (u, v, name, cu, cv) in (("x", "y", "e0", "+", "+"), ("y", "z", "e1", "+", "+"), ("x", "z", "e2", signs[0], signs[1])):
        (x1, y1), (x2, y2) = P[u], P[v]
        b += f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="#1d1f23" stroke-width="2"/>\n'
        mx, my = (x1 + x2) / 2, (y1 + y2) / 2
        mx, my = {"e0": (mx, my + 24), "e2": (mx - 62, my), "e1": (mx + 62, my)}[name]
        b += text(f"{mx:.0f}", f"{my:.0f}", f"{name} = {cu}{u} {cv}{v}", 13, "middle", "bold", "#c2410c" if (name == "e2" and cv == "−") else "#1d1f23")
    for n, (px, py) in P.items():
        b += f'<circle cx="{px}" cy="{py}" r="18" fill="#ffffff" stroke="#1d1f23" stroke-width="2"/>\n' + text(px, py + 5, n, 15, "middle", "bold")
    b += text(x0 + 180, 345, f"holonomy {hol}:  {lam}", 15, "middle", "bold", col)
    b += text(x0 + 180, 368, f"{grp} signed actions; (e0 e1 e2)^k trivial first at k = {k}", 12, "middle", fill="#4a4f57")
p5 = svg(820, 400, b, "Plate 5: a cycle of contacts")
os.makedirs("plates", exist_ok=True)
for name, s in (("01-criterion.svg", p1), ("02-same-made.svg", p2), ("03-source.svg", p3), ("04-obligations.svg", p4), ("05-cycle.svg", p5)):
    open(os.path.join("plates", name), "w").write(s)
print("plates written")
