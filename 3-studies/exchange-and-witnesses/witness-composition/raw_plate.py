#!/usr/bin/env python3
"""Render the Four-Name Theorem and check every anchored four-name table.
Run with Python 3, no third-party libraries or external assets required.
"""
from html import escape
from itertools import combinations, product
from math import cos, radians, sin, sqrt
from pathlib import Path
from random import Random

names = 'dpuv'
matchings=(('dp','uv'),('pu','vd'),('du','pv'))
def edge(e):
    return frozenset(e)

all_edges={edge(e) for e in combinations(names,2)}
assert {edge(e) for m in matchings for e in m}==all_edges
assert all(set(a+b)==set(names) for a,b in matchings)
def check(edges):
    """Evaluate B in the formal span before quotienting by invisible rows."""
    assert edges<=all_edges and edge('dp') in edges
    def B(U,V):
        return sum(edge(a+b) in edges for a in U for b in V) % 2
    def residual(q):
        return q + 'd'*B(q,'p') + 'p'*B(q,'d')
    u,v=residual('u'),residual('v')
    assert all(B(q,t)==0 for q in (u,v) for t in 'dp')
    terms=tuple(int(edge(a) in edges and edge(b) in edges) for a,b in matchings)
    parity=sum(terms)%2
    assert B(u,v)==parity
    # The profile count independently measures whether four independent rows survive.
    answers={tuple(B(w,t) for t in names) for j in range(5) for w in combinations(names,j)}
    assert len(answers)==(16 if parity else 4)
    return terms,parity

for flags in product((False,True),repeat=5):
    chosen={edge('dp')}|{edge(a) for a,f in zip(('uv','pu','vd','du','pv'),flags) if f}
    check(chosen)

examples=(('Path','P₄',('dp','pu','uv'),[1,1,2,2]),
          ('Cycle','C₄',('dp','pu','uv','vd'),[2,2,2,2]),
          ('Complete graph','K₄',('dp','pu','uv','vd','du','pv'),[3,3,3,3]))

# A regular tetrahedron with base circumradius 1 and all six lengths sqrt(3).
base={'d':(-sqrt(3)/2,-.5,0),'u':(sqrt(3)/2,-.5,0),'v':(0,1,0),'p':(0,0,sqrt(2))}
for a,b in combinations(names,2):
    assert abs(sum((u-v)**2 for u,v in zip(base[a],base[b]))-3)<1e-10

def project(x,y,z):
    turn,tilt=radians(-9),radians(16.5)
    sx=x*cos(turn)-y*sin(turn)
    sy=y*cos(turn)+x*sin(turn)
    return (round(212*sx,2),round(630+212*(sy*sin(tilt)-z*cos(tilt)),2),sy*cos(tilt)+z*sin(tilt))

positions={i:project(*coords) for i,coords in base.items()}
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Four-Name Theorem</title>
<desc id="desc">The four original names d, p, u, v are the vertices of a regular tetrahedron. Each color marks a pair of opposite edges. Count it when both edges are present. The path, cycle and complete graph have one, two and three perfect matchings. The residual comparison is 1, 0 and 1, respectively.</desc>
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
colors=(mint,amber,lilac)
slate='#7792AA'
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Four-Name Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'Fix a positive pair d, p. An odd matching count reveals a second independent pair.',23)
txt(1060,49,'HOW TO COUNT A PERFECT MATCHING',16,muted,mono,spacing=1.55)
txt(1060,95,'Two opposite edges of one color cover all four names once.',22)
txt(1060,128,'Count that color only when both edges are solid.',22)
for x,label,color,dash in [(1060,'B = 1    PRESENT',mint,'none'),(1400,'B = 0    ABSENT',slate,'6 6')]:
    line(x,162,x+55,162,color,4 if dash=='none' else 2.5,1,dash)
    txt(x+71,168,label,16,muted,mono,spacing=.65)
line(60,192,1740,192,muted,1,.37)
for x in (614,1186): line(x,221,x,859,muted,1,.25)

def polygon(vertices,fill,opacity):
    points=' '.join(f'{positions[i][0]},{positions[i][1]}' for i in vertices)
    put(f'<polygon points="{points}" fill="{fill}" fill-opacity="{opacity}"/>')

def tube(e,c,positive):
    a,b=e
    x,y,_=positions[a]
    X,Y,_=positions[b]
    put(f'<g><title>{a} and {b} — comparison {int(positive)}</title>')
    if positive:
        for pen,width,alpha in [('#081525',19,.96),(c,15,.13),(c,10,.42),(c,7,1),('#FFFFFF',1.8,.65)]:
            off=-1.35 if pen=='#FFFFFF' else 0
            line(x,y+off,X,Y+off,pen,width,alpha)
    else:
        line(x,y,X,Y,slate,2.4,.87,'6 7')
    put('</g>')

def node(i):
    x,y,depth=positions[i]
    r=30+depth*3
    rim='#DAF4FE' if i in 'dp' else '#9EBAD5'
    put(f'<g><title>Original name {i}</title><circle cx="{x}" cy="{y}" r="{r+4}" fill="#081426"/>')
    put(f'<circle cx="{x}" cy="{y}" r="{r}" fill="url(#sphere)" stroke="{rim}" stroke-width="1.9"/>')
    put(f'<circle cx="{x}" cy="{y}" r="{r-4}" stroke="{rim}" stroke-opacity=".19" fill="none"/>')
    txt(x-1,y+9,i,34,paper,serif,'middle',500,0,True)
    put('</g>')

for j,(title,graph,raw,degrees) in enumerate(examples):
    edges={edge(e) for e in raw}
    assert sorted(sum(i in e for e in edges) for i in names)==degrees
    terms,parity=check(edges)
    assert sum(terms)==j+1
    ink=mint if parity else amber
    cx=328+j*572
    put(f'<g transform="translate({cx} 0)"><title>{title} with {sum(terms)} perfect matching(s)</title>')
    txt(-244,253,title,32,paper,serif,bold=400)
    txt(-244,286,graph,21,muted,serif)
    txt(242,252,f'{sum(terms)} MATCHING'+('S' if j else ''),17,ink,mono,'end',650,1.45)
    polygon('dup','#ADC6DF',.045)
    polygon('duv','url(#floor)',1)
    polygon('pvd','#649CCA',.055)
    polygon('puv','#64CAC8',.041)
    # Dashed guides and back edges first. The solid pv is in front of du.
    for present in (False,True):
        for e in ('du','dp','pu','vd','uv','pv'):
            if (edge(e) in edges)!=present: continue
            c=next(colors[k] for k,m in enumerate(matchings) if e in m)
            tube(e,c,present)
    for i in 'duvp': node(i)
    for k,((a,b),value,c) in enumerate(zip(matchings,terms,colors)):
        x=-159+159*k
        txt(x,767,f'{a}  ·  {b}',21,c,serif,'middle',500,0,True)
        txt(x,811,str(value),31,c if value else muted,mono,'middle',600)
        if k<2: txt(x+79,808,'+',24,muted,serif,'middle')
    txt(0,856,'B(u′, v′) = '+str(parity),25,ink,serif,'middle',600)
    put('</g>')

line(60,889,1740,889,muted,1,.37)
line(735,922,735,1080,muted,1,.28)
txt(60,936,'REMOVE THE FIRST PAIR',16,'#87DBD2',mono,spacing=1.55)
txt(60,986,'q′ = q + B(q, p)d + B(q, d)p',30,paper,serif)
txt(60,1033,'Apply this to u and v in the completed comparison space.',20)
txt(60,1069,'Both residuals now compare to zero against d and p.',19,muted)
txt(777,936,'THE RESIDUAL COMPARISON    /    SUM MODULO TWO',16,'#87DBD2',mono,spacing=1.45)
put(f'<text x="777" y="986" fill="{paper}" font-family="{serif}" font-size="28">B(u′, v′) = <tspan fill="{mint}">B(d,p)B(u,v)</tspan> + <tspan fill="{amber}">B(p,u)B(v,d)</tspan> + <tspan fill="{lilac}">B(d,u)B(p,v)</tspan></text>')
txt(777,1033,'An odd count certifies a second pair. An even count rules out this quartet only.',20)
txt(777,1069,'The tetrahedron displays the comparisons. It gives no preferred axes.',19,muted)
put('</svg>')
Path(__file__).with_name('raw-plate.svg').write_text('\n'.join(out),encoding='utf-8')
