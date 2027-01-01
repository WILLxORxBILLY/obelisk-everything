"""Write PHASE-CROSS.svg (static plate) and phase-cross.html (interactive) from gen10.py's algebra.  Agent-written, 2027-01-01."""
import itertools, json, html
src = open('gen10.py').read().split('OUT = []')[0]; exec(src)
gn = ['x', 'y', 'z', 'w']
def fmt(A):
    t = []
    for m, c in sorted(A.items(), key=lambda kv: (len(kv[0]), kv[0])):
        mono = ''.join(gn[i] for i in m) or '1'; c2 = c / 2
        t.append(('+' if c2 > 0 else '-') + ('' if abs(c2) == 1 else str(abs(c2))) + mono)
    s = ' '.join(t); return s[1:] if s.startswith('+') else s
cells = []
for M in itertools.product((0, 1), repeat=4):
    C = anti(4)
    for (i, j), m in zip(((0, 2), (0, 3), (1, 2), (1, 3)), M): C[i][j] = C[j][i] = m
    C5 = [r + [0] for r in C] + [[0]*5]; C5[4][0] = C5[0][4] = 1
    U = {'U': contact(0, 1, 1, 1), 'V': contact(2, 1, 3, 1)}
    a, b = word('UV', U, C), word('VU', U, C)
    s4 = act('UV', U, C, 4) == act('VU', U, C, 4); s5 = act('UV', U, C5, 5) == act('VU', U, C5, 5)
    cls = 'chart' if key(b) == key(neg(a)) else 'silent' if key(b) == key(a) else 'twist' if s4 else 'visible'
    cells.append(dict(M=''.join(map(str, M)), cls=cls, UV=fmt(a), VU=fmt(b), same4=int(s4), same5=int(s5)))
COL = {'visible': '#257de0', 'silent': '#f47230', 'chart': '#00b894', 'twist': '#f2a600'}
TAG = {'visible': 'V', 'silent': 'S', 'chart': 'C', 'twist': 'T'}
LAB = {'visible': 'conjugation sees the order (12)', 'silent': 'silent sides: VU = UV (1)',
       'chart': 'common chart: VU = -UV (1)', 'twist': 'bare fixture only: VU = c UV, c = -/+xyzw central (2)'}
# static plate
W, H = 960, 470; o = []
o.append(f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" font-family="Helvetica,Arial,sans-serif">')
o.append(f'<rect width="{W}" height="{H}" fill="#ffffff"/>')
o.append('<text x="24" y="34" font-size="18" fill="#1a1a1a">Same multiset, two orders: U V against V U over the 16 cross matrices</text>')
o.append('<text x="24" y="56" font-size="12" fill="#555">U = (x+y)/r2, V = (z+w)/r2; x|y and z|w anticommute. Row = (m11 x|z, m12 x|w), column = (m21 y|z, m22 y|w); 1 = anticommute.</text>')
x0, y0, s = 90, 100, 66
for k, c in enumerate(cells):
    r, q = divmod(k, 4); X = x0 + q*(s+2); Y = y0 + r*(s+2)
    o.append(f'<rect x="{X}" y="{Y}" width="{s}" height="{s}" rx="4" fill="{COL[c["cls"]]}"/>')
    o.append(f'<text x="{X+s/2}" y="{Y+s/2-2}" font-size="20" text-anchor="middle" fill="#ffffff" font-weight="bold">{TAG[c["cls"]]}</text>')
    o.append(f'<text x="{X+s/2}" y="{Y+s/2+18}" font-size="11" text-anchor="middle" fill="#ffffff">{c["M"]}</text>')
for q, lab in enumerate(('00', '01', '10', '11')):
    o.append(f'<text x="{x0+q*(s+2)+s/2}" y="{y0-8}" font-size="11" text-anchor="middle" fill="#555">{lab}</text>')
    o.append(f'<text x="{x0-10}" y="{y0+q*(s+2)+s/2+4}" font-size="11" text-anchor="end" fill="#555">{lab}</text>')
o.append(f'<text x="{x0+2*(s+2)}" y="{y0-24}" font-size="11" text-anchor="middle" fill="#555">m21 m22</text>')
o.append(f'<text x="{x0-44}" y="{y0-8}" font-size="11" fill="#555">m11 m12</text>')
lx = 400; ly = 110
for i, k in enumerate(('chart', 'silent', 'twist', 'visible')):
    o.append(f'<rect x="{lx}" y="{ly+i*28-12}" width="16" height="16" rx="3" fill="{COL[k]}"/>')
    o.append(f'<text x="{lx+24}" y="{ly+i*28+1}" font-size="12" fill="#1a1a1a">{TAG[k]}: {html.escape(LAB[k])}</text>')
notes = ['One witness grade t (anticommutes with x only) makes the ambient nondegenerate:',
         'then one signed action holds exactly for C and S, as the handoff states.',
         'C: which order occurred needs a supplied reference word (comparator).',
         'S: the two orders are one operator; an order record can only be supplied.',
         'T: the factor is a central element, not a sign; no comparator sector empties.',
         'Checked: 34 judgments in Common_8_Phase.obl; matrix replay agrees.']
for i, t in enumerate(notes): o.append(f'<text x="{lx}" y="{ly+130+i*20}" font-size="12" fill="#333">{html.escape(t)}</text>')
o.append(f'<text x="24" y="{H-18}" font-size="11" fill="#777">Agent-written 2027-01-01, lane claude/turok-files. Source: gen10.py (exact charge-word products). No probability, clock, metric or Hilbert space.</text>')
o.append('</svg>'); open('PHASE-CROSS.svg', 'w').write('\n'.join(o) + '\n')
# interactive page
data = json.dumps(cells)
page = f'''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>Common_8: two orders over 16 cross matrices</title>
<style>
.viz-root{{--surface-1:#fff;--text-primary:#1a1a1a;--text-secondary:#5c5c5c;font-family:Helvetica,Arial,sans-serif;background:var(--surface-1);color:var(--text-primary);padding:20px;max-width:900px}}
@media (prefers-color-scheme: dark){{.viz-root{{--surface-1:#191919;--text-primary:#efefef;--text-secondary:#9c9c9c}}}}
.grid{{display:grid;grid-template-columns:repeat(4,72px);gap:2px;margin:8px 0 0 60px}}
.cell{{height:72px;border-radius:4px;display:flex;flex-direction:column;align-items:center;justify-content:center;color:#fff;cursor:pointer;border:2px solid transparent}}
.cell:hover,.cell:focus{{border-color:var(--text-primary);outline:none}}
.cell b{{font-size:20px}} .cell span{{font-size:11px}}
.row{{display:flex;gap:28px;flex-wrap:wrap}} .legend div{{margin:6px 0;font-size:13px}} .sw{{display:inline-block;width:14px;height:14px;border-radius:3px;vertical-align:-2px;margin-right:6px}}
#detail{{font-size:13px;line-height:1.6;min-height:120px;margin-top:10px}} code{{font-size:12px}}
table{{border-collapse:collapse;font-size:12px;margin-top:16px}} td,th{{border-bottom:1px solid #8884;padding:3px 8px;text-align:left}}
p.s{{color:var(--text-secondary);font-size:12px}}
</style></head><body><div class="viz-root">
<h2>Same multiset, two orders: UV against VU</h2>
<p class="s">U = (x+y)/&radic;2, V = (z+w)/&radic;2. Rows: (m11 = x|z, m12 = x|w). Columns: (m21 = y|z, m22 = y|w). 1 = anticommute. Hover or focus a cell. Values are from gen10.py, exact charge-word products; the common factor 1/2 is shown.</p>
<div class="row"><div><div class="grid" id="g"></div></div>
<div class="legend" id="lg"></div></div>
<div id="detail">Select a cell.</div>
<details><summary>Table view</summary><table id="t"><tr><th>M</th><th>class</th><th>UV</th><th>VU</th><th>same action, bare</th><th>same action, with t</th></tr></table></details>
<p class="s">Agent-written 2027-01-01, lane claude/turok-files of the joint handoff (pin 20f037ea). No probability, clock, metric or Hilbert space.</p>
</div><script>
const D={data};const COL={json.dumps(COL)};const TAG={json.dumps(TAG)};const LAB={json.dumps(LAB)};
const g=document.getElementById('g'),det=document.getElementById('detail'),t=document.getElementById('t'),lg=document.getElementById('lg');
for(const k of ['chart','silent','twist','visible'])lg.insertAdjacentHTML('beforeend',`<div><span class="sw" style="background:${{COL[k]}}"></span><b>${{TAG[k]}}</b> ${{LAB[k]}}</div>`);
const say={{chart:'Same signed action; the literal operators differ by the sign -1. Which order occurred needs the comparator with a supplied reference word.',silent:'Same signed action and the same operator. No readout of the effect can tell the orders apart: an order record here is supplied, not derived.',twist:'On the bare 4-mark fixture the signed actions agree, but VU = c UV with c central and not a sign. A witness grade t separates them; without it no conjugation readout does.',visible:'The signed actions differ: ordinary conjugation already records the order. No phase is needed.'}};
D.forEach(c=>{{const e=document.createElement('div');e.className='cell';e.tabIndex=0;e.style.background=COL[c.cls];e.innerHTML=`<b>${{TAG[c.cls]}}</b><span>${{c.M}}</span>`;
const show=()=>det.innerHTML=`<b>M = ${{c.M}}</b> (${{LAB[c.cls]}})<br>UV = <code>${{c.UV}}</code><br>VU = <code>${{c.VU}}</code><br>same signed action, bare fixture: ${{c.same4?'yes':'no'}}; with witness t: ${{c.same5?'yes':'no'}}<br>${{say[c.cls]}}`;
e.onmouseenter=show;e.onfocus=show;g.appendChild(e);t.insertAdjacentHTML('beforeend',`<tr><td>${{c.M}}</td><td>${{TAG[c.cls]}}</td><td><code>${{c.UV}}</code></td><td><code>${{c.VU}}</code></td><td>${{c.same4}}</td><td>${{c.same5}}</td></tr>`)}});
</script></body></html>'''
open('phase-cross.html', 'w').write(page)
print({k: sum(1 for c in cells if c['cls'] == k) for k in COL})
