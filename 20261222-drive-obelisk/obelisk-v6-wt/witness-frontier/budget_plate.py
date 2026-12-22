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
R=tuple(r^(2*(r&1)) for r in S)
W=group(X,Z,U,R)
assert len(W)==32 and mul(I,I)==J and mul(U,V)==mul(V,U)==J
assert all(mul(g,g)==S for g in group(U,V))

# Enumerate all subgroups above J. For transitive G, a commuting permutation
# is determined by its value at 0. Test all eight choices against the action.
def centralizer(G):
    answers=set()
    for value in S:
        graph={(g[0],g[value]) for g in G}
        if len(graph)!=8: continue
        f=tuple(v for k,v in sorted(graph))
        assert set(f)==set(S) and all(mul(f,g)==mul(g,f) for g in G)
        answers.add(f)
    return frozenset(answers)
sub=[group(J)]
seen=set(sub)
for G in sub:
    for g in W-G:
        H=group(*G,g)
        if H not in seen:
            seen.add(H)
            sub.append(H)
valid=[G for G in sub if len({g[0] for g in G})==8]
for G in valid:
    A=centralizer(G)
    assert len(G)*len(A)==64
    if len(G)>8: assert all(mul(g,h)==mul(h,g) for g in A for h in A)

examples=[(W,group(J)),(group(X,Z,I),group(I)),(group(X,Z,U),group(U,V)),(group(X,U,J),group(X,U,J))]
budgets=[]
for G,A in examples:
    assert G in valid and centralizer(G)==A
    assert all(mul(g,h)==mul(h,g) for g in A for h in A)
    # Every transfer acts freely. The two independent transfers on a triple
    # leave the last value forced by the product-one condition.
    assert all(len({g[t] for g in A})==len(A) for t in S)
    # Count the actual pair and triple orbits too, using a canonical minimum.
    inv={a:next(b for b in A if mul(a,b)==S) for a in A}
    pairs={min((a[x],inv[a][y]) for a in A) for x in S for y in S}
    triples={min((a[x],b[y],inv[mul(a,b)][z]) for a in A for b in A) for x in S for y in S for z in S}
    row=(len(G),len(A),len(pairs),len(triples))
    assert row[2:]==(64//len(A),512//len(A)**2)
    if row not in budgets: budgets.append(row)
assert budgets==[(32,2,32,128),(16,4,16,32),(8,8,8,8)]
assert {len(G) for G in valid}=={8,16,32}
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Gate Budget Theorem</title>
<desc id="desc">Eight witnesses give sixty-four pairs. Among transitive signed Weyl subgroups containing the sign swap J, the least number of distinguishable pair records is the number of gates. At sixteen gates, cyclic and Klein transfers of order four have the same cost. Only the cyclic example has a square root of J.</desc>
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
txt(58,120,'The Gate Budget Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'Eight witnesses give 64 ordered pairs. At least as many pair records as gates must survive.',22)
txt(1120,49,'TRANSITIVE SIGNED WEYL GROUPS G',16,muted,mono,spacing=1.55)
txt(1120,102,'Pair records ≥ |G|',36,mint,serif)
txt(1120,151,'Count every element of G, including the sign swap J.',20)
line(60,192,1740,192,muted,1,.37)
line(638,222,638,860,muted,1,.27)
txt(60,240,'ATTAINABLE MINIMA BY GROUP SIZE',17,'#A8E0E1',mono,spacing=1.25,bold=600)
txt(60,281,'A is the group of operations transferable between slots.',19)
columns=(111,240,383,538)
for j,(label,sub) in enumerate(zip(('GATES','|A|','PAIRS','TRIPLES'),('kept','largest','least','least'))):
    txt(columns[j],341,label,16,muted,mono,'middle',600,1.15)
    txt(columns[j],369,sub,17,muted,sans,'middle')
for n,row in enumerate(budgets):
    y=429+86*n
    if n==1: rect(58,y-49,541,75,'url(#primary)',mint,1.2,8,.64)
    for j,num in enumerate(row):
        txt(columns[j],y+2,num,39,mint if n==1 else paper,mono,'middle',600 if n==1 else 400)
line(60,658,599,658,muted,1,.35)
txt(60,705,'WHY THE LOWER BOUND HOLDS',16,mint,mono,spacing=1.55)
txt(60,751,'|G| · |A| ≤ 64',31,paper,serif)
txt(60,796,'Each pair class has |A| members. Each triple class',20)
txt(60,828,'has |A|². Divide 64 and 512 by those sizes.',20)
txt(1196,240,'16 GATES    /    16 PAIR RECORDS    /    32 TRIPLE RECORDS',17,mint,mono,'middle',600,1)
line(1197,276,1197,857,muted,1,.24)

def pos(cx,t):
    # The same parallel projection of both four-point layers in both panels.
    # Around each layer p=2k+y runs from 0 to 3. U toggles y, V toggles y and k.
    r=t%4
    x=t>>2
    i,j=((0,0),(1,0),(1,1),(0,1))[r]
    return (cx+141*(i-.5)+151*(j-.5)+48*(x-.5),
            523-66*(i-.5)+71*(j-.5)+194*(x-.5))

def arrow(x,y,u,v,c,two):
    dx,dy=u-x,v-y
    D=hypot(dx,dy)
    for sw,ink,op in [(12,'#071222',.98),(8,c,.15),(4,c,.96),(1,paper,.55)]:
        line(x,y,u,v,ink,sw,op)
    for s in ((1,-1) if two else (1,)):
        f=.5+s*(.092 if two else .026)
        h,k=x+f*dx,y+f*dy
        angle=degrees(atan2(s*dy,s*dx))
        put(f'<path d="M-8,-7 L10,0 L-8,7 L-5,0 Z" transform="translate({h:.2f} {k:.2f}) rotate({angle:.2f})" fill="{c}" stroke="#071727" stroke-width="1"/>')

for j,(cx,title,gen) in enumerate([(919,'Cyclic transfers','G = ⟨X, Z, I⟩'),(1476,'Klein transfers','G = ⟨X, Z, U⟩')]):
    txt(cx,295,title,31,paper,serif,'middle',400)
    txt(cx,330,gen,20,muted,serif,'middle')
    for t in range(4):
        line(*pos(cx,t),*pos(cx,t+4),'#A1C6E1',1,.38,'4 5')
    for layer in (0,1):
        base=4*layer
        points=[pos(cx,base+i) for i in range(4)]
        coords=' '.join(f'{x},{y}' for x,y in points)
        put(f'<polygon points="{coords}" fill="{mint if j==0 else blue}" fill-opacity=".088"/>')
        for t in (base,base+1):
            line(*pos(cx,t),*pos(cx,J[t]),paper,1.1,.35,'3 5')
        for i,start in enumerate(points):
            s=base+i
            r=base+(i+1)%4
            if j==0:
                assert I[s]==r
                col=mint
            else:
                gen_move=U if i%2==0 else V
                assert gen_move[s]==r and gen_move[r]==s
                col=(blue,amber)[i%2]
            arrow(*start,*pos(cx,r),col,j==1)
        for i,(x,y) in enumerate(points):
            put(f'<g><title>Witness {word(base+i)}, x = {layer}, exponent {i}</title>')
            rect(x-38,y-16,76,32,'url(#panel)',mint if j==0 else blue,1.3,6,.88)
            txt(x,y+7,word(base+i),20,paper,mono,'middle',600,1.1)
            put('</g>')
        txt(cx-215,points[0][1]-39,'x = '+str(layer),15,muted,mono)
    if j==0:
        txt(cx,771,'I² = J',31,mint,serif,'middle',600)
        txt(cx,815,'Repeated turns visit all four points in a layer.',20,paper,sans,'middle')
        txt(cx,846,'Two turns reach the opposite corner.',19,muted,sans,'middle')
    else:
        txt(cx,771,'U² = V² = 1      UV = J',28,paper,serif,'middle',500)
        for dx,c,s in [(-114,blue,'U flips y'),(76,amber,'V flips y and k')]:
            txt(cx+dx,815,s,20,c,sans,'middle',600)
        txt(cx,846,'Every transfer squares to the identity.',19,muted,sans,'middle')
line(60,891,1740,891,muted,1,.37)
txt(60,937,'READ THE TWO LAYERS',16,'#87DBD2',mono,spacing=1.55)
txt(60,985,'In k1xy, X flips x. Z flips k when x is 1. J always flips k.',21)
txt(60,1023,'I adds one to y + 2k modulo four. Dotted lines guide the eye.',20,muted)
line(843,920,843,1040,muted,1,.3)
txt(887,937,'WHAT THE COUNT LEAVES OPEN',16,'#87DBD2',mono,spacing=1.55)
txt(887,985,'Both choices attain the same minimum. Only the cyclic choice',21)
txt(887,1023,'has a transfer whose square is the sign swap J.',21)
txt(60,1080,'The bounds assume faithful one-slot records, compatible local gates and the ability to insert or cancel identical entries at matching positions.',18,muted)
put('</svg>')
Path(__file__).with_name('budget-plate.svg').write_text('\n'.join(out),encoding='utf-8')
