"""Offline atlas and two comparison vector proof plates."""
from pathlib import Path
import math,sys,html,json,xml.etree.ElementTree as ET
ink='#142f3a';mut='#526772';sea='#006e67';rust='#ad491a';plum='#56429a';paper='#f6f5f0';fog='#d6dedc'
def save(file,source):
    f=Path(file)
    if '--write'in sys.argv:f.write_text(source)
    assert f.read_text()==source,file
def text(x,y,s,size=18,c=ink,w=500,a='start'):
    return f'<text x="{x}" y="{y}" fill="{c}" font-size="{size}" font-weight="{w}" text-anchor="{a}">{html.escape(str(s))}</text>'
def mid(x,y,s,size=18,c=ink,w=600):return text(x,y,s,size,c,w,'middle')
def line(x,y,u,v,c=fog,w=2,d='none'):
    return f'<path d="M{x} {y}L{u} {v}" fill="none" stroke="{c}" stroke-width="{w}" stroke-linecap="round" stroke-dasharray="{d}"/>'
def dot(x,y,r,c='white',k=ink,w=2):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}" stroke="{k}" stroke-width="{w}"/>'
def box(x,y,w,h,col='white'):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="12" fill="{col}"/>'
def start(n,title,sub):
    return box(0,0,1360,868,paper)+text(46,44,'OBELISK    /    RELATIONAL ORIGIN    +    '+n,16,sea,700)+text(1314,44,'SELECTION AND REUSE',15,mut,700,'end')+line(46,64,1314,64,ink,1)+text(46,116,title,36,ink,700)+text(46,154,sub,19,mut)
def plate(file,title,body):
    s='<svg xmlns="http://www.w3.org/2000/svg" width="1360" height="868" viewBox="0 0 1360 868" role="img" font-family="DejaVu Sans, sans-serif"><title>'+title+'</title>'+body+'</svg>\n'
    ET.fromstring(s)
    save('../evidence/ov-'+file+'.svg',s)
from bank import setup,walk,literal
from rigid import path
def read(name):return json.loads(Path(name+'.json').read_text())
cases=read('banks')
for d in cases.values():
    L,T,H,h,*_=setup(d['bank'],d['idle'],d['target'],d['seq'])
    d['main']=next(a for a in d['tests']if a['good'])
    def test(w,kind,label):
        vals=walk(L,T,w)
        return dict(word=w,rows=path(H,h,w),values=list(map(literal,vals)),kind=kind,label=label)
    w=d['main']['word']
    paths=[test(w,'main','Guarded seven-actor lap')]
    if d['source']=='E6':
        for i,(p,c)in enumerate(d['certificates']):
            assert not p
            paths.append(test(c,'alt','Unguarded return '+str(i+1)))
    d['paths']=paths+[test(w[::-1],'reverse','Opposite signed order'),test([],'stop','Stop at the opening')]
data=dict(banks=cases,owner=read('owner'),types=read('guards'),reuse=read('reuse'))
save('../overlap.html',Path('atlas.in').read_text().replace('__DB__',json.dumps(data,separators=(',',':'))))
P=range(7)
def network(x,y,d,row,a):
    if d['source']=='E6':
        pts=[(90,-126),(-90,-126),(-221,0),(0,-42),(-90,124),(90,124),(221,0)]
    else:
        order=d['main']['word']
        pts=[(round(210*math.sin(2*math.pi*order.index(i)/7)),round(-129*math.cos(2*math.pi*order.index(i)/7)))for i in P]
    pts=[(x+u,y+v)for u,v in pts]
    s=''
    for i in P:
        for j in range(i):
            if d['H'][i]>>j&1:s+=line(*pts[i],*pts[j],'#849aa0',3)
    for i,(u,v) in enumerate(pts):
        k=plum if i==a else sea if row>>i&1 else 'white'
        if i==6:s+=dot(u,v,32,'white',ink,1)
        s+=dot(u,v,24,k,k if k!='white' else ink)+mid(u,v+7,i,20,'white'if k!='white'else ink)
    return s

s=start('87','A proper ring can return cleanly in both directions','The initial mobile meets actors 5 and 6 on each prepared E bank. The product is actor 6. Both panels show the fixed actors.')
for j,k in enumerate(['EA6','EE6']):
    d=cases[k];x=356+j*648
    s+=box(x-310,189,620,526)+text(x-282,234,['A6   /   One ring','E6   /   Four overlapping paths'][j],23,ink,700)
    s+=network(x,424,d,d['h'],6)
    for i,v in enumerate((['6 4 3 2 0 1 5    →    +1','5 1 0 2 3 4 6    →    −1']if j==0 else ['5 4 2 6    5 4 2 6    →    +1','6 2 4 5    6 2 4 5    →    +1'])):
        s+=mid(x,628+43*i,v,21,sea if j or i==0 else rust)
s+=text(46,762,'One full lap decides the odd ring. On E6 the exterior still records the first lap around a proper four-cycle.',21,ink,650)
s+=text(46,812,'Filled actors meet the mobile. Purple is actor 6. Signed words are read left to right. Existence of a return does not issue a hit.',17,mut)
plate('rings','Two comparison graphs on bank E',s)

s=start('88','A cheap lap can be expensive to reuse','Minimum current comparisons from the seven actors on bank E. Raw columns are paid separately. Every permitted turn matters.')
s+=box(46,188,594,540)+text(74,234,'One actuator · four hot cases',23,ink,700)
v=cases['EE6']['main']
for j in P:s+=mid(198+j*57,290,j,17,mut)
s+=text(75,290,'Row',16,mut,700)
for n,k in enumerate([4,1,2,5]):
    y=337+55*n;r=v['rows'][k]
    s+=text(77,y,r,20,sea if not n else ink,700)
    for j in P:
        s+=box(174+j*57,y-29,48,42,'#ddf4ee'if j<2 else paper)
        s+=mid(198+j*57,y,(r>>j)&1,20,sea if j<2 else ink)
s+=text(74,575,'Actor 2 must fire only at row 78.',20,ink,700)
s+=text(74,622,'Every single column matches a wrong row.',18,mut)
s+=text(74,658,'The first two columns together isolate 78.',18,mut)
s+=box(663,188,651,540)+text(691,234,'Minimum raw panel width',23,ink,700)
for n,(name,vals) in enumerate([('One controlled lap',(4,3)),('All admitted actor turns',(4,6))]):
    y=290+187*n
    s+=text(694,y,name,19,ink,700)
    for j,c in enumerate(vals):
        t=y+46+j*52;col=(plum,sea)[j]
        s+=text(695,t+5,['A6','E6'][j],18,col,700)
        for u in range(6):s+=box(757+u*78,t-19,69,33,col if u<c else paper)
        s+=mid(1255,t+5,c,21,col)
s+=text(691,675,'E6 expands from 7 to 27 reachable rows.',19,mut)
s+=text(46,774,'Rows 96 and 113 agree on panel 70. Turning by actor 0 separates them at the next cut.',22,ink,700)
s+=text(46,818,'All 63 nonzero differences occur on the E6 orbit. No five linear probes can distinguish it, even though five arbitrary bits suffice.',17,mut)
plate('price','Collision and memory reversal',s)
