# Framework session, Jan 2, 2027: draws PLATE-weight.svg from weight_scan.log.
import os, re
HERE = os.path.dirname(os.path.abspath(__file__))
log = open(os.path.join(HERE, "weight_scan.log")).read()
rows = re.findall(r"^  (\S.*?)\s+readers\s+(\d+), one orbit of turns (\w+), charged\s+\d+, symmetries of the start\s+(\d+), their orbits on readers\s+\d+ \(free weights\s+(\d+)\)", log, re.M)
total = re.search(r"by the start's symmetries alone: (\d+) in all", log).group(1)
kept_rows = dict(re.findall(r"^  (\S.*?)\s+free weights: nothing kept \d+; one start item kept (\d+);", log, re.M))
kept_total = re.search(r"one start item kept: free weights (\d+) in all", log).group(1)
W, H = 1040, 520
out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" font-family="Helvetica, Arial, sans-serif">',
       f'<rect width="{W}" height="{H}" fill="#ffffff"/>',
       '<text x="28" y="40" font-size="21" fill="#111827" font-weight="bold">The weight on readers: how many weights are left free (corrected)</text>',
       '<text x="28" y="64" font-size="13" fill="#4b5563">Free weights = orbits of readers, less one. Under the start\'s own symmetries many are left; under the turns none.</text>']
x0, y0, bw, bh, gap = 190, 100, 330, 22, 14
vmax = max(int(r[4]) for r in rows)
out.append(f'<text x="{x0}" y="{y0 - 12}" font-size="11" fill="#374151">blue: the start\'s own symmetries; orange: turns, one item kept; dot: turns, none kept (0)</text>')
for k, (name, readers, one, syms, free) in enumerate(rows):
    y = y0 + k * (bh + gap); f = int(free); w = max(2, round(bw * f / vmax))
    out.append(f'<text x="{x0 - 10}" y="{y + 15}" font-size="13" fill="#111827" text-anchor="end">{name} ({readers} readers)</text>')
    out.append(f'<rect x="{x0}" y="{y}" width="{w}" height="{bh}" rx="4" fill="#2f5d9e"/>')
    out.append(f'<text x="{x0 + w + 8}" y="{y + 15}" font-size="13" fill="#111827">{f}</text>')
    out.append(f'<text x="{x0 + w + 40}" y="{y + 15}" font-size="12" fill="#c2410c">{kept_rows[name]} with one kept</text>')
    kf = int(kept_rows[name]); kw = max(2, round(bw * kf / vmax))
    out.append(f'<rect x="{x0}" y="{y + bh - 7}" width="{kw}" height="7" rx="2" fill="#c2410c"/>')
    out.append(f'<circle cx="{x0 - 2}" cy="{y + bh / 2}" r="4" fill="#ffffff" stroke="#9a3412" stroke-width="2"/>')
yb = y0 + len(rows) * (bh + gap) + 10
out.append(f'<text x="28" y="{yb + 8}" font-size="13" fill="#111827">142 linked starts of 2 to 6 items: {int(total):,} free under their own symmetries; 0 under the turns with nothing kept; {int(kept_total):,} with one item kept.</text>')
out.append(f'<text x="28" y="{yb + 28}" font-size="12" fill="#4b5563">Readers: start items and made things, told apart by meaning and sign only (step 116; run 92).</text>')
out.append(f'<text x="28" y="{yb + 46}" font-size="12" fill="#4b5563">Counts: weight_scan.py. Lean: ReaderWeight.lean.</text>')
# the bare pair
cx, cy = 820, 250
pts = {"x": (cx - 110, cy + 80), "y": (cx + 110, cy + 80), "x + y": (cx, cy - 100)}
out.append(f'<text x="{cx}" y="100" font-size="15" fill="#111827" text-anchor="middle" font-weight="bold">The smallest case: the bare pair</text>')
def line(a, b, label, color, dx, dy):
    (x1, y1), (x2, y2) = pts[a], pts[b]
    out.append(f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{color}" stroke-width="2"/>')
    out.append(f'<text x="{(x1 + x2) / 2 + dx}" y="{(y1 + y2) / 2 + dy}" font-size="12" fill="{color}" text-anchor="middle">{label}</text>')
line("y", "x + y", "turn by x", "#2f5d9e", 58, 0)
line("x", "x + y", "turn by y", "#2f5d9e", -58, 0)
line("x", "y", "the start's own symmetry", "#9a3412", 0, 22)
for name, (px, py) in pts.items():
    out.append(f'<circle cx="{px}" cy="{py}" r="24" fill="#f3f4f6" stroke="#111827" stroke-width="2"/>')
    out.append(f'<text x="{px}" y="{py + 5}" font-size="14" fill="#111827" text-anchor="middle">{name}</text>')
out.append(f'<text x="{cx}" y="{cy + 150}" font-size="13" fill="#9a3412" text-anchor="middle">kept by the start\'s symmetry: 1/4, 1/4, 1/2 (and many more)</text>')
out.append(f'<text x="{cx}" y="{cy + 172}" font-size="13" fill="#2f5d9e" text-anchor="middle">kept by both turns: 1/3, 1/3, 1/3 only</text>')
out.append(f'<text x="{cx}" y="{cy + 194}" font-size="12" fill="#4b5563" text-anchor="middle">with x kept (a record): a, (1 - a)/2, (1 - a)/2 for any a; the coin stays</text>')
out.append(f'<text x="{cx}" y="{cy + 214}" font-size="12" fill="#4b5563" text-anchor="middle">Lean: pair_turns_force, record_frees_weight, record_keeps_coin</text>')
out.append('</svg>')
open(os.path.join(HERE, "PLATE-weight.svg"), "w").write("\n".join(out) + "\n")
