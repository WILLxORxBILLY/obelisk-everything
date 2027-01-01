"""Parametric B-rep illustrations. Units are drawing millimetres only."""
from pathlib import Path
import cadquery as cq, math, json, os,sys,itertools
from functools import lru_cache
from OCP.STEPControl import STEPControl_Reader
from OCP.IFSelect import IFSelect_RetDone
path=Path(__file__).resolve().parent
def lane(i,n):return 30*(i-(n-1)/2)
@lru_cache(None)
def link(i,j):
    if i==j:return cq.Workplane('XY').circle(2.55).extrude(42)
    r=15*(j-i)
    k=cq.Workplane().moveTo(-r,0).circle(2.55).twistExtrude(34,180).translate((r,0,4))
    pin=cq.Workplane().circle(2.55).extrude(4)
    return k.union(pin).union(pin.translate((2*r,0,38)))
def ring(r,h,bore,ch=.24):
    a=cq.Workplane().circle(r)
    if bore:a=a.circle(bore)
    a=a.extrude(h)
    if ch:a=a.edges('%Circle').fillet(ch)
    return a
def plate(n):
    x=30*n+14
    k=cq.Workplane().box(x,48,6,centered=(True,True,False)).edges('|Z').fillet(7).edges('#Z').fillet(.7)
    k=k.faces('>Z').workplane().pushPoints([(lane(j,n),0) for j in range(n)]).hole(12)
    return k.faces('>Z').workplane().pushPoints([(sx*(x/2-8),sy*16)for sx in(-1,1)for sy in(-1,1)]).cboreHole(3.6,6.6,2.2)
pal={'ink':'20343E','silver':'C2CCD1','gold':'D7A75B','a':'00B6C7','b':'FC6937','c':'6C74D3','d':'68B453','black':'091620'}
def rgb(s):
    h=pal[s];return tuple(int(h[i:i+2],16)/255 for i in (0,2,4))
def make(name,N,switch):
    group=cq.Assembly(name=name);parts=[];rails=[];summ=0
    def add(item,x,y,z,col,label):
        nonlocal summ
        key=f'{label}_{len(parts):03}'
        s=item.val().translate((x,y,z))
        assert s.isValid() and s.Volume()>0 and len(s.Solids())==1
        group.add(s,name=key,color=cq.Color(*rgb(col)))
        summ+=s.Volume()
        if label.startswith('rail'): rails.append((label[4],s))
        if os.getenv('MESH'):
            a,b=s.tessellate(.04,.17)
            parts.append((key,pal[col],[[round(w,5)for w in p.toTuple()]for p in a],b))
        else:parts.append(key)
    base=plate(N);sock=ring(5.85,6,3.3);throat=ring(7.8,1.55,3.3)
    bolt=ring(3,1.8,1.08);gate=ring(4.45,2.8,3.1)
    for z in (-6,126):
        add(base,0,0,z,'ink','plate')
        for sx,sy in itertools.product([-1,1],repeat=2):
            add(bolt,sx*(15*N-1),16*sy,z+3.95,'silver','insert')
        for i in range(N):
            x=lane(i,N);add(sock,x,0,z,'gold','bush');add(throat,x,0,z+6,'silver','ferrule')
    for who in range(N):
        i=who;col='abcd'[who]
        add(ring(2.55,7,0,.12),lane(i,N),0,-7,col,'pin')
        for k,contact in enumerate(switch):
            j=(2*contact+1-i if i in (contact,contact+1) else i)
            add(link(0,j-i),lane(i,N),0,42*k,col,'rail'+col)
            if k<2:add(gate,lane(j,N),0,42*(k+1)-1.4,'gold','station')
            i=j
        add(ring(2.55,10,0,.12),lane(i,N),0,126,col,'pin')
        add(ring(3.5,1.9,0,.55),lane(i,N),0,136,col,'cap')
    # Independent mesh sampling. This is a diagnostic, not a tolerancing certificate.
    from scipy.spatial import cKDTree
    import numpy as np
    ff=[(k,np.array([p.toTuple() for p in s.tessellate(.04,.17)[0]]))for k,s in rails]
    gaps=[float(cKDTree(t).query(s)[0].min()) for i,(k,s) in enumerate(ff) for j,(l,t) in enumerate(ff[:i]) if k!=l and i%3==j%3]
    print('exporting',name,flush=True)
    assert min(gaps)>5
    dest=path/(name+'.step')
    group.export(str(dest),'STEP')
    dest.write_bytes(b''.join(i.rstrip()+b'\n' for i in dest.read_bytes().splitlines()))
    group.export(str(path/(name+'.glb')),'GLTF',tolerance=.04,angularTolerance=.17)
    S=cq.importers.importStep(str(dest)).val()
    actual=S.Solids()
    assert len(actual)==len(parts) and all(v.isValid() and v.Volume()>0 for v in actual)
    assert abs(sum(a.Volume() for a in actual)-summ)<.0001*summ
    if os.getenv('MESH'):Path(os.getenv('MESH'),name+'.json').write_text(json.dumps(parts,separators=(',',':')))
    print(name,len(parts),'solids after STEP readback, sampled rail gap',round(min(gaps),3),flush=True)
    return dict(model=name,solids=len(parts),sample_gap=round(min(gaps),3),volume=round(summ,2))
if __name__=='__main__':
    a=[make('Return',2,[0]*3),make('Left',4,[0]*3),make('Right',4,[2]*3)]
    (path/'inspection.json').write_text(json.dumps(a,indent=2)+'\n')
