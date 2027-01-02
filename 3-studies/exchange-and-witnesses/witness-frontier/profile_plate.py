#!/usr/bin/env python3
"""Check the transitive Weyl budgets and draw two cost-optimal transfer groups.
No third-party code is needed. The register numbering agrees with gates.py.
"""
from html import escape
from math import atan2, degrees, hypot
from pathlib import Path
from random import Random

S=tuple(range(8))
def mul(a,b): return tuple(a[t] for t in b)
def group(*gens):
    Q,seen=[S],{S}
    for a in Q:
        for b in gens:
            v=mul(a,b)
            if v not in seen:
                seen.add(v)
                Q.append(v)
    return frozenset(seen)

# Read r=4x+2k+y. The displayed witness word is k1xy.
def word(r): return f'{(r>>1)&1}1{r>>2}{r&1}'
X=tuple(r^4 for r in S)
Z=tuple(r^(2*(r>>2)) for r in S)
U=tuple(r^1 for r in S)
J=tuple(r^2 for r in S)
V=mul(J,U)
I=tuple((r&4)|((r+1)%4) for r in S)
R=mul(X,Z)
assert mul(R,R)==J and mul(X,X)==mul(Z,Z)==S
assert mul(I,I)==J and mul(U,U)==S
assert all(mul(F,g)==mul(g,F) for F in (I,U,J) for g in (X,Z))

def panels(tag,F):
    H=group(X,Z,F)
    factors=(('',S),('J',J),(tag,F),('J'+tag,mul(J,F)))
    outer=(('',S),('X',X),('Z',Z),('R',R))
    names={h+k or '1':mul(c,g) for h,c in factors for k,g in outer}
    assert len(names)==len(H)==16 and set(names.values())==H
    center={g for g in H if all(mul(g,t)==mul(t,g) for t in H)}
    assert center=={c for k,c in factors}
    orders={}
    for k,g in names.items():
        row=[]
        for t in names.values():
            gt,tg=mul(g,t),mul(t,g)
            bit=int(gt!=tg)
            assert gt==(mul(J,tg) if bit else tg)
            assert all((gt[s]!=tg[s])==bool(bit) for s in S)
            row.append(bit)
        orders[k]=tuple(row)
    assert orders['R']==tuple(a^b for a,b in zip(orders['X'],orders['Z']))
    target=tuple(k for k,row in orders.items() if row==orders['R'])
    assert target==('R','JR',tag+'R','J'+tag+'R')
    assert {names[k] for k in target}=={mul(c,R) for c in center}
    squares={k:mul(g,g) for k,g in names.items()}
    assert all(s in (S,J) for s in squares.values())
    assert [squares[k] for k in target]==([J,J,S,S] if F==I else [J]*4)
    assert any(squares[k]==S for k in target)==any(mul(c,c)==J for c in center)
    for c in center:
        t=mul(c,R)
        assert mul(t,t)==mul(mul(c,c),J)
    return tuple(names),orders,('X','Z')+target,squares

examples=(panels('I',I),panels('U',U))
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Reversible Profile Theorem</title>
<desc id="desc">The profile records whether a gate and each available probe give different results in opposite orders. R equals XZ. In the cyclic case R, JR, IR and JIR share its profile, while IR and JIR square to the identity. In the Klein case R, JR, UR and JUR all square to the sign swap. A self-inverse representative exists exactly when a central gate squares to J.</desc>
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
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Reversible Profile Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'All these gates have inverses. Which gates with the profile of R = XZ are their own inverses?',22)
txt(1110,49,'READ A ROW AGAINST ALL 16 GATES',16,muted,mono,spacing=1.45)
txt(1110,98,'0 means the two orders agree. 1 means they differ.',21)
txt(1110,138,'The last column gives the result of acting twice.',21)
txt(1110,170,'1 is the identity. J is the sign swap.',19,muted)
line(60,192,1740,192,muted,1,.37)
line(900,215,900,825,muted,1,.32)

def mark(x,y,val,ink,hero):
    w,h=15.5,18.5
    put(f'<g transform="translate({x},{y})">')
    if val:
        put(f'<path d="M{-w},{-h} l4,-5 h{2*w} l-4,5 Z" fill="{ink}" fill-opacity=".63"/>')
        put(f'<path d="M{w},{-h} l4,-5 v{2*h} l-4,5 Z" fill="{ink}" fill-opacity=".34"/>')
        rect(-w,-h,2*w,2*h,ink,ink,0,2)
        txt(0,7,1,21,'#08182C',mono,'middle',700)
    else:
        rect(-w,-h,2*w,2*h,'#101F32',ink,.85,2,.33)
        txt(0,7,0,20,ink if hero else muted,mono,'middle',500)
    put('</g>')

for idx,(names,orders,rows,squares) in enumerate(examples):
    start=59+881*idx
    tag=('I','U')[idx]
    col=(mint,amber)[idx]
    title=('Cyclic center','Klein center')[idx]
    num=sum(squares[k]==S for k in rows[2:])
    txt(start,246,title,33,paper,serif,bold=400)
    txt(start+798,241,f'{num} SELF-INVERSE MATCHES',16,col,mono,'end',600,1.05)
    txt(start,287,'H = ⟨X, Z, '+tag+'⟩',25,paper,serif)
    txt(start+798,286,('I² = J     ·     J² = 1','U² = J² = (JU)² = 1')[idx],23,col,serif,'end')
    xp=lambda i:start+91+39*i+(i//4)*9
    end=start+758
    txt(start+26,344,'GATE',14,muted,mono,'middle',600,1.15)
    txt(end,344,'SQUARE',14,muted,mono,'middle',600,.9)
    for i,k in enumerate(names):
        txt(xp(i),344,k,16,paper,mono,'middle',600)
    for j in range(3):
        x=xp(4*j+3)+25
        line(x,322,x,750,muted,.9,.25)
    for i,k in enumerate(rows):
        y=(387,445,547,606,665,724)[i]
        sq=squares[k]
        ink=blue if i<2 else (mint if sq==S else amber)
        if i>=2 and sq==S:
            rect(start-5,y-28,809,54,'url(#primary)',ink,.85,5,.37)
        txt(start+26,y+8,k,23,ink,mono,'middle',600)
        put(f'<g><title>Gate {k} — profile '+''.join(map(str,orders[k]))+' — square '+('identity' if sq==S else 'J')+'</title>')
        for z,val in enumerate(orders[k]):mark(xp(z),y,val,ink,i>=2)
        txt(end,y+9,'1' if sq==S else 'J',27,ink,mono,'middle',650)
        put('</g>')
    line(start,482,start+798,482,muted,1,.39)
    txt(start,507,'ALL FOUR MATCH THE XOR OF THE FIRST TWO ROWS',14,muted,mono,spacing=1.2)
    txt(start,803,('Y = IR and JY = JIR both square to 1.','All four matching gates square to J.')[idx],22,col,sans,bold=600)
line(60,841,1740,841,muted,1,.37)
txt(60,885,'WHY THE CENTER DECIDES',16,'#87DBD2',mono,spacing=1.5)
txt(60,933,'R = XZ has R² = J. A gate has the same profile exactly when it is cR for some c commuting with every gate in H.',21)
txt(60,984,'(cR)² = c²J',31,mint,serif)
txt(291,983,'So a matching gate is its own inverse exactly when c² = J.',23)
line(60,1016,1740,1016,muted,1,.22)
txt(60,1061,'Read products from right to left. In k1xy, X flips x. Z flips k when x is 1. J always flips k. U flips y. I advances y + 2k by one modulo four.',19,muted)
put('</svg>')
Path(__file__).with_name('profile-plate.svg').write_text('\n'.join(out),encoding='utf-8')
