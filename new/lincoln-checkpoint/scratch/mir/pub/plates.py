# writes plates/who-acts.svg from the numbers in logs/mirror.log (the numbers are typed here and checked against that log)
import os
os.makedirs('plates', exist_ok=True)
W, H = 904, 540; o = []
def T(x, y, s, sz=13.5, c='#191919', w=400, a='start'): o.append(f'<text x="{x}" y="{y}" font-size="{sz}" fill="{c}" font-weight="{w}" text-anchor="{a}">{s}</text>')
o.append(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" role="img" aria-label="Who acts next" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="{W}" height="{H}" fill="#ffffff"/>')
T(28, 38, 'Who acts next? Where the constructions force it, and where a choice must be put in', 19, w=600)
T(28, 60, 'A law written in the constructions, not in names, goes with every symmetry. So it can only pick an act that every symmetry keeps.', 13.5, '#666666')
def tree(cx, top, l, r, lab):
    o.append(f'<rect x="{cx-120}" y="{top}" width="240" height="150" rx="8" fill="#f4f4f4"/>')
    o.append(f'<line x1="{cx}" y1="{top+48}" x2="{cx-45}" y2="{top+100}" stroke="#191919" stroke-width="2"/><line x1="{cx}" y1="{top+48}" x2="{cx+45}" y2="{top+100}" stroke="#191919" stroke-width="2"/>')
    o.append(f'<circle cx="{cx}" cy="{top+44}" r="9" fill="#191919"/>')
    for x, s in ((cx - 45, l), (cx + 45, r)):
        o.append(f'<circle cx="{x}" cy="{top+108}" r="15" fill="{"#257de0" if s == "x" else "#f47230"}"/>'); T(x, top + 113, s, 14, '#ffffff', 600, 'middle')
    T(cx, top + 28, lab, 13.5, '#191919', 600, 'middle'); T(cx - 45, top + 142, 'first', 12, '#666666', 400, 'middle'); T(cx + 45, top + 142, 'second', 12, '#666666', 400, 'middle')
tree(170, 84, 'x', 'y', 'first act [x, y]'); tree(520, 84, 'y', 'x', 'its mirror [y, x]')
o.append('<defs><marker id="a" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0,0 L10,5 L0,10 z" fill="#191919"/></marker></defs>')
o.append('<path d="M 300 160 L 390 160" stroke="#191919" stroke-width="2" marker-end="url(#a)"/><path d="M 390 172 L 300 172" stroke="#191919" stroke-width="2" marker-end="url(#a)"/>')
T(345, 150, 'swap x, y', 12, '#666666', 400, 'middle')
for i, s in enumerate(['x and y alone (old in this', 'collection: round 48, step 314):', 'no thing is its own mirror, so', 'the first act needs a name.', 'New: after it none is needed,', 'if the order of making is kept.', 'Up to names there is one run', 'for each law. Which law: open.']):
    T(668, 104 + i * 19, s, 13, '#191919', 600 if i in (0, 4) else 400)
T(28, 270, 'The price of one act at a time, for any symmetry G that keeps the laws (Mathlib, ChainRound.total)', 15, w=600)
T(28, 294, '|G| = (alternatives at act 1) × (alternatives at act 2) × … × |symmetry left|.   A run that makes everything pays exactly log2 |G| bits.', 13)
T(28, 316, 'What is put in must have at least |G| values, and must itself be a name (AuditChain). x and y, places named: |G| = 2, one bit, at the first act.', 13, '#666666')
T(28, 356, 'The midnight question: 1,232 agreeing pairs whose forced sets do not contain one another', 15, w=600)
def bar(y, lab, parts):
    x0, wd = 180, 690; tot = sum(n for n, _, _ in parts); x = x0
    T(28, y + 19, lab, 13.5)
    for n, col, txt in parts:
        w = wd * n / tot; o.append(f'<rect x="{x+1:.1f}" y="{y}" width="{w-2:.1f}" height="28" rx="4" fill="{col}"/>')
        if w > 60: T(x + 8, y + 19, f'{n:,}', 12.5, '#ffffff', 600)
        x += w
bar(372, 'sides named', [(704, '#257de0', ''), (432, '#8a8a8a', ''), (96, '#f47230', '')])
bar(412, 'sides unnamed', [(704, '#257de0', ''), (528, '#f47230', '')])
T(28, 466, 'Symmetry: the 384 maps of the questions. Blue, 704: just one productive send is kept by every symmetry of the pair, so every law', 12, '#191919')
T(28, 484, 'in the constructions sends it: the side with one new answer sends first. Gray, 432: one new answer on each side; both sends', 12, '#191919')
T(28, 502, 'are kept, and a law must choose the side. Orange: no send is kept (96 with sides named; 528 with sides unnamed, where the', 12, '#191919')
T(28, 520, 'side swap is a symmetry too). Then one act at a time needs a choice that no law in the constructions can make.', 12, '#191919')
# one new answer on each side; both sends are kept, and a law must choose the side. Orange: no send is kept (96 with sides named;', 12, '#191919')
#T(28, 506, '528 with sides unnamed, where the side swap is a symmetry too): one act at a time then needs a choice that no law in the constructions can make.', 12, '#191919')
o.append('</svg>'); open('plates/who-acts.svg', 'w').write(''.join(o))
log = open('logs/mirror.log').read()
for n in ('incomparable forced sets: 1232', 'must choose among them 432', 'no law can pick one 96', 'every law in the constructions picks it 704', 'none kept 528 | one kept 704', '[(1.0, 1)]'):
    assert n in log, n
print('plate written; its numbers are in logs/mirror.log')
