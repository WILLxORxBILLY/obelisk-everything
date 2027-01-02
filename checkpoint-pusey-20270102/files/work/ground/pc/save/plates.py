"""Three plates, from the same tables as battery.py. python3 -I plates.py"""
from pathlib import Path
from math import sin,cos,pi
H=Path(__file__).parent; J=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1
def B(x,y):
    a=0
    for i in range(8): a^=J[i] if x>>i&1 else 0
    return par(a&y)
E=[1<<i for i in range(8)]; U=[14,13,11,7,16,32,64,128]; A,O,K,G,L='#257de0','#f47230','#191919','#666666','#e1e1e1'
def page(w,h,t,body): return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" role="img" aria-label="{t}"><rect width="{w}" height="{h}" fill="#ffffff"/><g font-family="system-ui,sans-serif" font-size="14" fill="{K}">'+''.join(body)+'</g></svg>\n'
T=lambda x,y,s,a='start',sz=14,c=K,w=400: f'<text x="{x}" y="{y}" text-anchor="{a}" font-size="{sz}" fill="{c}" font-weight="{w}">{s}</text>'
def net(F,pos,fill,hot,ox):
    o=[]
    for i,a in enumerate(F):
        for j in range(i):
            if B(a,F[j]): h=a in hot and F[j] in hot; o.append(f'<line x1="{ox+pos[i][0]}" y1="{pos[i][1]}" x2="{ox+pos[j][0]}" y2="{pos[j][1]}" stroke="{O if h else G}" stroke-width="{4 if h else 1.5}"/>')
    for i,a in enumerate(F): c=fill(a); o.append(f'<circle cx="{ox+pos[i][0]}" cy="{pos[i][1]}" r="20" fill="{c}" stroke="{G if c=="#ffffff" else "#ffffff"}" stroke-width="2"/>'+T(ox+pos[i][0],pos[i][1]+5,a,'middle',14,K,600))
    return o
cube=[(50+(i&1)*165+(i>>2&1)*75,120+(i>>1&1)*165+(i>>2&1)*60) for i in range(8)]; ring=[(190+125*sin(2*pi*i/8),220-125*cos(2*pi*i/8)) for i in range(8)]
b=[T(20,32,'Roster E can never leave a sign. Roster U can.',sz=20,w=600),T(20,56,'Rank eight. A line joins two residents that are other to each other.',c=G)]
b+=net(E,cube,lambda a:A if par(E.index(a)) else O,(),10)+net(U,ring,lambda a:O if a in (14,11,32) else '#ffffff',(14,11,32),440)
b+=[T(20,402,'E: two colours are enough. No order of hits leaves a sign.'),T(470,402,'U: 14, 11 and 32 are all joined. Six hits can leave one.')]
(H/'PLATE-1-rosters.svg').write_text(page(860,424,'Roster E is two-coloured, roster U has a triangle',b))
b=[T(20,32,'Every reading comes back. The sign does not.',sz=20,w=600),T(20,56,'Roster U, target 39. Each column is the target after one more hit; the squares are what the eight residents read.',c=G)]
for k,(nm,acts) in enumerate((('14, 11, 32, twice',(14,11,32,14,11,32)),('each undone at once',(14,11,11,14,32,32)))):
    y0=100+k*250; v=39; seen=[(None,39)]
    for a in acts: assert B(a,v); v^=a; seen.append((a,v))
    b.append(T(20,y0,nm,w=600))
    for i,u in enumerate(U): b.append(T(70,y0+48+i*20,u,'end',13,G))
    for c,(a,v) in enumerate(seen):
        x=90+c*80; b.append(T(x+14,y0+24,'start' if a is None else f'{a} hits','middle',13)); 
        for i,u in enumerate(U): r=B(u,v); b.append(f'<rect x="{x}" y="{y0+35+i*20}" width="28" height="16" rx="3" fill="{A if r else "#ffffff"}" stroke="{A if r else L}"/>')
        b.append(T(x+14,y0+212,v,'middle',13,K,600))
    b.append(T(665,y0+90,'sign: opposite' if k==0 else 'sign: as before','start',16,K,600)); b.append(f'<circle cx="650" cy="{y0+85}" r="7" fill="{O if k==0 else A}"/>'); b.append(T(643,y0+114,'readings: all back','start',14,G))
b.append(T(20,606,'Filled: the resident is other to the target. The number below each column is the target.',c=G))
(H/'PLATE-2-loop.svg').write_text(page(820,624,'Six hits bring all readings back with the opposite sign',b))
rows=[('u and v are other','Lean: if they are silent, both orders make the same','derived by comparing'),('one more act is done','Lean: an ended experiment never shows that more comes','supplied'),('the thing keeps the order of its makers','Lean: one form for both orders hides it','hypothesis (chain step 96)'),('"same or opposite" is read','Lean: comparisons never tell a sign','supplied: one bit')]
b=[T(20,32,'Four things are needed to tell which maker was first, and they are enough',sz=20,w=600),T(20,56,'The reference is made from the same two makers. Take away any one and no program can tell.',c=G),T(20,96,'Needed',c=G),T(330,96,'Without it',c=G),T(760,96,'Where it comes from',c=G)]
for i,(p,q,r) in enumerate(rows): y=130+i*44; b+=[f'<line x1="20" x2="980" y1="{y-26}" y2="{y-26}" stroke="{L}"/>',T(20,y,p,w=600),T(330,y,q),T(760,y,r)]
(H/'PLATE-3-four.svg').write_text(page(1000,300,'The four conditions of the closure theorem',b))
