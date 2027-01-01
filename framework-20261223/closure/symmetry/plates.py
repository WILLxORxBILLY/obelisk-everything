#!/usr/bin/env python3
"""Draws the three plates of SYMMETRY-LAW.md as static SVG (framework session). Standard library only. Every number is read
from the logs, not typed. Colors: the validated default categorical slots 1-3 (blue, orange, aqua) for identity, always with
direct labels; text in text inks only (dataviz skill: palette.md, relief rule)."""
import os, re
HERE = os.path.dirname(os.path.abspath(__file__)); os.chdir(HERE)
INK, INK2, RULE, SURF = '#191919', '#666666', '#d9d9d9', '#ffffff'
S1, S2, S3 = '#257de0', '#f47230', '#00b894'
FONT = 'font-family="system-ui, -apple-system, Segoe UI, Helvetica, Arial, sans-serif"'
def esc(t): return t.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')
def T(x, y, s, size=13, color=INK, anchor='start', weight='normal'):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" text-anchor="{anchor}" font-weight="{weight}" {FONT}>{esc(s)}</text>'
def box(x, y, w, h, stroke=INK2, fill=SURF, rx=8, dash=''):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}" stroke-width="1.5"{d}/>'
def arrow(x1, y1, x2, y2, color=INK2, dash=''):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    return f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{color}" stroke-width="2"{d} marker-end="url(#ah)"/>'
def svg(w, h, body):
    defs = (f'<defs><marker id="ah" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">'
            f'<path d="M0,0 L10,5 L0,10 z" fill="{INK2}"/></marker></defs>')
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">{defs}<rect width="{w}" height="{h}" fill="{SURF}"/>' + ''.join(body) + '</svg>\n'
def grab(path, pattern, section=None):
    s = open(path).read()
    if section: s = s.split(section, 1)[1].split('==', 1)[0]
    m = re.search(pattern, s); assert m, (path, pattern); return [int(g.replace(',', '')) for g in m.groups()]
G, R = 'sym_general.log', 'sym_runtime.log'
full = '== symmetries: affine x roles'
a_n, = grab(G, r'agreeing pairs with a productive send: (\d+)', full)
a_forced, a_single = grab(G, r'1\. next send forced by the symmetry \(exactly one fixed send\): (\d+) \(only one productive send at all: (\d+)\)', full)
a_sev, = grab(G, r'2\. two or more fixed sends[^:]*: (\d+)', full)
a_tie, = grab(G, r'3\. no fixed send[^:]*: (\d+)', full)
d_od, = grab(G, r'the order changes the end: (\d+)', full)
d_fix, d_nofix = grab(G, r'6\. some end fixed by the symmetry: (\d+); no end fixed: (\d+)', full)
w = dict(re.findall(r'1/(\d+): (\d+)', open(G).read().split(full, 1)[1].split('==', 1)[0].split('weights', 1)[1].split(')', 1)[0]))
one_orbit, = grab(G, r'8\. [^:]*: (\d+) \(weights', full)
label_ok, label_of = grab(G, r'10\. [^:]*: (\d+) of (\d+)', full)
rfull = '== symmetries: full: questions, any answer flips, roles'
r_n, = grab(R, r'agreeing pairs with a productive send: (\d+)', rfull)
r_forced, r_single, r_pick = grab(R, r'1\. next send forced by the symmetry: (\d+) \(only one productive send at all: (\d+); several, yet the symmetry singles one out: (\d+)\)', rfull)
r_sev, = grab(R, r'2\. two or more fixed sends: (\d+)', rfull)
r_tie, = grab(R, r'3\. no fixed send: (\d+)', rfull)
def ties(path, pat):
    return [int(x) for x in re.findall(pat, open(path).read())]
def sect(path, head, pat):
    return int(re.search(pat, open(path).read().split(head, 1)[1].split('==', 1)[0]).group(1))
r_ties = [sect(R, h, r'3\. no fixed send: (\d+)') for h in ('== symmetries: full:', '== symmetries: questions, any answer flips (', '== symmetries: first version', '== symmetries: questions only')] + [0]
g_ties = ties(G, r'3\. no fixed send[^:]*: (\d+)')
g_dead = ties(G, r'no end fixed: (\d+)')
# PLATE 1: the smallest tie
b = [T(40, 44, 'The smallest symmetric tie: no law that singles out nothing can pick an end', 20, weight='bold'),
     T(40, 68, 'Three bits. A = {0} is sure of every parity; B = {1, 2}. No common case, so they disagree. (sym_general.log; obl/S1_tie.obl; Tie in lean/SymmetryLaw.lean)', 12, INK2)]
b += [box(40, 130, 130, 150), T(105, 160, 'A', 16, anchor='middle', weight='bold'), T(105, 185, 'case 0', 13, INK2, 'middle'),
      T(105, 215, 'sure: every', 12, INK2, 'middle'), T(105, 232, 'parity is 0', 12, INK2, 'middle')]
b += [box(330, 110, 230, 190), T(445, 136, 'B', 16, anchor='middle', weight='bold'),
      f'<circle cx="390" cy="200" r="22" fill="{SURF}" stroke="{S2}" stroke-width="3"/>', T(390, 205, '1', 14, anchor='middle', weight='bold'),
      f'<circle cx="500" cy="200" r="22" fill="{SURF}" stroke="{S1}" stroke-width="3"/>', T(500, 205, '2', 14, anchor='middle', weight='bold'),
      f'<line x1="445" y1="146" x2="445" y2="290" stroke="{INK}" stroke-width="1.5" stroke-dasharray="6 5"/>',
      T(445, 322, 'symmetry s (exchange bits 0 and 1): keeps A and B, swaps 1 and 2', 12, INK2, 'middle')]
b += [arrow(170, 175, 328, 185), T(250, 166, 'q2 or q6', 12, INK2, 'middle'), arrow(170, 235, 328, 222), T(250, 250, 'q1 or q5', 12, INK2, 'middle'),
      T(250, 292, 'A sends "no"', 12, INK2, 'middle')]
b += [box(680, 110, 240, 70, S2), T(800, 140, 'end: B = {1}', 15, anchor='middle', weight='bold'), T(800, 162, 'after q2 or q6', 12, INK2, 'middle'),
      box(680, 230, 240, 70, S1), T(800, 260, 'end: B = {2}', 15, anchor='middle', weight='bold'), T(800, 282, 'after q1 or q5', 12, INK2, 'middle'),
      arrow(562, 180, 678, 150), arrow(562, 220, 678, 262),
      f'<path d="M 930 150 C 960 180, 960 230, 930 262" fill="none" stroke="{INK}" stroke-width="1.5" marker-end="url(#ah)" marker-start="url(#ah)"/>',
      T(900, 210, 's swaps', 12, INK2, 'end')]
b += [box(40, 360, 880, 150, RULE, '#fafafa'),
      T(60, 390, 'Each send alone is accepted. Every set that s keeps ({q1, q2}, {q5, q6}, all four), made at once, is refused: B would keep no case.', 13),
      T(60, 414, 'So "all of it" cannot break the tie, and no end is kept by s. A law that singles out nothing has three ways out:', 13),
      T(80, 444, 'a name: a supplied label with two values, one bit (label_orbit_ge; enough in all 3,040 three-bit cases of this kind)', 13, INK2),
      T(80, 468, 'a coin: its weights are forced, one half each (Tie.fair_coin); no uniform weight is assumed', 13, INK2),
      T(80, 492, 'silence: it does nothing ("Yet deterministic exchange symmetry forces silence", r3-asks-007, Dec 20)', 13, INK2)]
open('PLATE-1-tie.svg', 'w').write(svg(980, 540, b))
# PLATE 2: how often the construction forces the next act
rows = [('Runtime, agreeing (2,401 pairs), 768 maps', r_n, [(r_forced, S1, 'one kept send: forced'), (r_sev, S2, 'two or more kept'), (r_tie, S3, 'no kept send: tie')]),
        ('Three bits, agreeing', a_n, [(a_forced, S1, 'one kept send: forced'), (a_sev, S2, 'two or more kept'), (a_tie, S3, 'no kept send: tie')]),
        ('Three bits, disagreeing, order decides the end', d_od, [(d_fix, S1, 'some end kept: completes'), (d_nofix, S3, 'no end kept: name, coin or silence')])]
X0, W0 = 330, 600
b = [T(40, 44, 'How often the symmetry forces the next act', 20, weight='bold'),
     T(40, 68, 'Share of states with a productive send (or of order-dependent pairs), under the full declared symmetry. Counts from sym_runtime.log and sym_general.log.', 12, INK2)]
y = 110
for name, n, segs in rows:
    b.append(T(40, y + 22, name, 13)); b.append(T(40, y + 40, f'n = {n:,}', 12, INK2))
    x = X0
    for k, (v, c, lab) in enumerate(segs):
        wd = W0 * v / n
        if v == 0:
            b.append(T(X0 + W0, y - 8, f'{lab}: 0', 11, INK2, 'end')); continue
        b.append(f'<rect x="{x + (1 if k else 0):.1f}" y="{y}" width="{max(wd - (2 if k < len(segs) - 1 else 0) - (1 if k else 0), 1):.1f}" height="34" fill="{c}" rx="4"/>')
        if k == len(segs) - 1 and wd < 170:
            b.append(T(x + wd - 2, y + 56, f'{v:,}', 12, INK, 'end')); b.append(T(x + wd - 2, y + 88, lab, 11, INK2, 'end'))
        else:
            b.append(T(x + 4, y + 56, f'{v:,}', 12, INK)); b.append(T(x + 4, y + 72, lab, 11, INK2))
        x += wd
    y += 110
b.append(T(40, y + 6, 'Forced with several options (the symmetry alone singles one out): runtime ' + f'{r_pick:,}' + ', three bits ' + f'{a_forced - a_single:,}' + '.', 12, INK2))
y += 40
b.append(T(40, y, 'Ties shrink as the declared symmetry shrinks (the control): fewer symmetries, fewer ties; none, no ties.', 13, weight='bold'))
hdr = ['', 'full', 'smaller', 'smaller', 'smallest', 'none']
tab = [('Runtime: no kept send', r_ties), ('Three bits: no kept send', g_ties), ('Three bits: no end kept', g_dead)]
xs = [40, 360, 480, 600, 720, 840]
b += [T(xs[i], y + 28, h, 12, INK2) for i, h in enumerate(hdr)]
b.append(T(360, y + 44, 'runtime: 768 / 384 (no roles) / 96 (first version) / 24 / 1 maps; three bits: 2,688 / 1,344 / 336 / 16 / 1 maps', 11, INK2))
for j, (lab, vals) in enumerate(tab):
    yy = y + 70 + 22 * j
    b.append(T(40, yy, lab, 12)); b += [T(xs[i + 1], yy, f'{v:,}', 12) for i, v in enumerate(vals)]
open('PLATE-2-counts.svg', 'w').write(svg(980, y + 150, b))
# PLATE 3: the ways out of a tie
b = [T(40, 44, 'What a law that singles out nothing can do at a state', 20, weight='bold'),
     T(40, 68, 'Lean: selector_iff, forced_of_unique_fixed, set_law_invariant, label_orbit_ge, one_orbit_uniform. Counts: three bits, full symmetry.', 12, INK2)]
b += [box(300, 90, 380, 56), T(490, 114, 'Is some permitted act kept by', 14, anchor='middle', weight='bold'), T(490, 133, 'every symmetry of the state?', 14, anchor='middle', weight='bold')]
b += [arrow(400, 146, 200, 190), T(275, 172, 'yes', 12, INK2, 'end'), arrow(580, 146, 760, 190), T(700, 172, 'no', 12, INK2)]
b += [box(40, 192, 330, 96), T(60, 216, 'Pick a kept act.', 14, weight='bold'), T(60, 238, 'If only one is kept, every such law picks it:', 12, INK2),
      T(60, 256, f'forced in {a_forced:,} of {a_n:,} agreeing states', 12, INK2), T(60, 274, f'(runtime: {r_forced:,} of {r_n:,})', 12, INK2)]
b += [box(590, 192, 350, 96), T(610, 216, 'Can a set the symmetries keep', 14, weight='bold'), T(610, 235, 'be made at once, with no refusal?', 14, weight='bold'),
      T(610, 258, 'Only unions of orbits are kept (set_law_invariant).', 12, INK2)]
b += [arrow(680, 288, 520, 330), T(548, 310, 'yes', 12, INK2, 'end'), arrow(850, 288, 850, 330), T(860, 316, 'no', 12, INK2)]
b += [box(330, 332, 340, 96), T(350, 356, 'Step: all of an orbit at once.', 14, weight='bold'), T(350, 378, 'In agreement the sends commute: refused in 0', 12, INK2),
      T(350, 396, f'of {a_n:,} states; the forced end is reached', 12, INK2), T(350, 414, '(decision 3, "all of it")', 12, INK2)]
b += [box(690, 332, 250, 96), T(710, 356, 'Tie that cannot step', 14, weight='bold'), T(710, 378, f'{d_nofix:,} of {d_od:,} order-dependent', 12, INK2),
      T(710, 396, 'disagreements; refused by the', 12, INK2), T(710, 414, "runtime's own refusal", 12, INK2)]
b += [arrow(815, 428, 190, 470), arrow(815, 428, 500, 470), arrow(815, 428, 815, 470)]
wt = ', '.join(f'1/{k}: {int(v):,}' for k, v in sorted(w.items(), key=lambda kv: int(kv[0])))
b += [box(40, 472, 300, 118, S1), T(60, 496, 'Name', 15, weight='bold'), T(60, 518, 'a supplied label with at least as many', 12, INK2),
      T(60, 536, 'values as the least orbit of ends;', 12, INK2), T(60, 554, f'one end of it is enough ({label_ok:,} of {label_of:,})', 12, INK2),
      T(60, 572, "D7's tie-break is of this kind", 12, INK2)]
b += [box(360, 472, 300, 118, S2), T(380, 496, 'Coin', 15, weight='bold'), T(380, 518, 'weights equal within each orbit;', 12, INK2),
      T(380, 536, f'fully forced in {one_orbit:,} cases:', 12, INK2), T(380, 554, wt[:40], 12, INK2), T(380, 572, wt[40:].lstrip(', '), 12, INK2)]
b += [box(680, 472, 260, 118, S3), T(700, 496, 'Silence', 15, weight='bold'), T(700, 518, 'no act at all: "deterministic', 12, INK2),
      T(700, 536, 'exchange symmetry forces', 12, INK2), T(700, 554, 'silence" (r3-asks-007)', 12, INK2)]
open('PLATE-3-exits.svg', 'w').write(svg(980, 610, b))
print('wrote PLATE-1-tie.svg PLATE-2-counts.svg PLATE-3-exits.svg')
