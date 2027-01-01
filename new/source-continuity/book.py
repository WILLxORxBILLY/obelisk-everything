"""Generate the seven figure sheets directly from the audited tables and CAD renders."""
from pathlib import Path
from reportlab.pdfgen import canvas
from reportlab import rl_config
rl_config.useA85=0
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
from reportlab.lib.utils import simpleSplit
import json,math
def load(p):return json.loads(Path(p).read_bytes())
base='../shared-evidence/data/'
paths=load('data/paths.json')
costs=load('data/tariff.json')
census=load('data/census.json')
for t,n in zip('rbsmd',['Sans','Sans-Bold','Serif','SansMono','SansMono-Bold']):
    fm.registerFont(TTFont(t,'/usr/share/fonts/truetype/dejavu/DejaVu'+n+'.ttf'))
c=canvas.Canvas('plates/Atlas.pdf',pagesize=(1000,660),invariant=1)
c.setTitle('Obelisk  /  Which source came back?')
c.setAuthor('Obelisk · Review Codex Sessions')
ink='#112d40';sub='#4b6874';sea='#007984';rust='#bd491e';ice='#dae8e9';pale='#f5f9f9';gold='#da9e36'
pal=[sea,rust,'#6952aa','#568335','#8e7107','#b74c84','#3656a1','#785542']
def rect(x,y,w,h,color):
    c.setFillColor(HexColor(color));c.rect(x,y,w,h,fill=1,stroke=0)
def dot(x,y,r,col):
    c.setFillColor(HexColor(col));c.circle(x,y,r,stroke=0,fill=1)
def text(x,y,s,size=14,f='r',col=ink,align='l'):
    s=str(s);w=fm.stringWidth(s,f,size)
    start=x-{'l':0,'r':1,'c':.5}[align]*w
    assert start>=0 and start+w<=1000,(s,start,w)
    c.setFillColor(HexColor(col));c.setFont(f,size);c.drawString(start,y,s)
def block(x,y,w,s,size=14,col=sub):
    for line in simpleSplit(s,'r',size,w):
        text(x,y,line,size,'r',col);y-=size*1.47
    return y
def label(x,y,s,col=sea):text(x,y,s.upper(),11,'d',col)
def title(n,k,h,deck):
    rect(0,0,1000,660,pale)
    rect(0,649,1000,11,ink);rect(0,649,1000*n/7,11,sea)
    label(44,614,'O B E L I S K     /     SOURCE CONTINUITY     +     '+k,ink)
    text(956,614,'0%d    /    07'%n,12,'m',sea,'r')
    text(44,553,h,36,'s')
    text(45,519,deck,15,'r',sub)
    rect(45,496,910,1,ice)
    c.bookmarkPage(str(n));c.addOutlineEntry(h,str(n))
def end(source):
    rect(45,49,910,1,ice)
    text(45,25,source,10,'m',sub)
    text(955,25,'CF2EAC38    /    REVIEW CODEX SESSIONS',10,'m',sea,'r');c.showPage()
def path(x,y,p,spacing=29):
    for i,k in enumerate(p):
        dot(x+i*spacing,y+5,10,pal[k]);text(x+i*spacing,y+1,'ABCDEFGH'[k],11,'d','#ffffff','c')
def grid(x,y,B,s):
    for j,r in enumerate(B):
        for i in range(len(B)):
            v=r>>i&1
            rect(x+s*i,y-s*(j+1),s-1.7,s-1.7,sea if v else ice)
            if s>=20:text(x+s*(i+.5)-1,y-s*(j+.69),v,12,'m','#ffffff' if v else sub,'c')
title(1,'positive plane','Which source came back?','Two occupied roles suffice. Hold the ordered grades fixed and change how each update is carried out.')
c.drawImage('plates/return.png',29,62,338,425,mask='auto',preserveAspectRatio=True)
label(374,460,'01   /   Two ways to enact one positive update')
text(374,414,'R(a, b) = (a ⊕ b, a)',26,'m')
block(375,385,549,'A hit gives c = a ⊕ b. Turn b into c and exchange the carriers. Or keep both carriers fixed, write c on the left, then write c ⊕ b on the right.')
for x,t in zip([375,459,624,787],['Cut','Grades','Routed','Fixed']): label(x,296,t)
for i,(a,b) in enumerate([(1,2),(3,1),(2,3),(1,2)]):
    y=258-i*38
    if i==3:rect(365,y-12,572,36,ice)
    text(377,y,i,15,'m');text(459,y,f'{a}    {b}',15,'m')
    path(635,y,[i%2,1-i%2]);path(796,y,[0,1])
block(375,105,562,'Read the routed assembly upward. Colors label the two incoming carriers in a chosen implementation. Only grades enter the pair rule.',13)
end('PLANE.OBL    /    RETURN.STEP    /    HEIGHT ENCODES OPERATION ORDER')
title(2,'equal work','Even the total work can agree','The same requested pairs and the same intermediate grades admit three answers at seven writes and five swaps.')
label(45,460,'01   /   Six requested updates in order')
label(615,460,'02   /   All 64 short programs')
for x,t in zip([45,110,201,342,454],['Cut','Pair','Grades','WRRRRR','RWRRRR']):label(x,413,t,sub)
for j,z in enumerate(costs[1][0]['trace']):
    y=373-j*39
    if j%2==0:rect(40,y-12,522,35,ice)
    text(47,y,j,14,'m');text(111,y,['–','01','12','12','12','01','01'][j],14,'m')
    text(202,y,'  '.join(map(str,z['g'])),14,'d')
    for k in range(2):path(354+112*k,y,costs[1][k]['trace'][j]['p'])
label(615,414,'Distinct routings by write count',sub)
for j,prog in enumerate(costs):
    n=len({tuple(p['trace'][-1]['p']) for p in prog})
    x=618+j*47
    rect(x,252,32,43*n,rust if j==1 else sea)
    text(x+16,261+43*n,n,13,'d',ink,'c');text(x+16,229,j+6,13,'m',ink,'c')
block(615,191,334,'R uses one write and a swap. W uses two fixed writes. Local write parity identifies the routing under the closed pair rule. Total parity only identifies its sign.',13)
text(45,77,'The third exit is C B A. Two extra bits distinguish all three exits.',14,'b',sea)
end('TARIFF.OBL    /    DATA/TARIFF.JSON    /    ZERO-BASED ADDRESSES')
title(3,'complete comparison records','One record, two returns','Compare every slot with every other slot after each single positive call. Omit the call address and intermediate grades.')
c.drawImage('plates/twins.png',26,121,625,340,mask='auto',preserveAspectRatio=True)
for x,name,p in [(174,'I    /    0 0 0',[1,0,2,3]),(477,'II    /    2 2 2',[0,1,3,2])]:
    text(x,454,name,13,'d',sea,'c');path(x-43,98,p)
label(665,460,'Common Gram matrix')
grid(665,434,[2,1,8,4],32)
text(813,382,'× 4 cuts',17,'m')
block(665,266,283,'Both pairs are isolated. An internal update leaves this matrix unchanged. After three calls the grades also return to 1, 2, 4, 8.',14)
block(665,157,281,'One bit separates the two final routings. This assumes each call transports the incoming paths by a swap.',14,sea)
end('TWINS.OBL    /    LEFT.STEP    +    RIGHT.STEP    /    NO FREE ADDRESS TAPE')
title(4,'observability','What an unchanged matrix can hide','A changed matrix identifies the crossing in a nonsingular bank. Only isolated adjacent pairs can hide an update.')
label(45,460,'01   /   Exhaustive alternating forms')
label(539,460,'02   /   Exact endpoint ambiguity')
for x,s in zip([46,93,183,292,395],['n','All','Full rank','Ties¹','Ties²']):label(x,408,s,sub)
for i,z in enumerate(census['gram']):
    y=371-i*36
    if i%2==0:rect(40,y-10,429,32,ice)
    for x,k in zip([46,94,185,293,395],['n','total','nonsingular','ambiguous','singular_changed']):
        text(x,y,f'{z[k]:,}',14,'m')
block(47,173,425,'¹ Full rank forms admitting two choices with equal records. Every such tie leaves the matrix unchanged.',13)
block(47,114,428,'² Singular forms admitting equal changed records. These show where the rank hypothesis matters.',13)
text(540,408,'k  /  h',12,'m',sub)
for i in range(1,7):text(589+i*54,408,i,13,'d',sea,'c')
for k in range(6):
    y=371-k*34
    text(564,y,k,13,'d',sub)
    for h in range(1,7):
        n=sum(math.comb(h,j) for j in range(k%2,min(h,k)+1,2))
        x=589+h*54
        rect(x-26,y-9,51,32,[ice,'#b5e2df','#83cfc8','#399e9c',sea,ink][math.ceil(math.log2(n))])
        text(x,y,n,13,'d',ink if n<=4 else '#ffffff','c')
block(540,149,407,'h counts isolated adjacent pairs. k counts triples left over after accounting for endpoint residues. Each entry counts possible routings. Color groups entries by required bits.',13)
end('FINITE.PY    /    33,866 MATRICES    /    1–5 PAIRS TESTED THROUGH 21 CALLS')
title(5,'installed banks','How many paths fit an exact return?','Only entry and exit grades are retained. Each bar represents a positive loop exposing one adjacent pair.')
for i,(k,v) in enumerate((k,v) for k,v in paths.items() if k!='Twins'):
    x=49+i*229
    label(x,456,k+'    /    START')
    n=len(v['F']);grid(x,433,v['rows'][0]['trace'][0]['B'],123/n)
    for j,row in enumerate(v['rows']):
        w=len(row['word']);xx=x+25*j
        rect(xx,161,18,2.9*w,sea if k[0]=='E' else rust);text(xx+9,167+2.9*w,w,11,'m',ink,'c')
        text(xx+9,143,j,10,'m',sub,'c')
    text(x,102,f"{v['order']:,}  /  {math.ceil(math.log2(v['order']))} bits",16,'d',ink)
text(48,70,'Top grids show initial comparisons. Bar labels give call counts. Lower labels identify the exposed edge by its left slot.',12,'r',sub)
end('E6    U6    E8    U8    /    POSITIVE ADJACENT BRAIDS    /    DATA/PATHS.JSON')
title(6,'acquisition control','All 57 replies can survive a change of bank','The controller observes the delivered row. The experimenter can also inspect the installed bank and the pre-flip answer.')
held,moved=load(base+'service.json')['runs'][11:13]
assert held['out']==moved['out'] and held['turns']==moved['turns']==6185
for i,(a,b) in enumerate(zip(held['data'],moved['data'])):
    assert a['q']==b['q'] and a['visible']==b['visible'] and a['packet']==b['packet']
    x=182+i*13.5
    if i in [0,2,11,20,30,40,50,56]:text(x+5,403,i,10,'m',sub,'c')
    for j,val in enumerate([1,int(b['source']=='U'),a['packet'][1],a['visible'],b['visible']]):
        col=(pal[2] if val else rust) if j<2 else gold if j>=3 and i in (0,2) else sea if val else ice
        rect(x,351-41*j,11.7,31,col)
for j,l in enumerate(['Held bank','Test bank','True bit','Held reply','Test reply']):text(46,362-41*j,l,13,'b')
rect(329.5,178,1.4,264,ink)
label(182,452,'11 prefix')
label(345,452,'46 suffix    /    all requested products agree')
for x,col,s in [(47,pal[2],'Bank U'),(163,rust,'Bank E'),(275,sea,'One'),(372,ice,'Zero'),(477,gold,'Flipped reply')]:
    rect(x,137,15,15,col);text(x+23,139,s,12,'r')
block(45,98,908,'Each run uses 6,185 native turns including setup. Both controllers return U. The bank can change between launches. This experiment prices numerical evidence under a specific service contract.',13)
end('CF2EAC38    /    SHARED-EVIDENCE    /    SERVICE.JSON    /    RUNS 11 AND 12')
title(7,'independent readers','Which distinctions need another reader?','The ten grades and the signed order tests ask different questions. Neither observation binds a source through reuse.')
label(45,458,'01   /   Shift all five axes by 9')
label(534,458,'02   /   Sixteen cross patterns')
v=[36,67,96,99,100]
points=[(246+141*math.sin(i*math.tau/5),319+101*math.cos(i*math.tau/5)) for i in range(5)]
for i,(x,y) in enumerate(points):
    for j,(X,Y) in enumerate(points[:i]):
        a=v[i]^v[j];on=a in (7,39,103,71)
        c.setLineWidth(2.5 if on else 1);c.setStrokeColor(HexColor(sea if on else '#8da6b0'));c.line(x,y,X,Y)
        u=.52*x+.48*X;t=.52*y+.48*Y
        rect(u-11,t-7,22,14,pale);text(u,t-4,a,10,'d',sea if on else ink,'c')
for i,(x,y) in enumerate(points):
    rect(x-33,y-10,66,20,ink);text(x,y-4,f'{v[i]}→{v[i]^9}',11,'d','#ffffff','c')
block(45,163,404,'Every edge XOR stays fixed. The original reader C(3,4,36) agrees on E and U. Replacing 36 by 45 separates them. Of the 75 shifted axes, 40 separate the banks.',13)
for i,a in enumerate(load(base+'contacts.json')[1]['patterns']):
    x=537+i%4*105;y=421-i//4*58
    grid(x,y,[i&3,i>>2],17)
    text(x+42,y-12,'−1' if a['rank']==1 else '+1',13,'d',rust if a['rank']==1 else sea)
    text(x+42,y-30,'p='+str(a['power']),11,'m',sub)
block(534,163,411,'Each square marks four cross hits. The first scalar power p of the signed product is negative exactly at binary rank one. Reading that sign requires an independent phase comparison.',13)
end('CF2EAC38    /    SEEDS.JSON    +    CONTACTS.JSON    /    CONDITIONAL SIGNED LIFT')
c.save()
