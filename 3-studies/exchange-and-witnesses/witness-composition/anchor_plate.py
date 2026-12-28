#!/usr/bin/env python3
"""The Two Anchors Theorem for six names. Standalone Python 3, vector output.
The checks cover every pair of profiles and every witness and gate action.
"""
from html import escape
from itertools import product
from math import cos, sin, radians, sqrt
from pathlib import Path
from random import Random

names='ABCDEF'
slots=names[2:]
original={s:32>>j for j,s in enumerate(names)}
d=sum(original.values())
def B(u,v):
    # Count differing cross-pairs of names, modulo two.
    return sum(bool(u&original[i]) and bool(v&original[j]) and i!=j
               for i in names for j in names)%2

assert len({tuple(B(u,v) for v in original.values()) for u in range(64)})==64
assert all(B(u,v)==((bin(u).count('1')*bin(v).count('1')+bin(u&v).count('1'))%2)
           for u,v in product(range(64), repeat=2))
assert all(B(d,x) for x in original.values())
def a(i): return original['A']^original[i]
def b(i): return original['B']^original[i]
assert all(not B(d,a(i)) and not B(d,b(i)) for i in slots)
matrix={(i,j):B(a(i),b(j)) for i in slots for j in slots}
for (i,j),m in matrix.items():
    assert m==len(set('A'+i)&set('B'+j))==(i==j)

def X(t,i): return t^a(i)
def Z(t,i): return t^(d*B(t,b(i)))
def I(t): return X(Z(t,'C'),'C')
def address(t): return tuple(B(t,b(i)) for i in 'DEF')
def phase(t): return B(t,b('C'))+2*B(t,original['B'])

witnesses={t for t in range(64) if B(d,t)}
assert len(witnesses)==len({(address(t),phase(t)) for t in witnesses})==32
for t in witnesses:
    assert I(t) in witnesses and I(I(t))==t^d and address(I(t))==address(t)
    assert phase(I(t))==(phase(t)+1)%4
    for i in 'DEF':
        assert I(X(t,i))==X(I(t),i) and I(Z(t,i))==Z(I(t),i)
        assert address(X(t,i))==tuple(x^(i==j) for x,j in zip(address(t),'DEF'))
        assert phase(X(t,i))==phase(t) and address(Z(t,i))==address(t)
        assert phase(Z(t,i))==(phase(t)+2*B(t,b(i)))%4

paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Two Anchors Theorem</title>
<desc id="desc">Choose two of six distinct names as anchors A and B. Four pairs of sums A plus i and B plus i are dual since their intersections have size one at matching indices and zero otherwise. C is reserved for phase. D, E and F give three data bits and eight addresses. The choice of anchors is arbitrary.</desc>
<defs>
 <radialGradient id="space" cx="15%" cy="20%" r="96%"><stop stop-color="#113340"/><stop offset=".53" stop-color="#0B1629"/><stop offset="1" stop-color="#060F20"/></radialGradient>
 <linearGradient id="panel" x2=".85" y2="1"><stop stop-color="#12233A"/><stop offset="1" stop-color="#0B172A"/></linearGradient>
 <linearGradient id="primary" x2="1" y2=".7"><stop stop-color="#14403F"/><stop offset="1" stop-color="#0D2530"/></linearGradient>
 <radialGradient id="halo"><stop stop-color="#64FFE0" stop-opacity=".19"/><stop offset="1" stop-color="#64FFE0" stop-opacity="0"/></radialGradient>
 <radialGradient id="sphere" cx=".31" cy=".2" r=".8"><stop stop-color="#48647A"/><stop offset=".38" stop-color="#203950"/><stop offset=".82" stop-color="#0B1C32"/><stop offset="1" stop-color="#091526"/></radialGradient>
 <linearGradient id="floor" x1="0" y1="0" x2=".8" y2="1"><stop stop-color="#628EAF" stop-opacity=".15"/><stop offset="1" stop-color="#7195B6" stop-opacity=".055"/></linearGradient>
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
lilac='#C6A4FF'
colors=dict(zip(slots,(mint,blue,amber,lilac)))
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Two Anchors Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'Six names give four dual pairs. Reserve one for phase and three independent data bits remain.',22)
txt(1130,49,'COMPARISON BY INEQUALITY',16,muted,mono,spacing=1.7)
txt(1130,106,'d = A + B + C + D + E + F',33,mint,serif)
txt(1130,154,'Distinct names give 1. Each name against itself gives 0.',20)
line(60,192,1740,192,muted,1,.37)
line(1079,223,1079,859,muted,1,.3)
txt(60,239,'CHOOSE A AND B AS ANCHORS',18,'#A8E0E1',mono,spacing=1.45,bold=600)
txt(60,279,'Each colored line joins the two names in a sum. Any two names can serve as anchors.',21)
txt(1130,239,'COMPARE EACH SHIFT WITH EACH CONTROL',18,'#A8E0E1',mono,spacing=1.3,bold=600)
txt(1130,279,'Rows use A. Columns use B. Colors mark the shared name.',20)

# Parallel projection of six actual octahedron vertices. Its geometry only lays out the sums.
tilt=radians(18)
raw={'A':(-1,0,0),'B':(1,0,0),'C':(0,-cos(tilt),-sin(tilt)),'D':(0,-sin(tilt),cos(tilt))}
for s,i in [('E','C'),('F','D')]: raw[s]=tuple(-v for v in raw[i])
def project(x,y,z):
    return round(570+450*(.93*x+sqrt(1-.93**2)*z),2),round(548+222*y,2),.93*z-sqrt(1-.93**2)*x
pos={s:project(*v) for s,v in raw.items()}

def plane(chars,c,opacity):
    pts=' '.join(f'{pos[s][0]},{pos[s][1]}' for s in chars)
    put(f'<polygon points="{pts}" fill="{c}" fill-opacity="{opacity}"/>')
for i,j in zip(slots,slots[1:]+slots[0]):
    for s in 'AB':
        plane(s+i+j,'#6CB6D4',.041)
plane('CDEF','url(#floor)',.95)
for i,j in zip(slots,slots[1:]+slots[0]):
    line(*pos[i][:2],*pos[j][:2],'#809EBE',1,.4,'4 5')

def tube(s,i):
    x,y,z=pos[s]
    u,v,w=pos[i]
    c=colors[i]
    assert abs(sum((f-g)**2 for f,g in zip(raw[s],raw[i]))-2)<1e-9
    put(f'<g><title>{s} + {i} — {("shift" if s=="A" else "control")}</title>')
    for sw,col,op,off in [(17,'#081423',.94,0),(13,c,.16,0),(9,c,.4,0),(6,c,.86+.12*w,0),(1.5,paper,.62,-1)]:
        line(x,y+off,u,v+off,col,sw,op)
    put('</g>')

for i in sorted(slots,key=lambda i:pos[i][2]):
    for s in 'AB': tube(s,i)
for s in 'AB':
    x,y,z=pos[s]
    for i in slots:
        u,v,w=pos[i]
        # Place the labels over the solid sums they identify.
        k=(323 if s+i in ('AE','BC') else 199 if i in 'CE' else 155)/abs(x-u)
        h,g=round(x+(u-x)*k,2),round(y+(v-y)*k,2)
        rect(h-39,g-16,78,32,'#08192D',colors[i],1.1,7,.74)
        txt(h,g+7,s+'+'+i,19,colors[i],mono,'middle',600,.85)

for s in names:
    x,y,w=pos[s]
    c=colors.get(s,paper)
    r=43 if s in 'AB' else 34+w*4
    put(f'<circle cx="{x}" cy="{y}" r="{r+4}" fill="#071426"/><circle cx="{x}" cy="{y}" r="{r}" fill="url(#sphere)" stroke="{c}" stroke-width="2.1"/><circle cx="{x}" cy="{y}" r="{r-5}" stroke="{c}" stroke-opacity=".25" fill="none"/>')
    txt(x,y+11,s,35 if s in 'AB' else 31,c,serif,'middle',500)
for x,label in [(151,'SHIFTS'),(989,'CONTROLS')]:
    txt(x,626,label,15,muted,mono,'middle',600,1.15)
txt(569,843,'The diagram groups sums by name. The comparison rule gives no preferred axes.',19,muted,sans,'middle')

for j,i in enumerate(slots):
    x=1335+108*j
    y=416+89*j
    c=colors[i]
    txt(x,353,'B+'+i,21,c,mono,'middle',600,1)
    txt(1208,y+8,'A+'+i,21,c,mono,'middle',600,1)
    for k,h in enumerate(slots):
        value=matrix[i,h]
        u=1335+108*k
        rect(u-49,y-40,98,80,c if value else 'url(#panel)',c if value else '#35526A',1,7,.74)
        txt(u,y+11,value,32,'#081F30' if value else '#91AAC0',mono,'middle',650 if value else 500)
txt(1130,788,'Comparing two sums of two names counts their',20)
txt(1130,822,'overlap modulo two. The same index gives one shared name.',20)
line(60,888,1740,888,muted,1,.37)
line(901,914,901,1080,muted,1,.3)
txt(60,933,'RESERVE C FOR PHASE',16,mint,mono,spacing=1.6)
put(f'<text x="60" y="988" fill="{paper}" font-family="{serif}" font-size="35">I = X<tspan dy="9" font-size="21">A+C</tspan><tspan dy="-9"> Z</tspan><tspan dy="9" font-size="21">B+C</tspan></text>')
for j,val in enumerate(('+1','+i','−1','−i','+1')):
    x=349+111*j
    txt(x,988,val,33,mint,serif,'middle',500)
    if j<4: txt(x+55,984,'→',24,muted,sans,'middle')
txt(60,1036,'The control acts first, then the shift. Each step multiplies the phase by i.',20)
txt(60,1074,'Two steps add d and reverse the sign. Four steps restore the witness.',19,muted)
txt(938,933,'KEEP D, E AND F FOR DATA',16,'#A8E0E1',mono,spacing=1.55)
txt(938,988,'8 addresses  ×  4 phases  =  32 witnesses',32,paper,serif)
txt(938,1036,'Each data shift toggles just its matching control bit. I preserves all three.',20)
txt(938,1074,'The same quarter-turn commutes with all six data gates.',19,muted)
put('</svg>')
Path(__file__).with_name('anchor-plate.svg').write_text('\n'.join(out),encoding='utf-8')
