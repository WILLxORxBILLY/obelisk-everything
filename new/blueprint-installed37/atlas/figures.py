"""Generate the print plates from the verified tables."""
from pathlib import Path
import json,collections,math,sys
from html import escape
root=Path(__file__).resolve().parent
read=lambda f:json.loads((root.parent/'generated'/f).read_text())
data=read('install.json');P=read('partitions.json');G=read('grid.json')
ink='#102f41';teal='#006b5a';rust='#ac431a';grey='#445e69';pale='#e0eee9';warm='#fbe0cd';white='#ffffff';cream='#f9f8f1'
def rect(x,y,w,h,c,r=0):
    s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
def txt(x,y,t,n=22,c=ink,b=450,align='start',fam='DejaVu Sans'):
    s.append(f'<text x="{x}" y="{y}" fill="{c}" font-family="{fam}" font-size="{n}" font-weight="{b}" text-anchor="{align}">{escape(str(t))}</text>')
def line(x,y,u,v,c=grey,w=2):
    s.append(f'<line x1="{x}" y1="{y}" x2="{u}" y2="{v}" stroke="{c}" stroke-width="{w}"/>')
def head(i,title,sub):
    s.clear()
    s.append(f'<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900" role="img"><title>{title}</title>')
    rect(0,0,1240,900,cream);txt(48,49,'OBELISK     /     BLUEPRINT 37      +      '+i,17,teal,700)
    line(48,69,1192,69,teal)
    txt(48,127,title,40,ink,450,'start','DejaVu Serif')
    txt(48,170,sub,21)
def finish(name,caption):
    line(48,820,1192,820);txt(48,862,caption,18,grey)
    blob='\n'.join(s+['</svg>'])+'\n';f=root/(name+'.svg')
    if '--write' in sys.argv:f.write_text(blob)
    assert blob==f.read_text()
s=[]
head('01     /     THE LOCAL LAW','The same turn can record a first visit','Two held profiles d and v and the incoming grade z are the only local inputs.')
for i,(u,v) in enumerate([('1    Transform','w = v + Tᵈ(z)'),('2    Produce','h = [z,w]'),('3    Form the actor','u = d + h'),('4    Apply the turn','out = Tᵘ(z)')]):
    x=48+291*i;rect(x,208,271,117,ink if i==3 else pale,8)
    txt(x+17,244,u,18,white if i==3 else teal,700);txt(x+17,292,v,23,white if i==3 else ink)
    if i:txt(x-10,275,'›',26,teal,700,'middle')
for x,t in zip([60,340,490,675,795,970],['Old grade','p, q','Actor','Hit','B(d,u)','Receipt']):txt(x,382,t,20,grey,700)
for i,row in enumerate([['Launch x','1, 1','d',1,0,'First visit'],['Prior tag','0, 1','d + v',1,1,'Continues'],['This tag','1, 0','v',0,1,'Silent'],['Another tag','0, 0','d',0,0,'Silent']]):
    rect(48,402+61*i,1144,58,[warm,pale,white,white][i],4)
    for x,t in zip([60,340,490,675,795,970],row):txt(x,440+61*i,t,22,[rust,teal,ink,ink][i],600 if i<2 else 450)
txt(48,704,'Count first visits  =  number of distinct residents reached',30,ink,650)
txt(48,751,'The fresh flag is hit × (1 + B(d,u)) in binary arithmetic. Sum the flags as ordinary integers.',21)
txt(48,788,'The same local comparison recovers the actor needed for undo on a known hit.',21)
finish('gate','p = B(d,z) and q = B(v,z). A productive contact is a conditional event. The expression cannot issue itself.')
head('02     /     EXPOSURE','Where the seventh contact is necessary','Six station names share a resident. Station 7 sees a private copy. All start at grade 1 in E.')
K=data['E']['clique']
def timeline(split):
    a=[0,0];t=[]
    for i in range(7):
        b=int(split and i==6);z=a[b];h=data['E']['station'];a[b]=h['action'][i][z]
        t.append((K[z],K[a[b]],h['hot'][i][z],h['fresh'][i][z]))
    return t
A,B=timeline(0),timeline(1)
for k,tag in enumerate(['Offer','Common old','Split old','Hit in both','Fresh in split']):
    y=212+52*k;txt(52,y+31,tag,20,grey,650)
    for i in range(7):
        x=300+i*126
        v=[i+1,A[i][0],B[i][0],A[i][2],B[i][3]][k]
        assert A[i][2]==B[i][2]==1
        rect(x,y,112,45,warm if i==6 and k in (2,4) else pale if k else ink,4)
        txt(x+56,y+30,v,22,white if not k else ink,600,'middle')
D=collections.Counter(max(d) for p,d in P);txt(48,529,'Worst delay among the 876 proper partitions',26,ink,650)
for j,d in enumerate(range(2,8)):
    y=551+42*j;txt(55,y+22,str(d)+' calls',19)
    length=850*D[d]/max(D.values())
    rect(180,y,900,27,'#e7ece9',3);rect(180,y,length,27,teal if j<5 else rust,3);txt(1155,y+22,D[d],19,ink,650,'end')
finish('deadline','Delay counts effective calls. Repeating the first offer makes silent attempts indefinitely without visiting the copy.')
head('03     /     LOCALITY','A third reference changes what can be read','Twelve stations on a 4 × 3 grid in the same rank-eight space. The numbers give actual E tags.')
path=G['E']['path']
txt(54,240,'One-coordinate steps',24,teal,650)
for i,(r,c) in enumerate(path):
    x=115+128*c;y=321+134*r
    rect(x-54,y-54,108,108,pale if i not in (0,11) else warm,8)
    txt(x,y-14,'site '+str(i+1),17,grey,550,'middle');txt(x,y+26,G['E']['grades'][i],29,ink,650,'middle')
txt(54,711,'A move to the next number changes just',21)
txt(54,744,'one coordinate, including the closing step.',21)
line(605,211,605,776,'#a3bfb8')
txt(648,240,'Installed references',24,teal,650)
for i,(big,desc,desc2) in enumerate([('7 stations','Two heads give progress and','also identify a fresh hit locally.'),('12 stations','Two heads give progress. Both','enabled inputs have signature 11.'),('+1 probe','A held launch comparison resolves','that collision on the grid.')]):
    y=303+165*i;txt(648,y,big,32,ink,650);txt(648,y+41,desc,22);txt(648,y+74,desc2,22)
finish('grid','Seven is sharp at minimum time and state count with two local references and recognition. Twelve is an attained size.')
print('Three exact print plates matched')

