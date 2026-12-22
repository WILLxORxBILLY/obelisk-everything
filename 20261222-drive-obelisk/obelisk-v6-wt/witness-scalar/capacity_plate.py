#!/usr/bin/env python3
"""Illustrate the rank-six phase capacity example. Pure Python, no dependencies."""
from html import escape
from itertools import product
from math import cos, sin, pi
from pathlib import Path
from random import Random

def B(u,v):
    # Coordinates in each adjacent pair cross before taking the binary dot product.
    return bin((((u & 0b101010)>>1) | ((u & 0b010101)<<1)) & v).count('1') % 2

d=32
gates=((8,4),(4,8),(2,1),(1,2))
F = {t for t in range(64) if B(t,d)}
def X(a,t): return t^a
def Z(b,t): return t^(B(t,b)*d)
def J(t): return t^d
def I(t): return t^1^(B(t,2)*d)
for i,(a,b) in enumerate(gates):
    assert not B(a,d) and not B(b,d)
    assert all(B(a,h) == (i==j) for j,(g,h) in enumerate(gates))
    for t in F:
        assert B(t,b)==(t>>(3-i))&1
        assert X(a,t) in F and Z(b,t) in F
        assert I(t) in F and I(I(t)) == J(t)
        if i<3:
            assert I(X(a,t))==X(a,I(t)) and I(Z(b,t))==Z(b,I(t))
        else:
            assert I(X(a,t))!=X(a,I(t)) and I(Z(b,t))!=Z(b,I(t))

phases = ((0,0),(1,0),(0,1),(1,1))
labels = tuple(product((0,1),repeat=3))
def word(bits):
    return ''.join(map(str,bits))
def state(bits,w,k):
    return int(f'{k}1{word(bits)}{w}',2)
cycles={bits:[state(bits,w,k) for w,k in phases] for bits in labels}
assert len(F)==32 and {t for cycle in cycles.values() for t in cycle}==F
for cycle in cycles.values():
    assert list(map(I,cycle))==cycle[1:]+cycle[:1]
    assert list(map(J,cycle))==cycle[2:]+cycle[:2]
for data in product((0,1),repeat=4):
    assert {t for t in F if tuple(B(t,b) for a,b in gates)==data} == {
        state(data[:3],data[3],k) for k in (0,1)}
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Phase Capacity Theorem</title>
<desc id="desc">Each vertex xyz of the cube has four six-bit witnesses k1xyzw, one per phase. Clockwise arrows advance the phase by i. Assigning w to data leaves two states at each four-bit address. No permutation of the two states squares to their exchange.</desc>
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
lilac='#CFADFF'
colors=(mint,blue,amber,lilac)
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Phase Capacity Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'A shared scalar I commutes with every data gate and squares to the sign swap J.',23)
txt(1060,49,'FINITE BINARY RANK r    /    n DATA PAIRS',16,muted,mono,spacing=1.5)
txt(1060,105,'I exists exactly when  n ≤ r − 3',37,mint,serif)
put(f'<text x="1060" y="155" fill="{paper}" font-family="{serif}" font-size="23">B(a<tspan dy="5" font-size="16">i</tspan><tspan dy="-5">, b</tspan><tspan dy="5" font-size="16">j</tspan><tspan dy="-5">) = δ</tspan><tspan dy="5" font-size="16">ij</tspan><tspan dy="-5">     ·     Both directions in each pair are orthogonal to d ≠ 0.</tspan></text>')
line(60,192,1740,192,muted,1,.37)
line(1128,220,1128,1086,muted,1,.28)
txt(60,238,'RANK 6    /    THREE DATA BITS',18,mint,mono,spacing=1.4,bold=600)
txt(1090,238,'8 VERTICES  ×  4 PHASES  =  32 WITNESSES',17,mint,mono,'end',600,1.1)
txt(60,281,'Each vertex gives an address xyz. Follow its four witnesses clockwise to apply I.',22)
txt(1164,238,'THE PHASE AT EACH ADDRESS',18,mint,mono,spacing=1.5,bold=600)
txt(1164,281,'Each witness has the six-bit form  t = k1xyzw.',22)

def project(bits):
    x,y,z=bits
    return 172+510*x+286*y,554-157*y+314*z

# Transparent faces and all twelve data edges. Vertex loops are local annotations.
for corners in (((0,0,0),(1,0,0),(1,1,0),(0,1,0)),
                ((1,0,0),(1,1,0),(1,1,1),(1,0,1)),
                ((0,0,0),(1,0,0),(1,0,1),(0,0,1))):
    pts=' '.join(f'{u},{v}' for u,v in map(project,corners))
    put(f'<polygon points="{pts}" fill="#77C8FA" fill-opacity=".045"/>')
edges=0
for bits in labels:
    for i in range(3):
        if bits[i]: continue
        other=tuple(b^(i==j) for j,b in enumerate(bits))
        assert all(X(gates[i][0],s)==t for s,t in zip(cycles[bits],cycles[other]))
        a,c=project(bits),project(other)
        dashed=(bits[0]==0 and bits[2]==1 and i==1) or (bits[1]==1 and ((i==0 and bits[2]==1) or (i==2 and bits[0]==0)))
        line(*a,*c,'#98D9FF',6,.06)
        line(*a,*c,'#ACCDE2',2.1,.48 if dashed else .78,'5 6' if dashed else 'none')
        edges+=1
assert edges==12

# Each ring uses a screen-parallel ellipse. Its four labels encode all six bits.
def ring(bits):
    u,v=project(bits)
    put(f'<g transform="translate({u},{v})"><title>Address {word(bits)} — '+' → '.join(f'{t:06b}' for t in cycles[bits])+'</title>')
    put('<ellipse rx="92" ry="66" fill="#07162A" stroke="#091625" stroke-width="7"/><ellipse rx="90" ry="64" fill="url(#halo)"/>')
    rx,ry=82,59
    for n,c in enumerate(colors):
        angle=(-1+n)*pi/2
        turn=angle+pi/2
        mid=angle+pi/4
        start=(round(rx*cos(angle)),round(ry*sin(angle)))
        end=(round(rx*cos(turn)),round(ry*sin(turn)))
        arc=f'M{start[0]},{start[1]} A{rx},{ry} 0 0 1 {end[0]},{end[1]}'
        for sw,op in ((9,.1),(3,.96)):
            put(f'<path d="{arc}" fill="none" stroke="{c}" stroke-width="{sw}" opacity="{op}"/>')
        angle_deg=(36,144,216,324)[n]
        put(f'<path transform="translate({rx*cos(mid):.2f} {ry*sin(mid):.2f}) rotate({angle_deg})" d="M-9,-7 L10,0 L-9,7 L-5,0 Z" stroke="#071627" stroke-width="1" fill="{c}"/>')
    txt(0,8,word(bits),25,paper,mono,'middle',700,.5)
    for n,((x,y),c) in enumerate(zip(((0,-ry),(rx,0),(0,ry),(-rx,0)),colors)):
        t=cycles[bits][n]
        rect(x-35,y-13,70,26,'#081828',c,1.15,5,.88)
        txt(x,y+5.7,f'{t:06b}',16,c,mono,'middle',600)
    put('</g>')

for bits in labels: ring(bits)
line(60,973,1090,973,muted,1,.33)
txt(60,1017,'Each edge toggles one address bit. Its comparison gate toggles k when that bit is 1.',21)
txt(60,1053,'Both operations commute with the same quarter-turn I at all eight vertices.',20,muted)
txt(60,1091,'d = 32    /    (a,b) = (8,4), (4,8), (2,1), (1,2)    /    B pairs adjacent bits',16,muted,mono)

for j,(name,col,pair) in enumerate(zip(('+1','+i','−1','−i'),colors,phases)):
    x=1270+j*136
    txt(x,348,name,37,col,serif,'middle',500)
    txt(x,394,f'({pair[0]},{pair[1]})',19,col,mono,'middle',500)
    if j<3: txt(x+68,348,'→',23,muted,sans,'middle')
txt(1164,394,'(w,k)',18,muted,mono)
txt(1164,449,'One step sends (w, k) to (w + 1, k + w) modulo two.',21)
txt(1164,487,'Two steps flip only k. This is the sign swap J.',21)
line(1164,526,1740,526,muted,1,.38)
txt(1164,571,'RANK 6    /    FOUR DATA BITS',18,amber,mono,spacing=1.4,bold=600)
txt(1164,616,'Using w for data splits every loop into two pairs.',22)
txt(1164,655,'For example, take the vertex xyz = 101.',19,muted)
for w in (0,1):
    y=726+w*86
    txt(1164,y+7,'w = '+str(w),20,paper,mono)
    for k in (0,1):
        x=1370+284*k
        col=colors[w+2*k]
        rect(x-63,y-23,126,46,'#09182A',col,1.35,7)
        txt(x,y+8,f'{state((1,0,1),w,k):06b}',23,col,mono,'middle',600)
    line(1451,y,1573,y,amber,2.6)
    put(f'<path d="M1461,{y-7} l-14,7 14,7 Z M1563,{y-7} l14,7 -14,7 Z" fill="{amber}"/>')
    txt(1512,y-10,'J',17,amber,serif,'middle',600)
txt(1164,898,'The comparison gates force I to preserve xyzw.',21)
txt(1164,937,'Only k can change. Each pair can stay fixed or swap.',21)
txt(1164,976,'Both actions square to the identity, so neither gives J.',21)
txt(1164,1058,'16 ADDRESSES   ×   2 SIGNS    /    NO SHARED I',16,amber,mono,spacing=.85,bold=600)
put('</svg>')
Path(__file__).with_name('capacity-plate.svg').write_text('\n'.join(out),encoding='utf-8')
