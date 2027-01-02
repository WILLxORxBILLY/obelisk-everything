"""Independent Rev A Gerber/Excellon -> paths -> native truth. No CAD generator imports."""
import re,csv,json,heapq,zipfile
from pathlib import Path
import xml.etree.ElementTree as ET
from itertools import product
from collections import defaultdict,Counter
from decimal import Decimal
from functools import lru_cache
from math import hypot

def adj():return defaultdict(list)
def edge(g,a,b,r):
    g[a].append((b,r))
    g[b].append((a,r))
def distances(g,a):
    d={}
    q=[(0,a)]
    while q:
        w,b=heapq.heappop(q)
        if b in d:continue
        d[b]=w
        for c,r in g[b]:
            if c not in d:heapq.heappush(q,(w+r,c))
    return d
def grid(x):
    v=Decimal(x)/Decimal('1.27')
    assert int(v)==v
    return int(v)
def drill(data):
    sizes={}
    sites={}
    for line in data.splitlines():
        if line.startswith('T'):
            if 'C' in line:
                k,v=line.split('C')
                sizes[k]=float(v)
            else:tool=sizes[line]
        if line.startswith('X'):
            x,y=map(grid,line[1:].split('Y'))
            assert (x,-y) not in sites
            sites[x,-y]=tool
    return sites
def xy(line):
    x,y,cmd=map(int,re.fullmatch(r'X(-?\d+)Y(-?\d+)D0([123])\*',line).groups())
    assert x%1270000==y%1270000==0
    return (x//1270000,-y//1270000),cmd
def copper(data,z,g):
    assert [l for l in data.splitlines() if l.startswith('%ADD')]==[
      '%ADD10R,1.700000X1.700000*%','%ADD11C,1.700000*%','%ADD12C,0.750000*%','%ADD13C,0.320000*%']
    sites={}
    segments=0
    for l in data.splitlines():
        if l.startswith('D'):ap=int(l[1:-1])
        elif l.startswith('X'):
            (x,y),cmd=xy(l)
            if cmd==3:
                assert ap in [10,11,12] and (x,y) not in sites
                sites[x,y]=ap
            else:
                assert ap==13
                if cmd==1:
                    assert (x==a) != (y==b)
                    segments+=1
                    while (a,b)!=(x,y):
                        u,v=a+(x>a)-(x<a),b+(y>b)-(y<b)
                        # 1.27 mm per edge, allow 1.6 milliohm
                        edge(g,(a,b,z),(u,v,z),1.6)
                        a,b=u,v
                a,b=x,y
        else:assert l.startswith(('%','G04','G01','M02')) and 'LPC' not in l
    return sites,segments
def inspect():
    with zipfile.ZipFile('VI-fab.zip') as z:
        data={p.name:p.read_text() for p in Path('fab').iterdir()}
        assert sorted(data)==sorted(z.namelist()) and len(data)==9
        assert all(z.read(n)==Path('fab',n).read_bytes() for n in data)
    def get(ext):return next(d for n,d in data.items() if n.endswith(ext))
    job=json.loads(get('.gbrjob'))
    assert job['GeneralSpecs']['Finish']=='ENIG' and job['GeneralSpecs']['BoardThickness']==1.6
    layers=job['MaterialStackup']
    assert [l['Thickness'] for l in layers if l['Type']=='Copper']==[.07,.07]
    assert abs(sum(l.get('Thickness',0) for l in layers)-1.6)<1e-6
    assert [xy(l) for l in get('.gm1').splitlines() if l.startswith('X')]==[
      ((0,0),2),((120,0),1),((120,88),1),((0,88),1),((0,0),1)]
    mount=drill(get('-NPTH.drl'))
    assert mount=={p:3.2 for p in product([4,116],[4,84])}
    holes=drill(get('-PTH.drl'))
    g=adj()
    top,m=copper(get('.gtl'),0,g)
    bottom,n=copper(get('.gbl'),1,g)
    assert top==bottom and top.keys()==holes.keys()
    for p,h in holes.items():
        assert (h==.35)==(top[p]==12)
        edge(g,(*p,0),(*p,1),10)
    pads={p for p,v in top.items() if v!=12}
    for ext in ['.gts','.gbs']:
        assert {xy(l)[0] for l in get(ext).splitlines() if l.startswith('X')}==pads|mount.keys()
    net={(p.get('ref'),int(p.get('pin'))):n.get('name') for n in ET.parse('net.xml').findall('.//net') for p in n.findall('node')}
    pin={}
    for r in csv.DictReader(open('pins.csv')):
        key=r['ref'],int(r['pin'])
        x,y=map(grid,(r['x_mm'],r['y_mm']))
        assert net[key]==r['net'] and holes[x,y]==dict(K=1,L=1.2,J=1.1,D=.9,R=.9,Z=1.1)[key[0][0]]
        pin[key]=x,y,0
    assert set(pin)==set(net) and len(pin)==len(pads) and {p[:2] for p in pin.values()}==pads
    paths=adj()
    labels={}
    for i,p in pin.items():
        d=distances(g,p)
        labels.update(dict.fromkeys(d,net[i]))
        for j,q in pin.items():
            assert (q in d)==(net[i]==net[j]),(i,j)
            if q in d and i<j:edge(paths,i,j,d[q])
    assert labels.keys()==g.keys()
    # Different grid sites, axes aligned segments, exact disk/box distances in mm
    gap=10.
    def shape(x,y):
        return {10:(.85,0.),11:(0.,.85),12:(0.,.375),None:(0.,.16)}[top.get((x,y))]
    for (x,y,z),label in labels.items():
        a,b=shape(x,y)
        for dx,dy in product(range(-2,3),repeat=2):
            if labels.get((x+dx,y+dy,z),label)!=label:
                c,d=shape(x+dx,y+dy)
                gap=min(gap,hypot(max(0,abs(dx)*1.27-a-c),max(0,abs(dy)*1.27-a-c))-b-d)
    assert gap>=.2
    return net,paths,dict(pads=len(pin),nets=len(set(net.values())),segments=m+n,
        vias=len(top)-len(pin),plated_holes_mm=Counter(holes.values()),NPTH=len(mount),min_net_gap_mm=round(gap,6))

net,paths,stats=inspect()
P,G=('J1',1),('J1',2)
ground=distances(paths,G)
windings={}
indicators={}
for i in range(3):
    k='K'+str(i+1)
    for bit,(pos,neg,out) in enumerate([(10,6,2),(1,5,4)]):
        windings[k,pos]=(i,bit,(k,neg))
        j=str(2*i+bit+1)
        indicators['R'+j,1]=(i,bit)
        assert net[k,neg]==net['Z'+j,2]==net[G]==net['L'+j,1]==net['D'+j,2]
        assert net[k,pos]==net['Z'+j,1] and net[k,out]==net['R'+j,1]
        assert net['L'+j,2]==net['D'+j,1]==net['R'+j,2]
    assert net[k,2]==net[k,7] and net[k,4]==net[k,9]

def links(j,pairs):
    for a,b in pairs:yield ('J'+str(j),a),('J'+str(j),b),50
def contacts(i,poles):
    k='K'+str(i+1)
    for mask,(c,a,b) in zip(poles,[(3,2,4),(8,9,7)]):
        for m,p in [(1,a),(2,b)]:
            if mask&m:yield (k,c),(k,p),150

@lru_cache(None)
def energize(extras):
    g=paths.copy()
    for a,b,r in extras:
        g[a]=g.get(a,[])+[(b,r)]
        g[b]=g.get(b,[])+[(a,r)]
    d=distances(g,P)
    assert G not in d
    coils={(i,j):d[p]+ground[q] for p,(i,j,q) in windings.items() if p in d}
    lamps={v for p,v in indicators.items() if p in d}
    return coils,lamps

def mode(j,S,U,trim,skew=None):
    n,d,r=S
    x,y,t=U
    dest,bit=None,None
    lamps=set()
    extra=[]
    if j<6:
        dest,bit=divmod(j,2)
        extra+=links(8,[(2*j+1,2*j+2)])
    else:
        extra+=links(j,[(i,i+1) for i in range(1,10,2)])
        if j==9:
            dest,bit=0,x*y
            extra+=links(5,[(2,1+2*x)])
            extra+=links(6,[(2,1+2*y)])
        if j==10:
            dest,bit=1,n^t
            extra+=links(7,[(2,1+2*t)])
            lamps={(0,bit)}
        if j in (11,12,13):
            a=(j-11)%3
            b=(a+1)%3
            dest,bit=(a+2)%3,S[a]^S[b]
            lamps={(a,S[a]),(b,bit)}
        if j==14:lamps={(0,n),(1,n^d),(2,n^d^r)}
        if j==15:lamps=set(enumerate(S))
    for i,v in enumerate(trim):
        extra+=links(i+2,[(3,1+4*v),(4,2+4*v)])
        extra+=contacts(i,skew if i==dest and skew is not None else (1<<S[i],)*2)
    c,l=energize(tuple(extra))
    goal=set() if dest is None else {(dest,bit^trim[dest])}
    assert set(c)==goal and lamps==l,(j,S,U,trim,c,l,goal,lamps)
    return max(c.values(),default=0)
def run():
    cases=0
    worst={}
    states=list(product(range(2),repeat=3))
    for j in [*range(6),*range(9,16)]:
        w=0
        for S,T,U in product(states,states,states if j in (9,10) else [(0,0,0)]):
            for skew in product(range(4),repeat=2) if j<14 else [None]:
                w=max(w,mode(j,S,U,T,skew))
                cases+=1
        worst['J'+str(j) if j>=9 else 'J8.'+str(j+1)]=round(w/1000,5)
    assert max(worst.values())<3
    native=json.load(open('native.json'))['turns']
    for (x,y,t),S in product(states,states):
        n=x*y
        d=n^t
        r=n^d
        assert native[f'{x}{y}{t}']==[x,y,t,d,r]
        for i,j in enumerate([12,13,11]):
            bad=[n,d,r]
            bad[i]^=1
            assert bad[(i+1)%3]^bad[(i+2)%3]==[n,d,r][i]
    # Shared destination input buses would short even with individual BBM.
    def joined(masks):
        g=paths.copy()
        for a,b,v in contacts(2,masks):
            g[a]=g.get(a,[])+[(b,v)]
            g[b]=g.get(b,[])+[(a,v)]
        return ('K3',8) in distances(g,('K3',3))
    assert not joined((1,1)) and not joined((2,2)) and joined((1,2)) and joined((2,1))
    print(json.dumps(dict(**stats,commands=cases,native_histories=64,shared_bus_collision=True,
          upper_loop_ohm=worst,coil_floor_V=round(5.16-.053*max(worst.values()),6)),indent=2))
if __name__=='__main__':run()
