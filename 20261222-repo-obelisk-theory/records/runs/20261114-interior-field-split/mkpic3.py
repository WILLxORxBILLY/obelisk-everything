"""Three slice panels from dumped rest states (n=12): sharpening at gain 4, softening at gain 4, softening at gain 1.8. Scratch."""
def load(fn):
    E, Q, R = {}, {}, {}
    for line in open(fn):
        f = line.split()
        if f[0] == 'E': E[(int(f[1]), int(f[2]))] = float(f[3])
        elif f[0] == 'Q': Q[(int(f[1]), int(f[2]))] = float(f[3])
        else: R[int(f[1])] = float(f[2])
    return E, Q, R
n = 12; S = 180.0; w = S/n; y0 = 60.0
panels = [("Sharpening, gain 4", load("d3_sharp4.txt"), 40.0), ("Softening, gain 4", load("d3_soft4.txt"), 250.0), ("Softening, gain 1.8", load("d3_soft18.txt"), 460.0)]
f1 = lambda v: ("%.1f" % v).rstrip('0').rstrip('.')
out = ['<svg width="100%" viewBox="0 0 680 330" role="img">',
       '<title>Rest states of the outside places and the inside field under the two signs of the split</title>',
       '<desc>Three slices through the cone. Sharpening at gain 4: the outside is brightest next to the top point A and the surface sends back most there. Softening at gain 4: the outside is darkest next to A and brightest at the rim, and the surface sends back most at the rim. Softening at gain 1.8: the outside next to A is dark and only the part toward the rim is lit. In all three the inside field is fullest next to A.</desc>']
for name, (E, Q, R), x0 in panels:
    emax = max(E.values()); qmax = max(Q.values())
    out.append(f'<text class="th" x="{f1(x0 + S/2)}" y="36" text-anchor="middle">{name}</text>')
    cells = []
    for (i, j), v in sorted(E.items()):
        op = round(0.92*v/emax, 2)
        if op < 0.02: continue
        if j < i: cells.append(f'<path d="M{f1(x0 + i*w)} {f1(y0 + j*w)}h{f1(w)}v{f1(w)}h-{f1(w)}z" fill-opacity="{op}"/>')
        else: cells.append(f'<path d="M{f1(x0 + i*w)} {f1(y0 + i*w)}h{f1(w)}v{f1(w)}z" fill-opacity="{op}"/>')
    out.append('<g fill="#2a78d6">' + "".join(cells) + '</g>')
    cells = []
    for (i, j), v in sorted(Q.items()):     # twin cell: radius band j, depth band i
        op = round(0.92*v/qmax, 2)
        if op < 0.02: continue
        if j < i: cells.append(f'<path d="M{f1(x0 + j*w)} {f1(y0 + i*w)}h{f1(w)}v{f1(w)}h-{f1(w)}z" fill-opacity="{op}"/>')
        else: cells.append(f'<path d="M{f1(x0 + i*w)} {f1(y0 + i*w)}v{f1(w)}h{f1(w)}z" fill-opacity="{op}"/>')
    out.append('<g fill="#eb6834">' + "".join(cells) + '</g>')
    out.append(f'<rect x="{f1(x0)}" y="{f1(y0)}" width="{f1(S)}" height="{f1(S)}" fill="none" stroke="#888780" stroke-width="0.5"/>')
    segs = "".join(f'<line x1="{f1(x0 + k*w)}" y1="{f1(y0 + k*w)}" x2="{f1(x0 + (k+1)*w)}" y2="{f1(y0 + (k+1)*w)}" stroke-width="{f1(0.6 + 6.0*R[k])}"/>' for k in range(n))
    out.append('<g stroke="#888780">' + segs + '</g>')
    out.append(f'<text class="ts" x="{f1(x0)}" y="{f1(y0 - 6)}">A</text>')
    out.append(f'<text class="ts" x="{f1(x0 + S)}" y="{f1(y0 + S + 16)}" text-anchor="end">rim</text>')
    out.append(f'<text class="ts" x="{f1(x0)}" y="{f1(y0 + S + 16)}">centre line</text>')
ly = 290
out.append(f'<rect x="40" y="{ly - 10}" width="12" height="12" fill="#2a78d6" fill-opacity="0.9"/><text class="ts" x="58" y="{ly}">outside: what each place sends</text>')
out.append(f'<rect x="252" y="{ly - 10}" width="12" height="12" fill="#eb6834" fill-opacity="0.9"/><text class="ts" x="270" y="{ly}">inside field</text>')
out.append(f'<line x1="356" y1="{ly - 4}" x2="380" y2="{ly - 4}" stroke="#888780" stroke-width="5"/><text class="ts" x="388" y="{ly}">surface: thicker = sends back more</text>')
out.append(f'<text class="ts" x="40" y="{ly + 22}">Each panel is shaded against its own brightest cell.</text>')
out.append('</svg>')
svg = "".join(out).replace('fill-opacity="0.', 'fill-opacity=".'); open('pic3.svg', 'w').write(svg); print(len(svg), "chars")
for name, (E, Q, R), x0 in panels:
    print(name, "| E at surface by band:", " ".join("%.2f" % E[(k, k)] for k in range(n)), "| R:", " ".join("%.2f" % R[k] for k in range(n)), "| Q at surface:", " ".join("%.2f" % Q[(k, k)] for k in range(n)))
