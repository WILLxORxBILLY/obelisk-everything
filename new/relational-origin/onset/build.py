"""Offline atlas and two self-contained vector proof plates."""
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
    return box(0,0,1360,868,paper)+text(46,44,'OBELISK    /    RELATIONAL ORIGIN    +    '+n,16,sea,700)+text(1314,44,'COMPARISON DYNAMICS',15,mut,700,'end')+line(46,64,1314,64,ink,1)+text(46,116,title,36,ink,700)+text(46,154,sub,19,mut)
def plate(file,title,body):
    s='<svg xmlns="http://www.w3.org/2000/svg" width="1360" height="868" viewBox="0 0 1360 868" role="img" font-family="DejaVu Sans, sans-serif"><title>'+title+'</title>'+body+'</svg>\n'
    ET.fromstring(s)
    save('../evidence/on-'+file+'.svg',s)
raw=Path('traces.json').read_text()
data=json.loads(raw)
save('../onset.html',Path('lab.in').read_text().replace('__TRACES__',raw))
h=start('85','A single newborn pair can carry a reply around a ring','Each hit changes only x. The previous actor goes cold and the next one becomes hot. The gray polygon stays fixed.')
for n in range(3):
    x=242+438*n;y=385
    h+=box(x-196,188,392,397)+text(x-172,224,'CUT 0'+str(n),16,mut,700)
    p=[(x+round(126*math.sin(2*math.pi*i/7)),y-round(126*math.cos(2*math.pi*i/7)))for i in range(7)]
    for a,b in zip(p,p[1:]+p[:1]):h+=line(*a,*b,mut,3)
    h+=line(*p[n-2],x,y,rust,3,'6 7')+line(*p[n-1],x,y,plum,4)+line(*p[n],x,y,sea,6)
    for i,(u,v) in enumerate(p):
        k=sea if i==n else plum if i==(n-1)%7 else 'white'
        h+=dot(u,v,20,k,mut if k=='white'else k)+mid(u,v+6,i+1,17,ink if k=='white'else 'white')
    h+=dot(x,y,22,ink)+mid(x,y+6,'x',19,'white')+mid(x,559,f'{(n-1)%7+1} just acted    /    {n+1} is next',17)
h+=box(46,605,1268,175)+text(73,647,'The first lap decides.',24,ink,700)
h+=text(73,688,'m − 1 hits     Both choices survive.',18)+text(73,726,'m hits            Reversal multiplies the product by (−1)ᵐ.',18)
h+=line(668,627,668,757)+text(702,647,'Admissible orientations',21,ink,700)
for i,(t,k,c)in enumerate([('Odd cycle','1',sea),('Even cycle','0 or 2',plum),('Two states per table','2',rust)]):
    x=[765,949,1180][i];h+=mid(x,700,k,30,c,700)+mid(x,737,t,16,mut)
h+=text(46,826,'Lap test assumes one actor dependency, negative squares, a fixed outsider and one signed state per table unless varied.',17,mut)
plate('ring','Seven actors and one outsider',h)
h=start('86','The product can select its own first contact','Bank E     /     C = AB is occupied. Every step preserves a three-term dependence. Only one orientation returns exactly.')
case=next(w for w in data['E']['cycles'] if w['kind']=='signed')
for k,f in enumerate(case['frames']):
    x=196+k*322;y=344
    h+=box(x-150,184,300,348)+text(x-131,220,['Opening','C → T','B → T','A → T'][k],19,ink,700)
    pts=[(x,y-72),(x-100,y+78),(x+100,y+78),(x,y+24)]
    for i,(a,b)in enumerate([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]):
        on=f['g']>>i&1;old=case['frames'][max(0,k-1)]['g']>>i&1
        if on or old:h+=line(*pts[a],*pts[b],sea if not old else rust if not on else '#85979b',5 if on!=old else 2.5,'6 6'if not on else 'none')
    for l,((u,v),val) in enumerate(zip(pts,f['z'])):
        h+=dot(u,v,25,ink if l==3 else 'white')+mid(u,v+5,'ABCT'[l]+f'{val:+d}',14,'white'if l==3 else ink)
    h+=mid(x,499,['T misses B','T now meets B','T now meets A','Opening restored'][k],17,sea)
h+=box(46,555,636,226)+text(70,599,'Simple root returns',22,ink,700)
for i,(s,v,col)in enumerate([('Tables',104,mut),('Plane colors',8,plum),('Full grades',6,rust),('Signed',1,sea)]):
    x=123+i*148
    h+=mid(x,665,v,36,col,700)+mid(x,705,s,16,mut)
h+=text(70,752,'All 104 circuits explored on both original banks.',16,mut)
h+=box(702,555,610,226)+text(727,599,'A single bit breaks the selection',22,ink,700)
h+=text(727,646,'Permit two signed states above a table.',18)+text(727,680,'Any productive opening repeated four times',18)+text(727,714,'now returns exactly. Two openings also keep',18)+text(727,748,'the three-term relation at every hit.',18)
h+=text(46,827,'Green marks the new contact. Dashed orange marks a loss. A viable next hit can still be left unexecuted.',17,mut)
plate('choice','Four signed cuts on bank E',h)
