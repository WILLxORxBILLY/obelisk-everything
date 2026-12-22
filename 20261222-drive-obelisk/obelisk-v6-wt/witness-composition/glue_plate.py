#!/usr/bin/env python3
"""Render the shared-sign quotient of two rank-four witness systems.
Verify every XOR response, double sign orbit and complex phase class in this example.
Run with Python 3. This script needs no third-party modules or external files.
"""
from html import escape
from itertools import product
from pathlib import Path
from random import Random

def B(t,u):
    return bin((((t&10)>>1)|((t&5)<<1))&u).count('1') % 2

def t(x,p):
    # In k1xy the exponent p is y + 2k.
    return 4 | (x<<1) | ((p&2)<<2) | (p&1)

def witness(s):
    x,y,p,q=s
    return (t(x,p),t(y,q))

def move(s,k):
    x,y,p,q=s
    return (x,y,(p+k)%4,(q-k)%4)

def phase(s):
    x,y,p,q=s
    return (x,y,(p+q)%4)

def answer(pair,probe):
    return B(pair[0],probe[0])^B(pair[1],probe[1])

def bits(pair):
    return f'({pair[0]:04b}, {pair[1]:04b})'

states=list(product(range(2),range(2),range(4),range(4)))
probes=[witness(s) for s in states]
assert len(set(probes))==64 and all(B(ti,8) for pair in probes for ti in pair)
profiles={s:tuple(answer(witness(s),w) for w in probes) for s in states}
samples=((4,4),(6,4),(4,6))
def reading(s):
    return ''.join(str(answer(witness(s),w)) for w in samples)

for s in states:
    assert witness(move(s,2))==tuple(v^8 for v in witness(s))
    assert {u for u in states if profiles[u]==profiles[s]}=={s,move(s,2)}
    assert {u for u in states if phase(u)==phase(s)}=={move(s,k) for k in range(4)}
    assert {u for u in states if u[:2]==s[:2] and reading(u)==reading(s)}=={s,move(s,2)}
counts=(len(probes),len(set(profiles.values())),len(set(map(phase,states))))
assert counts==(64,32,16)
focus=(0,0,0,0)
rival=move(focus,1)
assert reading(focus)=='000' and reading(rival)=='100'
assert phase(focus)==phase(rival) and profiles[focus]!=profiles[rival]

paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Shared Sign Theorem</title>
<desc id="desc">For two rank-four systems, combined XOR readings distinguish 32 of the 64 witness pairs up to simultaneous sign reversal. Balancing complex phases further identifies pairs with different readings. At data address (0, 0) the exponent pairs (0, 0) and (1, 3) both give phase +1, but the first displayed probe distinguishes them.</desc>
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
colors=(mint,blue,amber,lilac)
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Shared Sign Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'The two rank-four systems share a sign. The complex tensor product loses one more bit.',22)
txt(1110,49,'ACROSS ALL FOUR DATA ADDRESSES',16,muted,mono,spacing=1.65)
for j,(value,title) in enumerate(zip(counts,('WITNESS PAIRS','XOR PROFILES','PHASE LABELS'))):
    x=1188+230*j
    txt(x,122,str(value),57,mint if j==1 else paper,serif,'middle',400)
    txt(x,158,title,15,muted,mono,'middle',600,1.15)
    if j<2:
        line(x+88,104,x+140,104,muted,2)
        put(f'<path d="M{x+130},96 l12,8 -12,8" stroke="{muted}" stroke-width="2" fill="none"/>')
line(60,192,1740,192,muted,1,.37)

for x,title,desc in [
    (323,'16 EXPONENT PAIRS','At data address (0, 0), each row flips both signs.'),
    (900,'8 COMPARISON PROFILES','The three probes below distinguish all eight rows.'),
    (1462,'4 COMPLEX PHASES','Now also identify (p, q) with (p + 1, q − 1).')]:
    txt(x,239,title,18,'#A8E0E1',mono,'middle',600,1.3)
    txt(x,278,desc,19,paper,sans,'middle')
txt(155,325,'(p, q)',19,muted,serif,'middle',500,0,True)
txt(480,325,'(p + 2, q + 2)',19,muted,serif,'middle',500,0,True)
txt(900,325,'XOR ANSWERS',15,muted,mono,'middle',600,1.3)
put(f'<text x="1444" y="326" fill="{muted}" font-family="{serif}" text-anchor="middle" font-size="22" font-style="italic">i<tspan dy="-8" font-size="16">p+q</tspan></text>')
txt(1620,325,'p + q  MOD 4',15,muted,mono,'middle',600,1.3)

def cable(x,y,X,Y,c,style):
    dx=(X-x)*.46
    curve=f'M{x},{y} C{x+dx:.2f},{y} {X-dx:.2f},{Y} {X},{Y}'
    for sw,ink,op,dy in [(14,'#071529',.93,1),(10,c,.15,0),(5,c,.80,0),(1,'#F0F4FA',.57,-1)]:
        put(f'<path transform="translate(0 {dy})" d="{curve}" fill="none" stroke="{ink}" stroke-width="{sw}" opacity="{op}"/>')
    if style=='arrow':
        put(f'<path d="M{X-46},{Y-8} l17,8 -17,8 4,-8 Z" fill="{c}" stroke="#08182B" stroke-width="1.2"/>')

def phase_node(x,y,pair,c):
    p,q=pair
    put(f'<g><title>Exponents {p} and {q} — witnesses {bits(witness((0,0,p,q)))}</title>')
    rect(x-65,y-19,130,38,'url(#panel)',c,1.2,19,.6)
    txt(x,y+7,f'({p}, {q})',21,c,mono,'middle',600)
    put('</g>')

def record(x,y,s,c):
    put(f'<g transform="translate({x},{y})"><title>XOR readings {reading(s)}</title>')
    put(f'<path d="M-93,-18 l10,-7 h182 l-10,7 Z M89,-18 l10,-7 v37 l-10,7 Z" fill="{c}" fill-opacity=".24" stroke="{c}" stroke-opacity=".72"/>')
    rect(-93,-18,182,37,'#0F2137',c,1.3,2,.96)
    for j,bit in enumerate(reading(s)):
        u=-62+60*j
        if j: line(u-30,-17,u-30,18,c,1,.28)
        if s in (focus,rival):
            rect(u-28,-16,56,33,c,'none',0,1)
        txt(u,9,bit,23,'#08272A' if s in (focus,rival) else c,mono,'middle',600)
    put('</g>')

shown=set()
for j,(c,number) in enumerate(zip(colors,('+1','+i','−1','−i'))):
    center=411+126*j
    points=f'65,{center-53} 548,{center-53} 590,{center+53} 107,{center+53}'
    put(f'<polygon points="{points}" fill="{c}" fill-opacity=".041" stroke="{c}" stroke-opacity=".18"/>')
    for row in range(2):
        s=(0,0,row,(j-row)%4)
        twin=move(s,2)
        assert phase(twin)==phase(s)==(0,0,j) and reading(s)==reading(twin)
        shown.update((s,twin))
        y=center+28*(2*row-1)
        dx=11*(2*row-1)
        cable(220+dx,y,415+dx,y,c,'double')
        for a,sign in [(252+dx,-1),(383+dx,1)]:
            put(f'<path d="M{a+7*sign},{y} l{-15*sign},-7 0,14 Z" fill="{c}"/>')
        cable(545+dx,y,807,y,c,'arrow')
        cable(994,y,1347,center,c,'merge')
        phase_node(155+dx,y,s[2:],c)
        phase_node(480+dx,y,twin[2:],c)
        record(900,y,s,c)
    line(1345,center,1407,center,c,5,.95)
    put(f'<path d="M1372,{center-9} l18,9 -18,9 4,-9 Z" fill="{c}" stroke="#08182B" stroke-width="1.25"/>')
    put(f'<circle cx="1444" cy="{center}" r="42" fill="url(#sphere)" stroke="{c}" stroke-width="2.2"/><circle cx="1444" cy="{center}" r="37" fill="none" stroke="{c}" stroke-opacity=".24"/>')
    txt(1444,center+11,number,34,c,serif,'middle',500)
    txt(1620,center+10,j,30,c,mono,'middle',600)
assert shown=={s for s in states if s[:2]==(0,0)}

line(60,875,1740,875,muted,1,.37)
line(895,910,895,1087,muted,1,.3)
txt(60,922,'HOW TO READ A PROFILE',16,'#87DBD2',mono,spacing=1.65)
txt(60,963,'A witness k1xy has data bit x and phase exponent y + 2k. Exponents wrap modulo 4.',19)
txt(60,1000,'XOR the two local comparisons. The three columns use these probes from left to right.',19)
for j,s in enumerate(samples):
    txt(60+268*j,1042,bits(s),19,paper,mono)
txt(60,1080,'Flipping both signs reverses both comparison bits, preserving their XOR.',19,muted)
txt(936,922,'THE DISTINCTION LOST AT PHASE +1',16,mint,mono,spacing=1.6)
for j,s in enumerate((focus,rival)):
    a,b=witness(s)
    u,v=samples[0]
    y=968+43*j
    txt(936,y,f'({s[2]}, {s[3]})',21,mint,mono)
    txt(1076,y,bits((a,b)),20,paper,mono)
    txt(1312,y,'Probe 1 gives',19,muted)
    txt(1470,y,f'{B(a,u)} XOR {B(b,v)} = {answer((a,b),(u,v))}',21,mint,mono)
txt(936,1051,'Both exponent pairs give +1. The first probe still tells them apart.',20)
txt(936,1084,'Sharing a complex phase therefore requires an extra identification.',19,muted)
put('</svg>')
Path(__file__).with_name('glue-plate.svg').write_text('\n'.join(out),encoding='utf-8')
