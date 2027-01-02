"""Geometric execution from the exported DXF contours, with no CAD/plan imports."""
import json,itertools,math
from pathlib import Path
import numpy as np
import shapely as S
from shapely.affinity import rotate
import ezdxf
from geometry import centers,read,decode
folder=Path('mechanism')
def sheet(name):
    doc=ezdxf.readfile(folder/(name+'.dxf'))
    assert doc.units==4
    entities=list(doc.modelspace())
    circles=[(*tuple(e.dxf.center)[:2],e.dxf.radius) for e in entities if e.dxftype()=='CIRCLE']
    sides=[(tuple(e.dxf.start)[:2],tuple(e.dxf.end)[:2]) for e in entities if e.dxftype()=='LINE']
    return circles,sides
def shape(name):
    holes,lines=sheet(name)
    assert len(holes)==2 and len(lines)==182
    faces=list(S.get_parts(S.polygonize([S.LineString(t) for t in lines])))
    assert len(faces)==1 and faces[0].is_valid
    g=faces[0]
    for x,y,r in holes:
        assert g.contains(S.Point(x,y)) and g.boundary.distance(S.Point(x,y))>r+3
    return holes,g
def execute():
    bed,_=sheet('Bed')
    bedholes=S.MultiPoint([(x,y) for x,y,r in bed if abs(r-1.7)<1e-6 and math.hypot(x,y)>80])
    assert len(bedholes.geoms)==40
    specs={'zeroN':(108,-1),'zeroR':(202,-1),'pair':(148,1),'pending':(202,1),'target':(202,-1)}
    alpha=np.linspace(0,90,3601)
    dirs=np.radians(alpha)
    rays=S.linestrings(np.stack([np.zeros((len(alpha),2)),260*np.stack([np.cos(dirs),np.sin(dirs)],axis=-1)],axis=1))
    paths={};tiles=[];zeros=S.Point(0,0);data={}
    for k,(base,sign) in specs.items():
        holes,s=shape(k)
        for j in range(4):
            tiles.append(rotate(s,90*j,origin=(0,0)))
            for x,y,r in holes:assert rotate(S.Point(x,y),90*j,origin=(0,0)).distance(bedholes)<1e-5
        # Extremum of the 2.49 mm offset of actual plate cross section.
        limit=max(math.hypot(x,y) for x,y in s.exterior.coords)+2.49 if sign==1 else s.distance(zeros)-2.49
        bound=limit-base
        assert abs(bound-(8 if sign==1 else 0))<.014
        # Scan the complete disk exclusion using 256 sides per round join.
        expanded=s.buffer(2.49,quad_segs=64)
        traces=S.intersection(rays,expanded)
        active=~S.is_empty(traces)
        ix=np.flatnonzero(active)
        assert len(ix)>0 and np.all(np.diff(ix)==1) and np.max(S.get_num_geometries(traces[ix]))==1
        points,owners=S.get_coordinates(traces[ix],return_index=True)
        envelope=sign*np.maximum.reduceat(sign*np.linalg.norm(points,axis=1),np.flatnonzero(np.r_[True,np.diff(owners)!=0]))-base
        # Incoming contact must start clear for every registered displacement.
        assert sign*(envelope[0]-(0 if sign>0 else 8))<-1.4,(k,envelope[0])
        assert abs(sign*np.max(sign*envelope)-bound)<.001
        data[k]=dict(arrival=round(alpha[ix[0]],3),departure=round(alpha[ix[-1]],3),
            first=round(envelope[0],5),endpoint=round(bound,6))
        paths[k]=(ix,envelope)
    gap=min(a.distance(b) for a,b in itertools.combinations(tiles,2))
    assert gap>19
    # Independent swept-area exclusion of every unrelated pin, with ±1.4 mm allowance.
    gaps=[];routes={}
    for k,(base,sign) in specs.items():
        s=shape(k)[1]
        for c in [108,148,202]:
            lo=s.distance(zeros)-2.49
            hi=max(math.hypot(*v) for v in s.exterior.coords)+2.49
            if lo<=c+9.4 and hi>=c-1.4:
                assert k not in routes
                routes[k]=c
                continue
            gaps.append(max(s.distance(zeros)-c-8,c-max(math.hypot(*v) for v in s.exterior.coords))-1.4-2.49)
    assert min(gaps)>8 and all(routes[k]==v[0] for k,v in specs.items())
    # Nominal panel snapshots and two independently varied guide errors per physical piece.
    def run(x,y,t,start,bias,erase=True):
        n,r=start
        selected={'zeroR','pending'}
        if erase:selected.add('zeroN')
        if y:selected.add('pair')
        if not t:selected.add('target')
        pins={108:0,202:1}
        if x:pins[148]=0
        values=np.repeat(np.array([[n,r]],dtype=float),len(alpha),axis=0)
        for k,err in zip(paths,bias):
            if k not in selected:continue
            if routes[k] not in pins:continue
            col=pins[routes[k]]
            ix,profile=paths[k]
            sign=specs[k][1]
            v=values[ix[0],col]
            out=sign*np.maximum.accumulate(np.r_[sign*v,sign*(profile+err)])[1:]
            values[ix,col]=out
            values[ix[-1]+1:,col]=out[-1]
        expected=x*y if erase else max(int(n>=4),x*y)
        check=[(51,0,2+expected),(82,1,4+expected+2*t)]
        if erase:check.append((21,0,0))
        for pos,b,m in check:
            u,v=values[pos*40];marks=[0,u,v,8*b]
            assert max(abs(u-8*(m&1)),abs(v-8*((m>>1)&1)))<=1.001,(k,pos,u,v,x,y,t,bias)
            w=sum(int(abs(marks[i]-marks[j])>4)<<l for l,(i,j) in enumerate([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3),(0,3),(1,2)]))
            assert w==read(m) and decode(w)==m
        return values
    traces={};cases=0
    for x,y,t in itertools.product([0,1],repeat=3):
        for initial in itertools.product([-1.,9.],repeat=2):
            for b in itertools.product([-.4,.4],repeat=5):
                run(x,y,t,initial,b);cases+=1
        profile=run(x,y,t,[8,8],[0]*5)
        traces[f'{x}{y}{t}']=np.round(profile[::10],4).tolist()
    Path('travel.json').write_text(json.dumps(traces,separators=(',',':'))+'\n')
    # Execute the actual two-arm pattern continuously. Read installed part names.
    import csv
    installed={r['solid'] for r in csv.DictReader(open(folder/'installation.csv'))}
    history=set()
    for i in [0,1]:
        start=[8*i,0]
        for j in range(4):
            station=(j+1+2*i)%4
            x=int('Pin148_'+str(i) in installed)
            y=int('pair'+str(station) in installed)
            t=int('target'+str(station) not in installed)
            profile=run(x,y,t,start,[0]*5)
            start=profile[-1]
            history.add((x,y,t))
        assert np.max(np.abs(start-[8*i,0]))<.03
    assert len(history)==8
    # Keep only one N-reset and one pair guide. Later sectors use the same product.
    repeated={}
    for x,y in itertools.product(range(2),repeat=2):
        start=[8,0]
        rows=[]
        for j in range(8):
            writer=j%4==0
            v=run(x,y if writer else 0,j%2,start,[0]*5,writer)
            n,r=(v[82*40]>4).astype(int).tolist()
            rows.append([n,n^r,r])
            assert n==x*y and r==j%2
            start=v[-1]
        repeated[str(x)+str(y)]=rows
    assert repeated['10'][1]!=repeated['11'][1]
    # Same guide layout and same pins after loading, no N contacts during observation.
    carried={}
    for seed in [0,1]:
        start=[8*seed,0]
        carried[seed]=[]
        for j in range(8):
            v=run(0,0,j%2,start,[0]*5,False)
            n,r=(v[82*40]>4).astype(int).tolist()
            assert n==seed
            carried[seed].append(n^r)
            start=v[-1]
    Path('reuse.json').write_text(json.dumps(dict(repeated=repeated,carried=carried),indent=1)+'\n')
    # Explicit load budget, not a material rating. Newton, meter, kg, second.
    s=.8;mu=.2;side=.18
    ratio=(s+mu)/(1-s*mu)
    assert 1-side*ratio>0
    load=(.55+.05+.01)/(1-side*ratio)
    tangential=load*ratio
    torque=2*(.16+.213)*tangential+.10
    assert torque<.82
    return dict(guides=data,tiles_checked=len(tiles),min_gap_mm=round(gap,4),other_track_gap_mm=round(min(gaps),4),
        positions_per_quarter=len(alpha),runs=cases,side_force_N=round(tangential,5),torque_allowance_Nm=round(torque,5))
if __name__=='__main__':print(json.dumps(execute(),indent=2))
