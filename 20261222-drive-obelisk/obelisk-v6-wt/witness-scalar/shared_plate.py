#!/usr/bin/env python3
"""Render a rank-four register with one or two gate pairs. Run beside gate_check.py."""
import sys
sys.dont_write_bytecode = True
from html import escape
from itertools import permutations
from math import atan2, degrees
from pathlib import Path
from random import Random
from gate_check import F, B, E, J, add, commutes, root, compose, d

a,b,p = 2,1,4
Xa,Zb,Xb,Za = add(a),root(0,b),add(b),root(0,a)
I = root(b,a)
gates = (Xa,Zb,Xb,Za)
coords = tuple((B(t,b),B(t,a),B(t,p)) for t in F)
assert len(set(coords)) == len(F) == 8
for i,(x,y,k) in enumerate(coords):
    assert F[i] == int(f'{k}1{x}{y}',2)
    assert coords[I[i]] == (x,y^1,k^y) and coords[J[i]] == (x,y,k^1)
    assert coords[Xa[i]] == (x^1,y,k) and coords[Zb[i]] == (x,y,k^x)
    assert coords[Xb[i]] == (x,y^1,k) and coords[Za[i]] == (x,y,k^y)
roots = [q for q in permutations(E) if compose(q,q)==J]
single = [q for q in roots if all(commutes(q,g) for g in gates[:2])]
both = [q for q in single if all(commutes(q,g) for g in gates[2:])]
assert len(roots)==12 and set(single)=={I,compose(I,J)} and not both
# The two Z gates alone force a partition into four two-point sets.
for q in permutations(E):
    if commutes(q,Zb) and commutes(q,Za):
        assert all(coords[q[i]][:2]==coords[i][:2] for i in E)
        assert compose(q,q)==E
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Shared Scalar Theorem</title>
<desc id="desc">The same eight four-bit states appear twice. On the left I has two directed four-cycles at fixed x. On the right the two comparison gates distinguish x and y, leaving just a pair at each address. Each orange two-cycle is the required square J.</desc>
<defs>
 <radialGradient id="space" cx="15%" cy="20%" r="96%"><stop stop-color="#113340"/><stop offset=".53" stop-color="#0B1629"/><stop offset="1" stop-color="#060F20"/></radialGradient>
 <linearGradient id="panel" x2=".85" y2="1"><stop stop-color="#12233A"/><stop offset="1" stop-color="#0B172A"/></linearGradient>
 <linearGradient id="primary" x2="1" y2=".7"><stop stop-color="#14403F"/><stop offset="1" stop-color="#0D2530"/></linearGradient>
 <radialGradient id="halo"><stop stop-color="#64FFE0" stop-opacity=".19"/><stop offset="1" stop-color="#64FFE0" stop-opacity="0"/></radialGradient>
</defs>
<rect width="1800" height="1125" fill="url(#space)"/>''')

def txt(x,y,text,size,col=paper,family=sans,anchor='start',bold=500,spacing=0,ital=False):
    style = 'italic' if ital else 'normal'
    put(f'<text xml:space="preserve" style="white-space:pre" x="{x}" y="{y}" fill="{col}" font-family="{family}" font-weight="{bold}" font-size="{size}" font-style="{style}" text-anchor="{anchor}" letter-spacing="{spacing}">{escape(str(text))}</text>')

def line(x,y,X,Y,color,width=1,opacity=1,dash='none'):
    put(f'<path d="M{x} {y} L{X} {Y}" stroke="{color}" stroke-width="{width}" opacity="{opacity}" stroke-dasharray="{dash}"/>')

def rect(x,y,w,h,fill,stroke,sw=1,r=6,so=1):
    put(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}" stroke-opacity="{so}"/>')

rng = Random(2312)
for j in range(690):
    x,y = rng.randrange(1800),rng.randrange(1125)
    put(f'<circle cx="{x}" cy="{y}" r="{rng.choice([0.5,0.6,0.9,1.15])}" fill="#DFEDFF" opacity="{rng.uniform(.11,.45):.2f}"/>')
for x,y in [(778,45),(1020,98),(1744,173),(39,955),(1769,1024)]:
    line(x-5,y,x+5,y,paper,.8,.65)
    line(x,y-5,x,y+5,paper,.8,.65)
mint = '#6FF3CC'
blue,amber = '#99C9FF','#FFC081'
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Shared Scalar Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'Can a permutation square to the partner swap J and commute with every gate in use?',23)
txt(1084,49,'RANK FOUR    /    EIGHT WITNESSES',16,muted,mono,spacing=1.6)
txt(1084,103,'t = k1xy      J toggles k',31,mint,serif)
txt(1084,155,'x = B(t,b)    y = B(t,a)    k = B(t,p)',19,paper,mono)
line(60,192,1740,192,muted,1,.37)
line(900,222,900,1085,muted,1,.28)

def gate_text(x,y,letters,size=25):
    pieces = []
    for idx,char in enumerate(letters):
        if char=='_': continue
        if idx and letters[idx-1]=='_':
            pieces.append(f'<tspan dy="6" font-size="{size*.7:.1f}" font-style="italic">{char}</tspan><tspan dy="-6">&#8203;</tspan>')
        else: pieces.append(escape(char))
    put(f'<text xml:space="preserve" x="{x}" y="{y}" fill="{paper}" font-family="{serif}" font-size="{size}">'+''.join(pieces)+'</text>')

for off,n,tag,body,col in [(0,len(single),'ONE GATE PAIR','X_a  toggles x.      Z_b  toggles k when x = 1.',mint),
                           (876,len(both),'BOTH GATE PAIRS','Add  X_b  to toggle y and  Z_a  to toggle k when y = 1.',amber)]:
    txt(60+off,240,tag,18,col,mono,spacing=1.6,bold=600)
    txt(856+off,240,f'{n}  COMMUTING ROOTS',18,col,mono,'end',600,1.1)
    gate_text(60+off,290,body)

# A fixed parallel projection of the (x,y,k) cube in both panels.
def pos(panel,i):
    x,y,k=coords[i]
    return (140+panel*880+405*x+230*y,666+92*x-66*y-213*k)

def path(curve,c,ax,ay,theta):
    put('<g fill="none" stroke-linecap="round">')
    for width,ink,opacity in [(16,'#081629',.98),(12,c,.09),(7,c,.22),(4,c,1)]:
        put(f'<path d="{curve}" stroke="{ink}" stroke-width="{width}" opacity="{opacity}"/>')
    put('</g>')
    put(f'<path transform="translate({ax:.2f} {ay:.2f}) rotate({theta:.2f})" d="M-11,-9 L12,0 L-11,9 L-6,0 Z" stroke="#071627" stroke-width="1.25" fill="{c}"/>')

for panel,op in enumerate([I,J]):
    # Shaded x planes, with dotted guides connecting corresponding coordinates.
    for i,(x,y,k) in enumerate(coords):
        if not x:
            line(*pos(panel,i),*pos(panel,Xa[i]),'#ACC6EB',1.25,.5,'4 6')
    for x in [0,1]:
        col = amber if panel else (mint,blue)[x]
        corners = [pos(panel,coords.index((x,y,k))) for y,k in [(0,0),(1,0),(1,1),(0,1)]]
        points = ' '.join(f'{u},{v}' for u,v in corners)
        put(f'<polygon points="{points}" fill="{col}" fill-opacity=".06" stroke="{col}" stroke-width="1.5" stroke-opacity=".33"/>')
        for s in [.25,.5,.75]:
            u,v=corners[0]
            line(u+230*s,v-66*s,u+230*s,v-66*s-213,col,1,.09)
            line(u,v-213*s,u+230,v-66-213*s,col,1,.09)
        if panel:
            for y in (0,1):
                u,v=corners[3-y]
                txt(u,v-41,f'(x,y) = ({x},{y})',16,col,mono,'middle')
        else:
            u,v=corners[0]
            txt(u+115,v-285-33*x,f'x = {x}',19,col,mono,'middle',600)
    for i,(x,y,k) in enumerate(coords):
        u,v=pos(panel,i)
        U,V=pos(panel,op[i])
        c=amber if panel else (mint,blue)[x]
        put(f'<g><title>{("I","J")[panel]} sends {F[i]:04b} to {F[op[i]]:04b}</title>')
        if not panel:
            # Keep the overpass and arrowheads separate at the projected crossing.
            share=.72 if y else .54
            path(f'M{u},{v} L{U},{V}',c,u+share*(U-u),v+share*(V-v),degrees(atan2(V-v,U-u)))
        else:
            # Distinct sides of the same two-cycle, traversed in opposite directions.
            bend = 63 if k else -63
            path(f'M{u},{v} C{u+bend},{v} {U+bend},{V} {U},{V}',c,u+.75*bend,(v+V)/2,90 if k else -90)
        put('</g>')
    for i,(x,y,k) in enumerate(coords):
        u,v=pos(panel,i)
        c=amber if panel else (mint,blue)[x]
        rect(u-44,v-21,88,42,'#071729',c,1.6,8,.96)
        txt(u,v+8,f'{F[i]:04b}',23,paper,mono,'middle',600,1.75)

for start,color,caption in [(60,mint,'Arrows show I. Each plane contains one four-cycle.'),
                            (936,amber,'Arrows show J, the required square, on each pair.')]:
    line(start,831,start+46,831,color,3)
    put(f'<path d="M{start+35},824 l14,7 -14,7 3,-7 Z" fill="{color}"/>')
    txt(start+64,838,caption,20,paper)
line(60,877,1740,877,muted,1,.37)
txt(60,925,'THE FREE BIT SUPPORTS A QUARTER-TURN',17,mint,mono,spacing=1.25)
txt(60,972,'I sends (y, k) to (y + 1, k + y) and leaves x unchanged.',23)
txt(60,1011,'Two steps restore y and toggle k, so I² = J. The same turn on',21)
txt(60,1046,'each plane commutes with both gates. Its inverse works too.',21)
txt(60,1083,'All sums are modulo two. Dotted lines connect matching y and k.',17,muted)
txt(936,925,'TWO READINGS LEAVE ONLY THE PARTNER BIT',17,amber,mono,spacing=1.25)
txt(936,972,'Each comparison gate fixes exactly the states it reads as 0.',22)
txt(936,1011,'A permutation commuting with both must preserve x and y.',21)
txt(936,1046,'Within each pair it can only fix or swap the two values of k.',21)
txt(936,1083,'Either choice squares to the identity. J swaps the pair.',21,amber)
put('</svg>')
Path(__file__).with_name('shared-plate.svg').write_text('\n'.join(out),encoding='utf-8')
