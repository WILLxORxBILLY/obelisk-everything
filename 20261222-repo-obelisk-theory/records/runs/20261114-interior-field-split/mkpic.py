"""Build the two-panel slice picture (sharpening | softening) from the dumped rest states. Scratch."""
def load(fn):
    E, Q, R = {}, {}, {}
    for line in open(fn):
        f = line.split()
        if f[0] == 'E': E[(int(f[1]), int(f[2]))] = float(f[3])
        elif f[0] == 'Q': Q[(int(f[1]), int(f[2]))] = float(f[3])
        else: R[int(f[1])] = float(f[2])
    return E, Q, R
n = 12; S = 252.0; w = S/n
panels = [("Sharpening", load("d_sharp.txt"), 40.0), ("Softening", load("d_soft.txt"), 388.0)]
emax = max(max(p[1][0].values()) for p in panels); qmax = max(max(p[1][1].values()) for p in panels)
out = ['<svg viewBox="0 0 680 380" xmlns="http://www.w3.org/2000/svg" role="img">',
       '<title>Rest state of the outside places and the inside field, for the two signs of the split</title>',
       '<desc>Two slices through the cone. Under sharpening the outside is brightest next to A and the surface sends back most there. Under softening the outside is darkest next to A and brightest at the rim. In both the inside field is fullest next to A.</desc>']
for name, (E, Q, R), x0 in panels:
    y0 = 58.0
    out.append(f'<text class="th" x="{x0 + S/2:.0f}" y="24" text-anchor="middle">{name}</text>')
    for (i, j), v in E.items():
        op = 0.08 + 0.88*v/emax
        if j < i: out.append(f'<rect x="{x0 + i*w:.1f}" y="{y0 + j*w:.1f}" width="{w:.1f}" height="{w:.1f}" fill="#2a78d6" fill-opacity="{op:.2f}"/>')
        else: out.append(f'<path d="M{x0 + i*w:.1f} {y0 + i*w:.1f}L{x0 + (i+1)*w:.1f} {y0 + i*w:.1f}L{x0 + (i+1)*w:.1f} {y0 + (i+1)*w:.1f}Z" fill="#2a78d6" fill-opacity="{op:.2f}"/>')
    for (i, j), v in Q.items():     # twin: radius band j, depth band i
        op = 0.06 + 0.9*v/qmax
        if j < i: out.append(f'<rect x="{x0 + j*w:.1f}" y="{y0 + i*w:.1f}" width="{w:.1f}" height="{w:.1f}" fill="#eb6834" fill-opacity="{op:.2f}"/>')
        else: out.append(f'<path d="M{x0 + i*w:.1f} {y0 + i*w:.1f}L{x0 + i*w:.1f} {y0 + (i+1)*w:.1f}L{x0 + (i+1)*w:.1f} {y0 + (i+1)*w:.1f}Z" fill="#eb6834" fill-opacity="{op:.2f}"/>')
    for k in range(n):
        out.append(f'<line x1="{x0 + k*w:.1f}" y1="{y0 + k*w:.1f}" x2="{x0 + (k+1)*w:.1f}" y2="{y0 + (k+1)*w:.1f}" stroke="#888780" stroke-width="{0.6 + 6.0*R[k]:.1f}" stroke-linecap="butt"/>')
    out.append(f'<rect x="{x0:.1f}" y="{y0:.1f}" width="{S:.1f}" height="{S:.1f}" fill="none" stroke="#888780" stroke-width="0.5"/>')
    out.append(f'<text class="ts" x="{x0 - 6:.0f}" y="{y0 + 4:.0f}" text-anchor="end">A</text>')
    out.append(f'<text class="ts" x="{x0 + S + 6:.0f}" y="{y0 + S + 4:.0f}">rim</text>')
    out.append(f'<text class="ts" x="{x0 + S*0.70:.0f}" y="{y0 + S*0.22:.0f}" text-anchor="middle">outside</text>')
    out.append(f'<text class="ts" x="{x0 + S*0.27:.0f}" y="{y0 + S*0.80:.0f}" text-anchor="middle">inside</text>')
    out.append(f'<text class="ts" x="{x0:.0f}" y="{y0 + S + 18:.0f}">centre line</text>')
ly = 356
out.append(f'<rect x="40" y="{ly-10}" width="12" height="12" fill="#2a78d6" fill-opacity="0.85"/><text class="ts" x="58" y="{ly}">what each outside place sends</text>')
out.append(f'<rect x="262" y="{ly-10}" width="12" height="12" fill="#eb6834" fill-opacity="0.85"/><text class="ts" x="280" y="{ly}">inside field</text>')
out.append(f'<line x1="386" y1="{ly-4}" x2="410" y2="{ly-4}" stroke="#888780" stroke-width="5"/><text class="ts" x="418" y="{ly}">surface: thicker = sends back more</text>')
out.append('</svg>')
open('pic.svg', 'w').write("".join(out)); print(len("".join(out)), "chars; emax", round(emax, 3), "qmax", round(qmax, 3))
