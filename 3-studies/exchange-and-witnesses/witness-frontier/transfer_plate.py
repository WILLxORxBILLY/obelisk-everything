#!/usr/bin/env python3
"""The Two-Slot Theorem. Standalone Python 3 vector rendering.
The worked example compares equal-length lists by their ordinary sum.
The insertion and cancellation argument itself uses no arithmetic.
"""
from html import escape
from pathlib import Path
from random import Random

def insert(row,j,value):
    return row[:j]+(value,)+row[j:]

def equivalent(left,right):
    return (len(left),sum(left))==(len(right),sum(right))

def derive(left,right,j):
    x,y=left[j],right[j]
    assert x!=y and equivalent(left,right)
    before=tuple(insert(row,j,y) for row in (left,right))
    after=tuple(insert(row,j+1,y) for row in (left,right))
    assert equivalent(*before) and equivalent(*after)
    assert before[1]==after[1]
    link=(before[0],after[0])
    assert equivalent(*link)
    assert all(row[:j]==left[:j] and row[j+2:]==left[j+1:] for row in link)
    result=tuple(row[j:j+2] for row in link)
    assert result==((y,x),(x,y)) and equivalent(*result)
    return (left,right),before,after,link,result

rows=derive((3,1,4),(0,2,6),1)
assert tuple(sum(L) for L,R in rows)==(8,10,10,10,3)
assert rows[1][1]==rows[2][1]==(0,2,2,6)
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Two-Slot Theorem</title>
<desc id="desc">Compare lists of the same length by their sums. Both 3 1 4 and 0 2 6 give eight. Insert 2 before the middle slot in each, then start again and insert 2 after it. The right lists are identical, 0 2 2 6, so 3 2 1 4 and 3 1 2 4 are equivalent. Cancel their common 3 and 4 to obtain 2 1 equivalent to 1 2. The general argument needs just equivalence and stability under insertion and cancellation.</desc>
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
put('''<defs>
 <linearGradient id="teal" x2=".3" y2="1"><stop stop-color="#1A544F"/><stop offset="1" stop-color="#0E292E"/></linearGradient>
 <linearGradient id="warm" x2=".5" y2="1"><stop stop-color="#624324"/><stop offset="1" stop-color="#352726"/></linearGradient>
 <linearGradient id="steel" x2=".7" y2="1"><stop stop-color="#213A51"/><stop offset="1" stop-color="#112139"/></linearGradient>
</defs>''')
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Two-Slot Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'If a record misses a difference at one position, it also misses the exchange of those two entries.',22)
txt(1134,49,'WORKED EXAMPLE    /    EQUAL SUMS',16,muted,mono,spacing=1.65)
txt(1134,96,'Compare equal-length lists by their sums.',22)
txt(1134,132,'3 + 1 + 4  =  0 + 2 + 6  =  8',24,paper,mono)
txt(1134,166,'The gold outline marks the copy inserted in each list.',18,amber)
line(60,192,1740,192,muted,1,.37)
line(537,218,537,867,muted,1,.25)
xpair=(824,1440)
heights=(274,428,582,778,995)
step=123

for y in (351,673,889):
    line(60,y,1740,y,muted,1,.29)
line(60,505,510,505,muted,1,.2)
rect(1182,370,526,272,'#0E1D31','#85BDDD',1.2,18,.48)
for x in (1255,1378,1501,1624):
    line(x,467,x,541,blue,1.2,.38,'4 4')
txt(1440,517,'=',34,blue,mono,'middle',600)
txt(1440,665,'IDENTICAL RIGHT LISTS',14,blue,mono,'middle',600,1.75)

def tile(center,y,value,inserted=False,cancel=False,final=False):
    u,v=center-5,y+4
    ink,grad={1:(mint,'teal'),2:(amber,'warm')}.get(value,(paper,'steel'))
    if cancel: ink=muted
    if final: grad='teal' if value==1 else 'warm'
    side=12
    w,h=(50,39) if final else (45,34)
    title=f'Entry {value}'+(' inserted' if inserted else ' shared context' if cancel else '')
    put(f'<g transform="translate({u} {v})"><title>{title}</title>')
    put(f'<path d="M{-w},{-h} l{side},-9 h{2*w} l{-side},9 Z" fill="{ink}" fill-opacity="{.50 if not cancel else .16}" stroke="{ink}" stroke-width="1" stroke-opacity=".75"/>')
    put(f'<path d="M{w},{-h} l{side},-9 v{2*h} l{-side},9 Z" fill="{ink}" fill-opacity=".19" stroke="{ink}" stroke-width=".9" stroke-opacity=".66"/>')
    rect(-w,-h,2*w,2*h,'url(#'+grad+')',ink,1.6 if value in (1,2) else 1,3,.8 if not cancel else .3)
    if inserted:
        rect(-w-6,-h-15,2*w+side+12,2*h+21,'none',amber,2,7,.97)
        put(f'<path d="M0,{-h-18} l-7,-8 h14 Z" fill="{amber}"/>')
    txt(0,14,value,44 if final else 39,ink,mono,'middle',600)
    if cancel:
        put('<path d="M-38,27 L39,-27" stroke="#081526" stroke-width="8"/><path d="M-38,27 L39,-27" stroke="#D8E8F7" stroke-width="2.25"/>')
    put('</g>')

for n,((left,right),y) in enumerate(zip(rows,heights)):
    for cx,values in zip(xpair,(left,right)):
        for j,value in enumerate(values):
            cxj=cx+(j-(len(values)-1)/2)*step
            tile(cxj,y,value,inserted=n in (1,2) and j==n,cancel=n==3 and j in (0,3),final=n==4)
    txt(1132,y+15,'∼',50,mint if n==4 else paper,serif,'middle',500)

captions=(
 ('01   /   CHOOSE A DIFFERING SLOT','L x R  ∼  M y N','Here x = 1, y = 2, |L| = |M| and |R| = |N|.'),
 ('02   /   INSERT y BEFORE','L y x R  ∼  M y y N','Insert one copy in each original list.'),
 ('03   /   INSERT y AFTER','L x y R  ∼  M y y N','Start again from the original lists.'),
 ('04   /   USE THE COMMON RESULT','L y x R  ∼  L x y R','Both left lists match the same right list.'),
 ('05   /   CANCEL MATCHING ENDS','[y, x]  ∼  [x, y]','Remove the same L and R on both sides.'))
for n,((tag,formula,note),y) in enumerate(zip(captions,heights)):
    if n==3: y-=13
    if n==4: y-=13
    txt(60,y-39,tag,16,mint if n==4 else '#A8E0E1',mono,spacing=1.1,bold=600)
    txt(60,y+8,formula,33 if n!=4 else 36,mint if n==4 else paper,serif,ital=True)
    txt(60,y+48,note,19,paper)
txt(60,845,'Cancel the matching entries 3 and 4.',18,muted)
txt(60,1090,'The proof needs only an equivalence ∼ that survives inserting or deleting identical entries at matching positions. It assumes no reordering rule.',19,muted)
put('</svg>')
Path(__file__).with_name('transfer-plate.svg').write_text('\n'.join(out),encoding='utf-8')
