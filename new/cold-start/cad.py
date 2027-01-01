"""A metrological data relief. Reimport the STEP solids and decode the experiment."""
import cadquery as cq,sys
from cold import *
k=6
m,a,b=json.loads(Path('data/cert.json').read_text())[-1]['witness'][-1]
h=a;z=0;v=[];R=masked(k,m)
for t,i in enumerate(T[k],1):
    if (h>>i)&1:z^=1<<i;h^=R[i]
    if t in READ[k]:v.append(z)
assert len(v)==60 and [(u&b).bit_count()%2 for u in v]==[0]*59+[1]
def rank(A):
    S={0}
    for x in A:S|={p^x for p in S}
    return len(S).bit_length()-1
ranks=[rank(v[:i+1])for i in range(60)]
assert ranks[-2:]==[5,6]
def height(i,j):return 9 if i==59 and b>>j&1 else 6 if b>>j&1 else 3
expect={(i,j):height(i,j)for i,u in enumerate(v) for j in range(6) if u>>j&1}
def build(path):
    solids=[cq.Solid.makeBox(244,44,2,(-4,-4,-2))]
    for (i,j),r in expect.items():solids.append(cq.Solid.makeCylinder(1.35,r,(4*i,7*j,0)))
    cq.exporters.export(cq.Compound.makeCompound(solids),path)
def inspect(path):
    solids=cq.importers.importStep(path).solids().vals()
    assert all(s.isValid() for s in solids) and len(solids)==1+len(expect)
    seen={};bases=0
    for s in solids:
        q=s.BoundingBox();c=s.Center()
        if q.zmin<-1:
            bases+=1;assert abs(s.Volume()-244*44*2)<1e-4
            continue
        i,j=round(c.x/4),round(c.y/7)
        assert abs(4*i-c.x)+abs(7*j-c.y)+abs(q.zmin)<1e-5
        assert abs(s.Volume()-math.pi*1.35**2*q.zmax)<1e-4
        seen[i,j]=round(q.zmax)
        assert abs(seen[i,j]-q.zmax)<1e-5
    assert bases==1 and seen==expect
    print('STEP recovered',len(seen),'posts on 60 x 6 grid, ranks',ranks[-2:],'read',hex(v[-1]))
if __name__=='__main__':
    if len(sys.argv)==1:
        path='plates/Reading-60.step'
        build(path);inspect(path);write('relief',dict(columns=v,rank=ranks,posts=[[4*i,7*j,r]for (i,j),r in expect.items()]))
    else:inspect(sys.argv[1])
