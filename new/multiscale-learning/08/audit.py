"""Independent Rev C Gerber/Excellon -> paths -> native truth. No CAD generator imports."""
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
    with zipfile.ZipFile('VIII-fab.zip') as z:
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
      ((0,0),2),((W,0),1),((W,H),1),((0,H),1),((0,0),1)]
    mount=drill(get('-NPTH.drl'))
    assert mount=={p:3.2 for p in product([4,W-4],[4,H-4])}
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
        if net[key].startswith("unconnected-"):
            assert net[key]==f"unconnected-({key[0]}-Pad{key[1]})" and (r["net"].startswith("NC") or r["net"] in ("TA","TB"))
            net[key]=r["net"]
        assert net[key]==r['net'] and holes[x,y]==dict(K=1,D=.9,L=1.2,J=1.1,U=1,R=.9,Z=1.1,X=.9,Q=1.35,C=.9)[key[0][0]]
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


def run():
    import os
    result={}
    global W,H
    for unit,W,H in [('Cell',76,82),('Mesh',206,210)]:
        os.chdir(unit)
        n,g,stats=inspect()
        def check(ref,pins):
            assert sorted((i,a) for (u,i),a in n.items() if u==ref)==list(enumerate(pins.split(),1)),ref
        if unit=='Cell':
            check('K1','P NC0 VCC NO0 DA DB NO1 VCC NC1 P')
            check('U1','NO0 NO1 W NC0 NC1 Z GND GA M FIREA GB M FIREB VCC')
            check('U2','A SA PLUS GND PLUS SB Y VCC')
            check('U3','GND REF GND')
            check('J1','GND M GND FIREA GND FIREB W Z A Y')
            check('J2','VCC GND')
            check('J3','P GND DA DB W Z A Y')
            for j,a in enumerate('AB'):
                check('Q'+str(j+1),f'Q{a} D{a} GND')
                chain=['P',a+'K0',a+'K1',a+'K2','D'+a]
                for i in range(4):check('D'+str(4*j+i+1),' '.join(chain[i:i+2]))
                for k,b in enumerate(['D'+a,'REF','GND']):
                    check('R'+str(13+3*j+k),b+' S'+a)
            check('R19','P PLUS')
            check('R20','PLUS GND')
        else:
            for i in range(7):
                check('J'+str(i+1),f'GND M{i} GND FIREA GND FIREB W{i} Z{i} A{i} Y{i}')
            check('J8','VCC GND')
            check('J9','AUTO GND')
            check('J10','X GND Y GND T GND IN GND')
            check('J11','REQXY GND REQT GND ACK GND DONE GND ALARM GND BUSY GND W0 GND DOUT GND ROUT GND')
        stats['max_equivalent_length_mm'] = round(max(r for a in g for b,r in g[a])*1.27/1.6,3) # via charged as extra length
        result[unit]=stats
        os.chdir('..')
    return result
if __name__=='__main__':print(json.dumps(run(),indent=2))
