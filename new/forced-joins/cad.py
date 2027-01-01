"""Binary row masks. Tall posts select the reference edges in each row."""
import cadquery as cq,sys
from join import *
C=json.loads(Path('data/programs.json').read_text())['E8']
rows=C['rows'];mask=pack(C['start'])
expect={(i,j):8 if mask>>j&1 else 4 for i,r in enumerate(rows)for j in range(28)if r>>j&1}
def build(path):
    solids=[cq.Solid.makeBox(116,116,2,(-4,-4,-2))]
    for (i,j),h in expect.items():solids.append(cq.Solid.makeCylinder(1.2,h,(4*j,4*i,0)))
    cq.exporters.export(cq.Compound.makeCompound(solids),path)
    p=Path(path);p.write_text('\n'.join(v.rstrip()for v in p.read_text().splitlines())+'\n')
def inspect(path):
    solids=cq.importers.importStep(path).solids().vals()
    assert all(s.isValid()for s in solids) and len(solids)==1+len(expect)
    seen={};base=0
    for s in solids:
        b=s.BoundingBox();c=s.Center()
        if b.zmin<-1:
            base+=1;assert abs(s.Volume()-116*116*2)<1e-5;continue
        i,j=round(c.y/4),round(c.x/4)
        assert abs(4*i-c.y)+abs(4*j-c.x)+abs(b.zmin)+abs(b.zmax-round(b.zmax))<1e-5
        assert abs(s.Volume()-math.pi*1.2**2*b.zmax)<1e-5
        seen[i,j]=round(b.zmax)
    assert base==1 and seen==expect
    A=[sum(1<<j for j in range(28)if (i,j)in seen)for i in range(28)]
    assert rank(A)==28 and A==rows
    assert all(sum(v==8 for (r,j),v in seen.items()if r==i)%2==1 for i in range(28))
    print('STEP recovered',len(seen),'posts, rank 28, all 28 parities one')
if __name__=='__main__':
    if len(sys.argv)==1:
        build('plates/Tests.step');inspect('plates/Tests.step')
    else:inspect(sys.argv[1])
