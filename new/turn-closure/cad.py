"""STEP, in illustration mm. Lattice spheres 2/5, three projection plates."""
import sys,json,math
from pathlib import Path
from itertools import product
import cadquery as cq
R={tuple(c-1 for c in v) for v in json.load(open('data/atlas.json'))['plane']['points']}
assert R=={(a,b,(a+b)%3)for a,b in product(range(3),repeat=2)}
def build():
    objects=[]
    for p in product(range(3),repeat=3):
        objects.append(cq.Solid.makeSphere(5 if p in R else 2,tuple(30*x for x in p),angleDegrees1=-90))
    for j in range(3):
        dims=[84]*3;dims[j]=2
        start=[-12]*3;start[j]=-20
        objects.append(cq.Solid.makeBox(*dims,start))
        d=[0]*3;d[j]=1
        for x,y in product(range(3),repeat=2):
            p=[x*30,y*30];p.insert(j,-18)
            objects.append(cq.Solid.makeCylinder(4,3,tuple(p),tuple(d)))
    cq.exporters.export(cq.Compound.makeCompound(objects),'plates/Projection.step')
    path=Path('plates/Projection.step')
    path.write_text('\n'.join(v.rstrip()for v in path.read_text().splitlines())+'\n')
def inspect(path):
    S=cq.importers.importStep(str(path)).solids().vals()
    cells={};shadows=[set()for _ in range(3)];walls=set()
    for s in S:
        assert s.isValid()
        p=s.Center().toTuple();v=s.Volume()
        if min(p)<-10:
            i=p.index(min(p))
            if v>1000:
                assert abs(v-84*84*2)<1e-5 and abs(p[i]+19)<1e-6
                walls.add(i)
            else:
                assert abs(v-48*math.pi)<1e-4 and abs(p[i]+16.5)<1e-5
                shadows[i].add(tuple(round(x/30)for j,x in enumerate(p)if i!=j))
        else:
            r=(3*v/(4*math.pi))**(1/3)
            assert abs(r-round(r))<1e-6 and round(r) in (2,5)
            assert all(abs(x-round(x/30)*30)<1e-5 for x in p)
            cells[tuple(round(x/30)for x in p)]=round(r)
    assert len(S)==57 and len(walls)==3 and set(cells)==set(product(range(3),repeat=3))
    assert {p for p,r in cells.items()if r==5}==R
    for j,P in enumerate(shadows):
        assert P=={x[:j]+x[j+1:]for x in R} and len(P)==9
    print('STEP 57 solids, 9/27 active, three 9/9 projections')
if len(sys.argv)==1:build();inspect('plates/Projection.step')
else:inspect(sys.argv[1])
