#!/usr/bin/env python3
"""Writes the four plates of MIDNIGHT-FOUNDATION.md from the models and logs (framework session). Deterministic SVG."""
import sys, re
sys.path.insert(0, '.')
import link_model as M
W = 'font-family="Helvetica,Arial,sans-serif"'
def svg(w, h, body): return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" {W}><rect width="{w}" height="{h}" fill="#fff"/>' + body + '</svg>\n'
def t(x, y, s, size=13, anchor='middle', fill='#111', weight='normal'):
    return f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="{anchor}" fill="{fill}" font-weight="{weight}">{s}</text>'
# Plate 1: direction, refusal and the own-past reader on one question
S = ['forced 0', 'forced 1', 'free']
body = t(330, 28, 'Plate 1. One question: who can give whom a new answer (midnight sections V-VI)', 15, weight='bold')
body += t(330, 48, 'rows: A forced 0, forced 1, free. columns: B the same. arrow = productive send; red cross = refused send.', 12, fill='#444')
x0, y0, c = 190, 80, 120
for j, b in enumerate(S): body += t(x0 + c * j + c / 2, y0 - 8, 'B ' + b, 12)
for i, a in enumerate(S):
    body += t(x0 - 12, y0 + c * i + c / 2 + 4, 'A ' + a, 12, anchor='end')
    for j, b in enumerate(S):
        X, Y = x0 + c * j, y0 + c * i
        fa, fb = a != 'free', b != 'free'; opp = fa and fb and a != b
        ab, ba = fa and not fb, fb and not fa
        col = '#e8f1fb' if ab != ba else ('#f4f4f4' if not (ab or ba) else '#fff7e0')
        body += f'<rect x="{X}" y="{Y}" width="{c}" height="{c}" fill="{col}" stroke="#999"/>'
        if ab: body += f'<line x1="{X+25}" y1="{Y+50}" x2="{X+95}" y2="{Y+50}" stroke="#1f5fa8" stroke-width="4" marker-end="url(#ar)"/>' + t(X + 60, Y + 32, 'A to B', 11, fill='#1f5fa8')
        if ba: body += f'<line x1="{X+95}" y1="{Y+70}" x2="{X+25}" y2="{Y+70}" stroke="#a85f1f" stroke-width="4" marker-end="url(#ar2)"/>' + t(X + 60, Y + 94, 'B to A', 11, fill='#a85f1f')
        if opp: body += f'<line x1="{X+40}" y1="{Y+40}" x2="{X+80}" y2="{Y+80}" stroke="#c00" stroke-width="4"/><line x1="{X+80}" y1="{Y+40}" x2="{X+40}" y2="{Y+80}" stroke="#c00" stroke-width="4"/>' + t(X + 60, Y + 105, 'refused both ways', 10, fill='#c00')
        if not (ab or ba or opp): body += t(X + 60, Y + 64, 'nothing new', 11, fill='#666')
body = '<defs><marker id="ar" markerUnits="userSpaceOnUse" markerWidth="12" markerHeight="12" refX="9" refY="6" orient="auto"><path d="M0,0 L12,6 L0,12 z" fill="#1f5fa8"/></marker><marker id="ar2" markerUnits="userSpaceOnUse" markerWidth="12" markerHeight="12" refX="9" refY="6" orient="auto"><path d="M0,0 L12,6 L0,12 z" fill="#a85f1f"/></marker></defs>' + body
body += t(330, 460, 'Blue cells: one direction only (strict containment). The own-past reader of A sees only its own row, never the column,', 11, fill='#333')
body += t(330, 476, 'so it cannot tell a productive send from a redundant one (M1: refute covers([fA], prodAB)).', 11, fill='#333')
open('PLATE-1-direction.svg', 'w').write(svg(660, 500, body).replace('<svg ', '<svg ', 1))
# Plate 2: the forced end of a shared link, and the disagreement countermodel
rule = 0b0110
AB = M.support((rule & 1, (rule >> 1) & 1, None, None)); BC = M.support((None, None, (rule >> 2) & 1, (rule >> 3) & 1))
# all states reachable by productive sends, labelled by (K(AB), K(BC))
seen = {}; frontier = [(AB, BC)]; edges = set()
while frontier:
    st = frontier.pop()
    key = (tuple(sorted(M.K(st[0]))), tuple(sorted(M.K(st[1]))))
    if key in seen: continue
    seen[key] = st
    for m in M.moves(*st, productive=True):
        nx = M.apply(*st, m); nk = (tuple(sorted(M.K(nx[0]))), tuple(sorted(M.K(nx[1]))))
        edges.add((key, nk)); frontier.append(nx)
levels = {}
for k in seen: levels.setdefault(len(k[0]) + len(k[1]), []).append(k)
body = t(380, 28, 'Plate 2. A shared link: the end is forced, the order is not (MidnightLink.maximal_runs_agree)', 15, weight='bold')
body += t(380, 48, 'Runtime split example, rule 0110: AB knows f(00), f(01); BC knows f(10), f(11). Node = (questions AB forces | BC forces).', 11, fill='#444')
pos = {}
L = sorted(levels)
for li, lv in enumerate(L):
    ks = sorted(levels[lv])
    for ki, k in enumerate(ks):
        pos[k] = (60 + li * 125, 90 + (ki + 0.5) * (300 / len(ks)))
name = lambda k: ''.join('0123'[q] for q in k[0]) + ' | ' + ''.join('0123'[q] for q in k[1])
for a, b in sorted(edges):
    (x1, y1), (x2, y2) = pos[a], pos[b]
    body += f'<line x1="{x1+40}" y1="{y1}" x2="{x2-40}" y2="{y2}" stroke="#8aa" stroke-width="1.4"/>'
for k, (x, y) in pos.items():
    end = not any(a == k for a, b in edges)
    body += f'<rect x="{x-40}" y="{y-13}" width="80" height="26" rx="6" fill="{"#d7f0d7" if end else "#eef3fb"}" stroke="{"#2a7a2a" if end else "#789"}"/>' + t(x, y + 4, name(k), 11)
body += t(380, 415, f'{len(seen)} states, {len(edges)} productive sends; every maximal run ends in the one green state (both derive the rule).', 11, fill='#333')
body += t(380, 445, 'Countermodel without a common case (Disagree, decided): A = {0} forces q0 = q1 = 0; B = {1, 2} is free on both.', 11, fill='#333')
body += t(380, 463, 'q0 first: B ends {1} and q1 is refused. q1 first: B ends {2} and q0 is refused. The order changes the end.', 11, fill='#c00')
open('PLATE-2-link-end.svg', 'w').write(svg(760, 480, body))
# Plate 3: backreaction by receiver class (reversal_check.log)
rows = []
for line in open('reversal_check.log'):
    m = re.match(r'receiver B (.*?): pairs with only A able to give, (\d+); of these, one answer lets B give back, (\d+)', line)
    if m: rows.append((m.group(1), int(m.group(2)), int(m.group(3))))
body = t(360, 28, 'Plate 3. Backreaction: one answer turns the direction round only through a product', 15, weight='bold')
body += t(360, 48, 'all 255 supports over three bits, parity questions; pairs where only A could give a new answer', 11, fill='#444')
mx = max(r[1] for r in rows)
import math
for i, (k, tot, rev) in enumerate(rows):
    y = 90 + i * 90
    lw = 300 * math.log10(tot + 1) / math.log10(mx + 1); rw = 300 * math.log10(rev + 1) / math.log10(mx + 1)
    body += t(20, y - 8, 'receiver ' + k, 12, anchor='start')
    body += f'<rect x="300" y="{y}" width="{lw:.1f}" height="22" fill="#cfd8e3"/><rect x="300" y="{y+26}" width="{rw:.1f}" height="22" fill="#c0392b"/>'
    body += t(300 + lw + 8, y + 16, f'{tot} pairs', 11, anchor='start') + t(300 + rw + 8, y + 42, f'{rev} turn round', 11, anchor='start', fill='#c0392b')
body += t(360, 370, 'bar lengths on a log scale. Affine supports (subcubes and parity links) never turn round: after the answer', 11, fill='#333')
body += t(360, 386, 'the receiver forces exactly span(K(B) and q), already inside K(A). Written proof; exhaustive here.', 11, fill='#333')
open('PLATE-3-backreaction.svg', 'w').write(svg(720, 400, body))
# Plate 4: the own-past reader against the global reader
op = open('own_past.log').read(); rr = open('register_reader.log').read()
hist = re.findall(r'(\d)->(\d): (\d+)', op)
div = re.findall(r'depth (\d): (\d+)', rr.split('\n')[1])
body = t(380, 28, 'Plate 4. Where the own-past reader and the global reader part', 15, weight='bold')
body += t(190, 60, 'Link: labels for lawful selection from the own past', 12, weight='bold')
body += t(190, 76, '(forced, not yet exchanged) -> labels, with how many (support, record) states', 10, fill='#444')
for i, (d, k, n) in enumerate(hist):
    y = 100 + i * 46; w = 240 * int(n) / 216
    body += t(40, y + 16, f'{d} -> {k}', 12, anchor='start') + f'<rect x="100" y="{y}" width="{w:.1f}" height="24" fill="#5b8fd1"/>' + t(106 + w, y + 16, n, 11, anchor='start')
body += t(190, 350, 'labels = (forced, not yet exchanged) + 1 in every case', 11, fill='#333')
body += t(570, 60, 'Register: first depth the own past misses', 12, weight='bold')
body += t(570, 76, '80 things of depth 3, bare frame (Common_13)', 10, fill='#444')
for i, (d, n) in enumerate(div):
    y = 100 + i * 46; w = 240 * int(n) / 80
    body += t(440, y + 16, f'depth {d}', 12, anchor='start') + f'<rect x="500" y="{y}" width="{w:.1f}" height="24" fill="#8e6bbf"/>' + t(506 + w, y + 16, n, 11, anchor='start')
m2 = re.search(r'2\. .*?: (\d+) of 80', rr); m3 = re.search(r'3\. .*? for (\d+) of 80', rr)
body += t(570, 220, f'same thing, same own past, two lawful orders:', 11, fill='#333')
body += t(570, 238, f'made at a different count of things: {m2.group(1)} of 80', 11, fill='#333')
body += t(570, 256, f'global share at its making differs: {m3.group(1)} of 80', 11, fill='#333')
body += t(570, 280, 'the own past fixes its own share, its depth and the', 11, fill='#333')
body += t(570, 296, 'order of its own making; not the moment, the global', 11, fill='#333')
body += t(570, 312, 'share, or which act comes next', 11, fill='#333')
open('PLATE-4-own-past.svg', 'w').write(svg(760, 370, body))
print('wrote 4 plates')
