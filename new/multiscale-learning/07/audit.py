"""Independent Rev B Gerber/Excellon -> paths -> native truth. No CAD generator imports."""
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
    with zipfile.ZipFile('VII-fab.zip') as z:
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
      ((0,0),2),((204,0),1),((204,120),1),((0,120),1),((0,0),1)]
    mount=drill(get('-NPTH.drl'))
    assert mount=={p:3.2 for p in product([4,200],[4,116])}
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
        assert net[key]==r['net'] and holes[x,y]==dict(K=1,L=1.2,J=1.1,U=1,R=.9,Z=1.1,X=.9,Q=1.35,C=.9)[key[0][0]]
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

def validate():
    net,paths,stats=inspect()
    def pin(ref,i):return net[ref,i]
    def same(*ps):
        assert len({pin(*p) for p in ps})==1,ps
    V=('J1',1);G=('J1',2)
    same(V,('U1',10),('U1',30),('U2',16),('U3',16),('C9',1),('R57',1))
    same(G,('U1',11),('U1',31),('U2',8),('U3',8),('U4',1),('U4',3),('R60',2),('R58',2))
    same(('R57',2),('R58',1),('U1',39))
    same(('R60',1),('R56',1))
    same(('R56',2),('U1',40),('C8',1))
    same(('U4',2),('U1',32),('R59',2))
    for j,p in enumerate([16,17,18,20,21,15,11],1):same(('J3',j),('U1',p))
    for j,p in enumerate([7,10,8,6,9,11],1):same(('J2',j),('U1',p))
    for j,p in enumerate([38,37]):
        same(('U1',p),('R'+str(54+j),1))
        same(('R'+str(54+j),2),('K1',3+5*j))
    for j in range(2):
        u='U'+str(2+j)
        for p in [1,2,3]:same((u,p),('U1',p))
        same((u,4),('U1',19),('R48',1))
        same((u,5),G)
        same((u,6),('U1',4+j),('R'+str(46+j),1))
    weights=[]
    for i in range(14):
        k='K'+str(1+i//2)
        pos,neg=[(1,5),(10,6)][i%2]
        q='Q'+str(i+1)
        z='Z'+str(i+1)
        gate='R'+str(15+i)
        down='R'+str(29+i)
        decoder='U'+str(2+i//8)
        same((decoder,[15,14,13,12,11,10,9,7][i%8]),(gate,1))
        same((q,1),(gate,2),(down,1))
        same((q,3),('R60',1),(down,2))
        same((k,pos),(z,1),V)
        same((k,neg),(z,2),(q,2))
        pairs=[(V,(k,pos)),((k,neg),(q,2)),((q,3),('R60',1)),(('R60',2),G)]
        weights.append(round(sum(distances(paths,a)[b] for a,b in pairs)/1000,4))
    assert len({pin('Q'+str(j),2) for j in range(1,15)})==14
    # Use the physical NC/NO terminals, ignoring net names. Build each active rail.
    taps=[pin('U1',p) for p in (22,23,24,25,26,27,28,29,36,35,34,33)]
    for p,q,r in [(6,8,50),(7,14,51)]:
        same(('U1',p),('R'+str(r),2))
        same(('U1',q),('R'+str(r+2),2))
        same(('R'+str(r),1),('R'+str(r+2),1))
        taps.append(pin('R'+str(r),1))
    assert len(set(taps))==14
    for i,t in enumerate(taps):
        assert pin('R'+str(i+1),1)==t and pin('R'+str(i+1),2)==pin(*G)
    def traverse(w,rail,broken=None):
        g=adj()
        for i in range(7):
            k='K'+str(i+1)
            for j,(p,n,o) in enumerate([(3,2,4),(8,9,7)]):
                if broken==(i,j):continue
                edge(g,pin(k,p),pin(k,[n,o][w>>i&1]),1)
        hot=distances(g,pin('R'+str(54+rail),2))
        assert pin('R'+str(55-rail),2) not in hot
        return [int(t in hot) for t in taps]
    missed=0
    for w,rail in product(range(128),range(2)):
        obs=traverse(w,rail)
        bit=rail
        for i in range(7):
            bit^=w>>i&1
            assert obs[2*i:2*i+2]==[1-bit,bit]
        for fault in product(range(7),range(2)):
            missed+=traverse(w,rail,fault)==obs
    assert missed==128*14
    for w,fault in product(range(128),product(range(7),range(2))):
        assert any(traverse(w,r,fault)!=traverse(w,r) for r in range(2))
    return dict(**stats,coil_loop_copper_ohm=weights,complementary_scans=128,
        one_probe_invisible_opens=missed,paired_probe_invisible_opens=0)
if __name__=='__main__':print(json.dumps(validate(),indent=2))
