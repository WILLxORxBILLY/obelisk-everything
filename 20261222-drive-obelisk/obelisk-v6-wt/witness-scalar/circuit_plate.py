#!/usr/bin/env python3
"""Draw the eight exact register traces for a two-flip circuit. Run beside gate_check.py."""
import sys
sys.dont_write_bytecode = True
from html import escape
from math import atan2, degrees
from pathlib import Path
from random import Random
from gate_check import F, B, E, add, flip, root, compose, d

a,b = 2,1
stages = (E,flip(b),compose(add(a),flip(b)),compose(flip(b^d),add(a),flip(b)))
assert stages[-1] == root(a,b)
traces = {t: tuple(F[p[i]] for p in stages) for i,t in enumerate(F)}
for t,(s,u,v,w) in traces.items():
    x = (t>>1) & 1
    assert s == t and u == t^x and v == u^2 and w == t^2^(8*x)
    assert B(t,b) == B(v,b^d) == x
focus = 6
assert traces[focus] == (6,7,5,12)
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Two-Flip Theorem</title>
<desc id="desc">Colored paths show the eight witnesses through a flip at b, a fixed join with a, and a flip at b plus d. Follow 0110 to 0111, then 0101 and finally 1100. Two flips are necessary with fixed directions, constants and XOR.</desc>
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
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Two-Flip Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'Two comparison flips and one fixed join implement the quarter-turn R in a single register.',23)
txt(1130,48,'FOUR-BIT REGISTER    /    t = k1xy',16,muted,mono,spacing=1.6)
txt(1130,104,'R(t) = t + a + xd',37,mint,serif)
txt(1130,151,'d = 1000     a = 0010     b = 0001',20,paper,mono)
line(60,192,1740,192,muted,1,.37)

order = [6,7,4,5,13,12,15,14]
colors = dict(zip(order, (mint,'#99B8FF','#F8B880','#C4A0F8','#EF9DBC','#90D6EE','#F5DA94','#92ACA9')))
axes = (152,650,1148,1646)
def pos(i,t):
    n = order.index(t)
    return axes[i]+(12 if n<4 else -12), 344+65*n+(16 if n>=4 else 0)

for i,(label,action) in enumerate([('FLIP AT b','Toggle y when x is 1.'),
                                    ('JOIN WITH a','Toggle x for every witness.'),
                                    ('FLIP AT b + d','Toggle k and y when the new x is 0.')]):
    x=(axes[i]+axes[i+1])/2
    txt(x,238,f'0{i+1}   /   {label}',19,'#A8E0E1',mono,'middle',650,1.3)
    txt(x,270,action,19,paper,sans,'middle')
for x,name in [(axes[0]+12,'INPUT'),(axes[3]+12,'OUTPUT')]:
    txt(x,268,name,15,muted,mono,'middle',600,2)

# Two offset banks of four register addresses. All four columns use the same order.
for n,t in enumerate(order):
    x,y=pos(0,t)
    line(x-64,y,x+1558,y,'#93B6CF',1,.14,'4 8')
for x in axes:
    for bank in (0,1):
        cx=x+(12 if bank==0 else -12)
        y=344+bank*276
        rect(cx-74,y-34,148,263,'#0A192A','#7FB4D6',1,10,.24)
        line(cx-61,y-34,cx+61,y-34,'#A8CFDF',1,.52)
        for i in range(3):
            line(cx-65,y+32+65*i,cx+65,y+32+65*i,'#92AEC4',.7,.19)

def wire(i,t):
    s,r=traces[t][i:i+2]
    x,y=pos(i,s)
    X,Y=pos(i+1,r)
    x+=56
    X-=56
    c=colors[t]
    bright=t==focus
    # The dark outer stroke leaves a gap at all projected wire crossings.
    span=(X-x)*.42
    curve=f'M{x},{y} C{x+span:.1f},{y} {X-span:.1f},{Y} {X},{Y}'
    put('<g fill="none">')
    for width,ink,op,dy in [(18,'#060F20',.99,2),(15,c,.11 if bright else .045,0),
                             (10,c,.22 if bright else .10,0),(6 if bright else 4.5,c,1 if bright else .77,0),
                             (1.6 if bright else .85,'#FFFFFF',.75 if bright else .45,-1)]:
        put(f'<path d="{curve}" transform="translate(0 {dy})" stroke="{ink}" stroke-width="{width}" opacity="{op}"/>')
    put('</g>')
    h=.84
    j=1-h
    u=x*j**3 + 3*(x+span)*j*j*h + 3*(X-span)*j*h*h + X*h**3
    v=y + (Y-y)*(3*j*h*h+h**3)
    angle=degrees(atan2(6*j*h*(Y-y),3*span*(j*j+h*h)+6*j*h*(X-x-2*span)))
    put(f'<path d="M-10,-9 L12,0 L-10,9 L-6,0 Z" transform="translate({u:.2f} {v:.2f}) rotate({angle:.2f})" fill="{c}" stroke="#081728" stroke-width="1.3"/>')

for i in range(3):
    for t in order[::-1]:
        wire(i,t)

for t in order:
    c=colors[t]
    for i,s in enumerate(traces[t]):
        x,y=pos(i,s)
        hi = t==focus
        put(f'<g transform="translate({x},{y})"><title>Input {t:04b} after {i} operations — {s:04b}</title>')
        put(f'<path d="M-57,-14 l10,-8 h103 l-10,8 Z M46,-14 l10,-8 v34 l-10,8 Z" fill="{c}" fill-opacity="{.42 if hi else .16}" stroke="{c}" stroke-width="1" stroke-opacity=".6"/>')
        rect(-57,-14,103,34,mint if hi else 'url(#panel)',c,1.35,2,.94 if hi else .62)
        txt(-5,11,f'{s:04b}',23,'#08272A' if hi else c,mono,'middle',700 if hi else 500,2.5)
        for port in ([-57] if i else [])+([56] if i<3 else []):
            put(f'<circle cx="{port}" cy="0" r="4.3" fill="{c}" stroke="#07182A" stroke-width="1.4"/>')
        put('</g>')

line(60,881,1740,881,muted,1,.37)
line(716,915,716,1080,muted,1,.32)
txt(60,927,'FOLLOW THE MINT PATH',16,mint,mono,spacing=1.75)
for n,s in enumerate(traces[focus]):
    txt(59+n*153,985,f'{s:04b}',35,mint,mono,bold=600)
    if n<3:
        u=167+n*153
        line(u,974,u+23,974,mint,2)
        put(f'<path d="M{u+16},967 l8,7 -8,7" stroke="{mint}" stroke-width="2" fill="none"/>')
txt(60,1033,'Both flips fire. Their changes to y cancel.',21)
txt(60,1072,'Each color follows one input. Addition is bitwise XOR.',18,muted)
txt(756,927,'WHY ONE FLIP CANNOT WORK',16,'#A8E0E1',mono,spacing=1.65)
txt(756,970,'Allow XOR, constants and flips t → t + B(t,e)e at fixed directions e.',21)
txt(756,1005,'With at most one flip, every injective output has the form t + c + B(t,e)e, allowing e = 0.',20)
txt(756,1040,'Inputs differing by a give outputs of R differing by a + d. This forces e = d',20)
txt(756,1075,'and B(a,d) = 1. The comparison B(a,d) actually gives 0.',20)
put('</svg>')
Path(__file__).with_name('circuit-plate.svg').write_text('\n'.join(out),encoding='utf-8')
