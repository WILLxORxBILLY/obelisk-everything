#!/usr/bin/env python3
"""Draw the four binary carry values and check the phase law and projection.
Pure Python 3, no network, fonts, raster media or third-party libraries required.
"""
from html import escape
from itertools import product
from math import cos, sin, radians
from pathlib import Path
from random import Random

def add(a,b):
    y,k=a%2,a//2
    z,l=b%2,b//2
    return (y^z)+2*(k^l^(y&z))

def turn(a):
    return (a+1)%4

assert add(0,0)==0
for a,b in product(range(4),repeat=2):
    assert add(a,b)==(a+b)%4
    assert add(turn(a),b)==add(a,turn(b))==turn(add(a,b))
    # Advance one argument at a time, starting at the required output for zero.
    out=0
    for j in range(a+b): out=turn(out)
    assert add(a,b)==out

corners=list(product(range(2),repeat=2))
truth=lambda f: ''.join(str(f(x,y)) for x,y in corners)
affine=sorted({truth(lambda x,y:c^(a&x)^(b&y)) for c,a,b in product(range(2),repeat=3)})
carry=truth(lambda x,y:x&y)
assert carry=='0001'
assert len(affine)==8 and all(word.count('1')%2==0 for word in affine)

# Exhaustive rank-four check, including separate inputs and their diagonal t=s.
def B(u,v):
    return bin((((u&10)>>1)|((u&5)<<1))&v).count('1')%2
def P(a,t):
    flip=t^(B(t,a)*a)
    return t^flip
V=range(16)
for a,b in product(range(1,16),repeat=2):
    detectors=[p for p in V if B(a,p) and B(b,p)]
    assert detectors
    for p in detectors:
        for t,s in product(V,repeat=2):
            assert P(a,t)==B(t,a)*a and P(p,P(b,s))==B(s,b)*p
            assert B(P(a,t),P(p,P(b,s)))==(B(t,a)&B(s,b))
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Phase Carry Theorem</title>
<desc id="desc">A projected unit cube shows the four points of the bit product, at 000, 010, 100, and 111. Fixed probes combined by XOR give even parity. One comparison whose two inputs vary computes the odd carry. This phase law follows if zero plus zero is zero and turning either input advances the shared phase.</desc>
<defs>
 <radialGradient id="space" cx="15%" cy="20%" r="96%"><stop stop-color="#113340"/><stop offset=".53" stop-color="#0B1629"/><stop offset="1" stop-color="#060F20"/></radialGradient>
 <linearGradient id="panel" x2=".85" y2="1"><stop stop-color="#12233A"/><stop offset="1" stop-color="#0B172A"/></linearGradient>
 <linearGradient id="primary" x2="1" y2=".7"><stop stop-color="#14403F"/><stop offset="1" stop-color="#0D2530"/></linearGradient>
 <radialGradient id="halo"><stop stop-color="#64FFE0" stop-opacity=".19"/><stop offset="1" stop-color="#64FFE0" stop-opacity="0"/></radialGradient>
 <radialGradient id="sphere" cx=".31" cy=".2" r=".8"><stop stop-color="#48647A"/><stop offset=".38" stop-color="#203950"/><stop offset=".82" stop-color="#0B1C32"/><stop offset="1" stop-color="#091526"/></radialGradient>
 <linearGradient id="floor" x1="0" y1="0" x2=".8" y2="1"><stop stop-color="#628EAF" stop-opacity=".15"/><stop offset="1" stop-color="#7195B6" stop-opacity=".055"/></linearGradient>
 <radialGradient id="sun"><stop stop-color="#FFBE69" stop-opacity=".34"/><stop offset=".54" stop-color="#FFAB4E" stop-opacity=".1"/><stop offset="1" stop-color="#FF9F33" stop-opacity="0"/></radialGradient>
 <radialGradient id="gold" cx=".32" cy=".23" r=".84"><stop stop-color="#FFF8CF"/><stop offset=".54" stop-color="#FFC078"/><stop offset=".9" stop-color="#C77842"/><stop offset="1" stop-color="#643928"/></radialGradient>
 <radialGradient id="jade" cx=".32" cy=".23" r=".84"><stop stop-color="#D4FFEF"/><stop offset=".54" stop-color="#6FF3CC"/><stop offset=".9" stop-color="#189683"/><stop offset="1" stop-color="#124945"/></radialGradient>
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
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Phase Carry Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'With XOR, constants and fixed probes, one comparison of two variable inputs supplies the carry.',22)
txt(1060,49,'EACH EXPONENT IS  y + 2k  MODULO 4',16,muted,mono,spacing=1.5)
for j,label in enumerate(('LOW BIT','HIGH BIT')):
    y=104+48*j
    txt(1060,y,label,16,muted,mono,spacing=1.2)
    txt(1204,y+1,('y₁ XOR y₂','k₁ XOR k₂ XOR')[j],25,paper,sans)
txt(1394,153,'(y₁ AND y₂)',25,amber,sans,bold=600)
line(60,192,1740,192,muted,1,.37)
line(925,223,925,859,muted,1,.29)
txt(60,240,'ONE RAISED CORNER',18,amber,mono,spacing=1.4,bold=600)
txt(60,280,'Each point gives (y₁, y₂, carry). A carry occurs only when both low bits equal 1.',21)

# Orthographic projection of the literal unit cube. All coordinates are binary.
az,el=radians(32),radians(18)
def pos(a,b,c):
    horizontal=a*cos(az)-b*sin(az)
    depth=a*sin(az)+b*cos(az)
    return round(405+349*horizontal,2),round(824-349*(depth*sin(el)+c*cos(el)),2)

def face(vertices,col,op):
    pts=' '.join(f'{x},{y}' for x,y in map(lambda q:pos(*q),vertices))
    put(f'<polygon points="{pts}" fill="{col}" fill-opacity="{op}"/>')
face(((0,1,0),(1,1,0),(1,1,1),(0,1,1)),blue,.04)
face(((1,0,0),(1,1,0),(1,1,1),(1,0,1)),blue,.048)
face(((0,0,0),(1,0,0),(1,1,0),(0,1,0)),mint,.073)
for i in (.25,.5,.75):
    for one,two in [((0,i,0),(1,i,0)),((i,0,0),(i,1,0)),
                    ((0,1,i),(1,1,i)),((1,0,i),(1,1,i)),
                    ((i,1,0),(i,1,1)),((1,i,0),(1,i,1))]:
        line(*pos(*one),*pos(*two),blue,1,.125)
edges=[]
for q in product(range(2),repeat=3):
    for j in range(3):
        if q[j]:continue
        h=tuple(a^(i==j) for i,a in enumerate(q))
        edges.append((q,h))
        back=(1,1,0) in (q,h)
        base=q[2]==h[2]==0
        col=mint if base else '#AAC8E0'
        line(*pos(*q),*pos(*h),col,2.4 if base else 1.8,.52 if back else .76,'6 5' if back else 'none')
assert len(edges)==12
for q in product(range(2),repeat=3):
    x,y=pos(*q)
    put(f'<circle cx="{x}" cy="{y}" r="5" fill="#0C2438" stroke="{blue}" stroke-width="1.5"/>')
top=pos(1,1,1)
foot=pos(1,1,0)
u,v=top
X,Y=foot
for w,opacity in [(24,.05),(15,.12),(8,.37),(4,1)]:
    line(u,v+30,X,Y,amber,w,opacity)
for offset in (153,170):
    put(f'<path d="M{u-12},{v+offset+10} l12,-13 12,13" stroke="#101B29" fill="none" stroke-width="8"/>')
    put(f'<path d="M{u-12},{v+offset+10} l12,-13 12,13" stroke="{amber}" fill="none" stroke-width="4"/>')
put(f'<ellipse cx="{X}" cy="{Y}" rx="23" ry="8" fill="#081627" stroke="{amber}" stroke-width="1.6" stroke-dasharray="4 3"/>')
txt(u+30,v+169,'carry = 1',20,amber,mono,bold=600)
for x,y in corners:
    k=x&y
    U,V=pos(x,y,k)
    col=amber if k else mint
    radius=28 if k else 24
    fill='gold' if k else 'jade'
    put(f'<g><title>Low bits {x}, {y} give carry {k}</title>')
    put(f'<circle cx="{U}" cy="{V}" r="85" fill="url(#{("sun" if k else "halo")})"/>')
    put(f'<circle cx="{U}" cy="{V}" r="{radius+4}" fill="#0C1A28" stroke="{col}" stroke-width="1.1" stroke-opacity=".6"/><circle cx="{U}" cy="{V}" r="{radius}" fill="url(#{fill})" stroke="{col}" stroke-width="1.5"/>')
    txt(U,V+8,k,24,'#072526' if not k else '#392413',mono,'middle',700)
    dx,dy,align={(0,0):(-43,8,'end'),(0,1):(-39,8,'end'),(1,0):(42,8,'start'),(1,1):(46,5,'start')}[x,y]
    txt(U+dx,V+dy,f'({x},{y},{k})',22,col,mono,align,bold=600)
    put('</g>')
txt(570,838,'y₁',24,mint,serif,'middle',500,0,True)
txt(236,809,'y₂',24,mint,serif,'middle',500,0,True)

txt(970,240,'WHY FIXED PROBES FALL SHORT',18,'#A8E0E1',mono,spacing=1.35,bold=600)
txt(970,280,'With k₁ and k₂ fixed, XOR of fixed-probe readings and constants',21)
txt(970,312,'is affine in y₁ and y₂. All eight possible tables have even parity.',21)
txt(970,357,'INPUT ORDER    00   01   10   11',16,muted,mono,spacing=1.35)
for j,word in enumerate(affine):
    x=970+(j%4)*194
    y=379+(j//4)*60
    rect(x,y,166,49,'url(#panel)','#6A96AF',1.1,6,.65)
    for i,ch in enumerate(word):
        txt(x+29+36*i,y+33,ch,23,mint if ch=='1' else muted,mono,'middle',600)
txt(970,535,'The carry has odd parity.',22,paper)
txt(1290,535,'0 XOR 0 XOR 0 XOR 1 = 1',23,amber,mono,bold=600)
line(970,574,1740,574,muted,1,.32)
txt(970,622,'ONE COMPARISON WITH TWO VARIABLE INPUTS',17,'#A8E0E1',mono,spacing=1.1,bold=600)
txt(970,665,'Take y₁ = B(t,a) and y₂ = B(t,b). Choose p with B(a,p) = B(b,p) = 1.',20)
def mathline(x,y,size,content):
    # An underscore before a letter means a mathematical subscript.
    markup=''
    sub=False
    for c in content:
        if c=='_':sub=True
        elif sub:
            markup+=f'<tspan dy="6" font-size="{int(size*.68)}" font-style="italic">{escape(c)}</tspan><tspan dy="-6">&#8203;</tspan>'
            sub=False
        else:markup+=escape(c)
    put(f'<text x="{x}" y="{y}" fill="{paper}" font-family="{serif}" font-size="{size}">{markup}</text>')
mathline(970,720,29,'P_a(t) = t + flip_a(t) = B(t,a)a')
txt(970,766,'The inputs reduce to y₁a and y₂p. Their comparison gives the carry.',20)
mathline(970,829,31,'B(P_a(t), P_p(P_b(t)))')
txt(1237,829,'=  y₁ AND y₂',28,amber,sans,bold=600)
line(60,888,1740,888,muted,1,.37)
txt(60,934,'THE EXTRA REQUIREMENT',16,'#87DBD2',mono,spacing=1.55)
txt(60,982,'Set the shared phase to zero at (0, 0). Require a quarter-turn of either input to advance the shared phase by one quarter-turn.',23)
txt(60,1029,'Starting from zero, take the requested number of steps on each input. The output must be their sum modulo four.',22)
txt(60,1074,'The comparison algebra supplies the carry once this rule for combining phases is chosen.',20,muted)
put('</svg>')
Path(__file__).with_name('carry-plate.svg').write_text('\n'.join(out),encoding='utf-8')
