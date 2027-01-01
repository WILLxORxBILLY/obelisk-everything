#!/usr/bin/env python3
"""Agent-written, 2027-01-01. Writes the four static plates of step 35 (contact/CONTACT.md) as SVG, and table.json, the
16 rows the plates and contact.html show. Own code; the values are recomputed here from the 2 x 2 table alone and agree with
checks/contact_checks.py and checks/Contact.lean (level_counts, rank_counts, joint_side, one_meeting).
Run: python3 -I plates.py"""
import itertools, json, os
HERE = os.path.dirname(os.path.abspath(__file__))
# one sequential blue ramp for how deep the difference hides, grey for none (dataviz reference palette, steps 250 to 700)
COL = {'grades': '#84b9f3', 'parent sign': '#338ced', 'bare port': '#1b64be', 'scalar': '#0e3d7e', 'none': '#efefef'}
INK = {'grades': '#191919', 'parent sign': '#ffffff', 'bare port': '#ffffff', 'scalar': '#ffffff', 'none': '#191919'}
SEES = {'grades': 'turn on grades', 'parent sign': 'a signed word of the two sides', 'bare port': 'a word from outside, other to the fusion of the lines',
        'scalar': 'no action of the orders on a word; only a root that meets a contact', 'none': 'nothing: the orders are equal'}
def row(M):
    m11, m12, m21, m22 = M
    det = (m11 & m22) ^ (m12 & m21); rank = 0 if not any(M) else (2 if det else 1)
    par = sum(M) % 2; const = len(set(M)) == 1; checker = m11 == m22 and m12 == m21 and m11 != m12
    lvl = 'grades' if par else ('bare port' if checker else 'parent sign') if not const else ('scalar' if m11 else 'none')
    return {'table': ''.join(map(str, M)), 'level': lvl, 'sees': SEES[lvl], 'ports': rank, 'lines_private': const,
            'lines_other': bool(par), 'inner_pairs': 1 if det else 2, 'bare_ports': 2 if det else 0,
            'one_meeting_from_silence': rank <= 1, 'lam': (-1) ** m11 if const else None}
ROWS = [row(M) for M in itertools.product((0, 1), repeat=4)]
json.dump(ROWS, open(os.path.join(HERE, 'table.json'), 'w'), indent=1)
FONT = "font-family='system-ui, -apple-system, Segoe UI, sans-serif'"
def svg(w, h, body, title):
    return (f"<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 {w} {h}' width='{w}' height='{h}' {FONT}>"
            f"<title>{title}</title><rect width='{w}' height='{h}' fill='#ffffff'/>{body}</svg>\n")
def text(x, y, s, size=13, fill='#191919', anchor='start', weight='normal'):
    s = s.replace('&', '&amp;').replace('<', '&lt;')
    return f"<text x='{x}' y='{y}' font-size='{size}' fill='{fill}' text-anchor='{anchor}' font-weight='{weight}'>{s}</text>"
def mini(x, y, M, c=20, fill=None):
    out = ''
    for i, v in enumerate(M):
        cx, cy = x + (i % 2) * (c + 2), y + (i // 2) * (c + 2)
        out += f"<rect x='{cx}' y='{cy}' width='{c}' height='{c}' rx='3' fill='{'#191919' if v else '#ffffff'}' stroke='#666666'/>"
    return out

# Plate 1: the atlas
b = text(24, 36, 'Plate 1. Sixteen tables, and where the two orders of the lifts differ', 18, weight='600')
b += text(24, 58, 'Table: rows x, y; columns z, w; black = other. Color = what it takes to see the difference (darker = deeper).', 13, '#666666')
for k, r in enumerate(ROWS):
    M = tuple(int(c) for c in r['table']); gx, gy = 24 + (k % 4) * 200, 80 + (k // 4) * 120
    b += f"<rect x='{gx}' y='{gy}' width='188' height='108' rx='6' fill='{COL[r['level']]}'/>"
    b += f"<rect x='{gx + 8}' y='{gy + 8}' width='56' height='56' rx='4' fill='#ffffff'/>" + mini(gx + 12, gy + 12, M, 22)
    b += text(gx + 74, gy + 26, r['table'], 15, INK[r['level']], weight='600')
    b += text(gx + 74, gy + 44, r['level'], 13, INK[r['level']])
    b += text(gx + 74, gy + 62, f"ports {r['ports']}", 12, INK[r['level']])
    b += text(gx + 10, gy + 86, 'lines private' if r['lines_private'] else ('lines other' if r['lines_other'] else 'lines silent, not private'), 12, INK[r['level']])
    b += text(gx + 10, gy + 101, f"joint side: {r['inner_pairs']} pair{'s' if r['inner_pairs'] > 1 else ''}, {r['bare_ports']} bare", 12, INK[r['level']])
ly = 580
for i, (lvl, n) in enumerate((('grades', 8), ('parent sign', 4), ('bare port', 2), ('scalar', 1), ('none', 1))):
    lx = 24 + i * 160
    b += f"<rect x='{lx}' y='{ly}' width='14' height='14' rx='3' fill='{COL[lvl]}' stroke='#666666' stroke-width='0.5'/>" + text(lx + 20, ly + 12, f'{lvl} ({n})', 13)
b += text(24, 620, 'Seen by: grades - turn alone; parent sign - signed words of the two sides; bare port - only a word from outside,', 12, '#666666')
b += text(24, 637, 'other to the fusion of the two lines; scalar - only a root; none - equal. Counts: Contact.lean level_counts; places: contact_checks.py line 4.', 12, '#666666')
open(os.path.join(HERE, 'plate-1-atlas.svg'), 'w').write(svg(824, 656, b, 'Sixteen tables'))

# Plate 2: ends and lines
b = text(24, 36, 'Plate 2. Disjoint ends share one port; their lines share none', 18, weight='600')
pts = {'g1': (120, 170), 'g2': (240, 170), 'g3': (480, 170), 'g4': (600, 170)}
for a, c in itertools.combinations(pts, 2):
    (x1, y1), (x2, y2) = pts[a], pts[c]; cross = (a in ('g1', 'g2')) != (c in ('g1', 'g2'))
    if cross:
        mid = (x1 + x2) / 2; h = 20 + abs(x2 - x1) / 3
        b += f"<path d='M{x1},{y1 - 18} Q{mid},{y1 - 18 - h} {x2},{y2 - 18}' fill='none' stroke='#338ced' stroke-width='2'/>"
    else:
        b += f"<line x1='{x1 + 18}' y1='{y1}' x2='{x2 - 18}' y2='{y2}' stroke='#191919' stroke-width='2'/>"
for n, (x, y) in pts.items():
    b += f"<circle cx='{x}' cy='{y}' r='18' fill='#ffffff' stroke='#191919' stroke-width='2'/>" + text(x, y + 5, n, 14, anchor='middle', weight='600')
b += f"<rect x='90' y='210' width='180' height='34' rx='6' fill='#efefef'/>" + text(180, 232, 'side 1 holds g1, g2', 13, anchor='middle')
b += f"<rect x='450' y='210' width='180' height='34' rx='6' fill='#efefef'/>" + text(540, 232, 'side 2 holds g3, g4', 13, anchor='middle')
b += text(24, 290, 'All six pairs of ends are other (blue: the four cross pairs). Take the port g1, g3 off; what is left, g2 g1 and g4 g3,', 13)
b += text(24, 310, 'is silent to everything on the other side: exactly one port, whatever the sizes (ends_one_port; Ports.ports_count).', 13)
b += text(24, 334, 'The lines g1 g2 and g3 g4 share no end, so they are silent (step 29), and each is private to its side.', 13)
b += text(24, 354, 'That is table 1111. A side that holds only its lines has no port to the other: their lifts commute, no sign.', 13)
b += text(24, 374, 'Sides that hold ends have one port; with all four parents odd (here single ends), the lifts of g1 + g2 and g3 + g4 anticommute.', 13)
open(os.path.join(HERE, 'plate-2-ends.svg'), 'w').write(svg(760, 400, b, 'Ends and lines'))

# Plate 3: the rooted comparison
b = text(24, 36, 'Plate 3. The rooted comparison, in words and turns', 18, weight='600')
wires = [('root', 90), ('contact 1: x, y', 150), ('contact 2: z, w', 210)]
for name, y in wires:
    b += f"<line x1='150' y1='{y}' x2='820' y2='{y}' stroke='#191919' stroke-width='2'/>" + text(140, y + 5, name, 13, anchor='end')
b += f"<rect x='160' y='134' width='70' height='92' rx='6' fill='#efefef' stroke='#666666'/>" + text(195, 176, 'turns by', 12, anchor='middle') + text(195, 192, 'both lines', 12, anchor='middle')
for i, (lbl, y) in enumerate((('x', 150), ('z', 210), ('x', 150), ('z', 210))):
    cx = 290 + i * 110
    b += f"<circle cx='{cx}' cy='90' r='7' fill='#191919'/><line x1='{cx}' y1='90' x2='{cx}' y2='{y - 16}' stroke='#191919' stroke-width='2'/>"
    b += f"<rect x='{cx - 18}' y='{y - 16}' width='36' height='32' rx='5' fill='#338ced'/>" + text(cx, y + 5, lbl, 14, '#ffffff', 'middle', '600')
b += f"<rect x='730' y='72' width='80' height='36' rx='6' fill='#0e3d7e'/>" + text(770, 95, 'read X', 13, '#ffffff', 'middle', '600')
b += text(24, 262, 'Both lines private (tables 0000 and 1111): the two orders of the lifts, put in two branches of the root, are the two orders', 13)
b += text(24, 282, 'of the parents put in the branches, after turns by both lines that need no branch (rooted_factor, in any ring).', 13)
b += text(24, 302, 'A branch-conditioned word v is three signed quarter turns: by Z v (minus), by v, by Z. Every branch is a claim.', 13)
b += text(24, 322, 'The root X ends as (-1)^M X: +1 for 0000, -1 for 1111 (55-Contact.obl: through the turns; line 9: on the sums).', 13)
b += text(24, 346, 'One contact is enough: x twice in a branch, z in both branches. On 1111 the port passes on to contact 2. With no meeting the root', 13, '#666666')
b += text(24, 366, 'is silent and stays so. A branch-conditioned quarter turn is not a turn: it would send the root X to two grades.', 13, '#666666')
open(os.path.join(HERE, 'plate-3-root.svg'), 'w').write(svg(850, 390, b, 'Rooted comparison'))

# Plate 4: meetings from silence
b = text(24, 36, 'Plate 4. What one meeting can make from two silent contacts', 18, weight='600')
b += f"<rect x='24' y='70' width='150' height='120' rx='6' fill='#efefef'/>" + mini(64, 86, (0, 0, 0, 0), 30) + text(99, 172, '0000: silent', 13, anchor='middle')
b += text(190, 120, 'one meeting', 13, '#666666') + f"<line x1='190' y1='132' x2='270' y2='132' stroke='#666666' stroke-width='2'/><path d='M270,126 L280,132 L270,138 z' fill='#666666'/>"
ones = [r for r in ROWS if r['ports'] == 1]
for k, r in enumerate(ones):
    M = tuple(int(c) for c in r['table']); gx, gy = 290 + (k % 5) * 106, 60 + (k // 5) * 96
    b += f"<rect x='{gx}' y='{gy}' width='98' height='88' rx='6' fill='{COL[r['level']]}'/>" + f"<rect x='{gx + 6}' y='{gy + 6}' width='50' height='50' rx='4' fill='#ffffff'/>" + mini(gx + 10, gy + 10, M, 19)
    b += text(gx + 8, gy + 74, r['table'] + '  ' + r['level'], 11, INK[r['level']])
b += text(24, 284, 'A go-between b acts on the parents of side 1 it is other to. The table becomes S b^T: S = which parents it acts on,', 13)
b += text(24, 304, "b^T = its comparisons with z, w (meeting, one_meeting). So one meeting reaches exactly 0000 and the 9 one-port tables.", 13)
b += text(24, 324, 'In one meeting, with no own turns after it, 1111 needs b other to all four parents, acting on both. If b is other to', 13)
b += text(24, 344, 'both parents of a pair, it breaks it exactly when it acts on one (pair_breaks). A meeting adds at most one port.', 13)
b += text(24, 364, 'Own turns never leave 0000, and never change the number of ports; with one port they can always reach 1111.', 13)
open(os.path.join(HERE, 'plate-4-meeting.svg'), 'w').write(svg(840, 390, b, 'Meetings from silence'))
# Plate 5: the actual fixtures (step 36)
b = text(24, 36, 'Plate 5. The actual squares: silent at the start, one port after the first step, 1111 after one own turn', 18, weight='600')
def box(x, y, w, h, fill, lines, ink='#191919'):
    o = f"<rect x='{x}' y='{y}' width='{w}' height='{h}' rx='6' fill='{fill}'/>"
    for k, (t, sz, wt) in enumerate(lines): o += text(x + 12, y + 24 + k * 20, t, sz, ink, weight=wt)
    return o
b += box(24, 60, 270, 150, COL['none'], [('Start: the hit (7, 39)', 14, '600'), ('with the retained pair', 13, 'normal'), ('(36, 96) at rank eight, (10, 48) at six', 13, 'normal'), ('table 0000: silent, no port', 13, 'normal'), ('own turns never make one', 13, 'normal')])
b += f"<line x1='304' y1='135' x2='334' y2='135' stroke='#666666' stroke-width='2'/><path d='M334,129 L344,135 L334,141 z' fill='#666666'/>"
b += box(354, 60, 270, 150, COL['parent sign'], [('After the first step', 14, '600'), ('each later receipt', 13, 'normal'), ('with the retained pair:', 13, 'normal'), ('one port (a table of rank one)', 13, 'normal'), ('the square made the port', 13, 'normal')], '#ffffff')
b += f"<line x1='634' y1='135' x2='664' y2='135' stroke='#666666' stroke-width='2'/><path d='M664,129 L674,135 L664,141 z' fill='#666666'/>"
b += box(684, 60, 270, 150, COL['scalar'], [('One own turn', 14, '600'), ('96 by 36 gives 68 (rank eight)', 13, 'normal'), ('48 by 10 gives 58 (rank six)', 13, 'normal'), ('middle receipt: table 1111', 13, 'normal'), ('turns commute, lifts anticommute', 13, 'normal')], '#ffffff')
b += box(24, 230, 460, 130, COL['scalar'], [('The held pair R = (3, 35), rank eight', 14, '600'), ('one port with (39, 103) and with (71, 7)', 13, 'normal'), ('3 by 35 gives (35, 32): 1111 with (39, 103)', 13, 'normal'), ('35 by 3 gives (3, 32): 1111 with (71, 7); not one turn for both', 13, 'normal')], '#ffffff')
b += box(494, 230, 460, 130, COL['bare port'], [('PairFold: (1, 2) and (4, 8)', 14, '600'), ('table 1001: two ports, never a sign', 13, 'normal'), ('the orders differ on the bare port 15', 13, 'normal'), ('(the cube chart is J8)', 13, 'normal')], '#ffffff')
b += text(24, 390, 'Step 35: for independent grades, a \u22121 between the two orders needs exactly one port, and own choices of parents never change', 13)
b += text(24, 410, 'the number of ports. Square.lean; square_checks.py; obl/56-Square.obl (295 claims, the charts claimed axis by axis). Report 20: the pairs.', 13)
open(os.path.join(HERE, 'plate-5-square.svg'), 'w').write(svg(980, 430, b, 'The actual fixtures'))
print('wrote 5 plates and table.json:', len(ROWS), 'rows')
