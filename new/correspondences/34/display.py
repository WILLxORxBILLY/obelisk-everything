"""Vector plates and self-contained instrument. No network assets."""
from pathlib import Path
import runpy,json
b=runpy.run_path('bank.py')
frames=[b['model'](i)for i in range(28)]
ink='#112e44';gray='#506679';teal='#007766';red='#b24228';paper='#f5f4ed'
def begin(n,title,desc):
    global v
    v=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 620" role="img" aria-label="{title}"><title>{title}</title><desc>{desc}</desc><rect width="1080" height="620" fill="{paper}"/>']
    label(44,42,'OBELISK     /     CORRESPONDENCES  34',15,teal,'start',700)
    label(1036,42,'FIG.  '+n,15,teal,'end',700)
    label(44,98,title,39,ink,'start',700)
    label(44,135,desc,19,gray,'start')
def label(x,y,t,size=18,c=ink,anchor='middle',weight=400):
    v.append(f'<text x="{x}" y="{y}" fill="{c}" text-anchor="{anchor}" font-family="DejaVu Sans, sans-serif" font-size="{size}" font-weight="{weight}">{t}</text>')
def rect(x,y,w,h,c):
    v.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="5" fill="{c}"/>')
def save(name):
    s=''.join(v)+'</svg>\n'
    Path(name+'.svg').write_text(s)
    return s
begin('01','The same endpoint can hide a return','One hot actor in the eight-axis bank. A complete packet includes four marker turns before the source.')
F,q,A=frames[0]
p=F[0]
for i,t in enumerate(['Observed quantity','One packet','Three packets','Five packets','Raw bypass']):
    label([44,365,543,721,899][i],198,t,18,ink,'start' if not i else 'middle',700)
for i,t in enumerate(['Source turns','Marker prefixes','Projected grade','Marker bit','Full grade']):
    y=224+53*i
    rect(42,y,997,48,'#e5eae8' if i%2==0 else '#ffffff')
    label(57,y+31,t,19,ink,'start')
for j,(a,t) in enumerate([(1,1),(3,3),(5,5),(3,1)]):
    x=365+j*178
    z=b['apply']((A+[p])*t+[p]*(a-t),q)
    flag=b['B'](255,z)
    for i,value in enumerate([a,t,z^(151*flag),flag,z]):
        label(x,256+53*i,value,22,teal if i>=3 and flag else ink,'middle',700)
    c=[ink,teal,red,red][j]
    label(x,520,['REFERENCE','DETECTED','WRAPS','BYPASSES'][j],15,c,'middle',700)
label(44,580,'q = 102    ·    p = 39    ·    D = 151    ·    R = 255    /    Raw bypass triples only the last source turn.',18,gray,'start')
p1=save('Plate')
begin('02','Where a detector must forget','Two shortest paths lead from s to t. Each listed direction is required to update memory reversibly.')
for i,(title,steps,result) in enumerate([('Climb only',[(0,1),(0,2),(1,3),(2,3)],'2 states'),('Return only',[(1,0),(2,0),(3,1),(3,2)],'4 states'),('One round trip',[(0,1),(1,0)],'No finite size')]):
    x=202+i*338
    rect(x-155,169,310,333,'#ffffff')
    label(x,208,title,21,ink,'middle',700)
    coords=[(x-115,337),(x,255),(x,419),(x+115,337)]
    for j,k in [(0,1),(0,2),(1,3),(2,3)]:
        a,h=coords[j];c,d=coords[k]
        v.append(f'<path d="M{a} {h}L{c} {d}" stroke="#ced8db" stroke-width="3"/>')
    for j,k in steps:
        a,h=coords[j];c,d=coords[k]
        u,w=(c-a)/141,(d-h)/141
        color=teal if k>j else red
        off=7 if i==2 else 0
        def at(f,g=0):return f'{a+f*u-(g+off)*w:.1f} {h+f*w+(g+off)*u:.1f}'
        v.append(f'<path d="M{at(22)}L{at(105)}" stroke="{color}" stroke-width="4"/><path d="M{at(118)}L{at(99,8)}L{at(99,-8)}Z" fill="{color}"/>')
    for j,(a,h) in enumerate(coords):
        v.append(f'<circle cx="{a}" cy="{h}" r="20" fill="{ink}"/>')
        label(a,h+6,'sabt'[j],18,'white')
    label(x,481,result,20,teal if i<2 else red,'middle',700)
label(45,551,'Minimum states  =  2 + maximum number of descending steps on a required walk.',21,ink,'start',700)
label(45,588,'Every required cycle descends at least once. Grey edges remain usable in both directions.',18,gray,'start')
p2=save('Loss')
Path('Atlas.html').write_text(Path('atlas.in').read_text().replace('@FRAMES@',json.dumps(frames)).replace('@ONE@',p1).replace('@TWO@',p2))
