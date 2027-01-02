"""Inspection model. All dimensions in millimetres are display choices."""
import math,sys,json,cadquery as cq
from pathlib import Path
from itertools import combinations
a=json.loads(Path('evidence/atlas.json').read_text())
w=json.loads(Path('evidence/signed.json').read_text())['word']
cases=[4,7,8,9,3,0,1,2,5,6]
def layout():
    nodes=[];links=[];pins=[]
    for k,i in enumerate(cases):
        u=(k%5)*math.tau/5
        nodes.append([42+81*(k//5)+32*math.sin(u),46+32*math.cos(u),18+7*math.sin(2*u),a['c'][i]])
    for i,j in combinations(range(10),2):
        if i//5==j//5:
            v=(1<<cases[i])|(1<<cases[j]);name=a['words'].index(v)
            links.append([i,j,name])
    assert sorted(item[2] for item in links)==a['local']
    for i,x in enumerate(w):
        pins.append([9+5.4*i,-9,4+2*x.bit_length(),x])
    return dict(nodes=nodes,links=links,pins=pins)
def build(name,m):
    p=[cq.Solid.makeBox(164,104,2,(0,-16,-2)),cq.Solid.makeBox(4,1,2,(1,-2,0))]
    for x,y,z,k in m['nodes']:
        p.append(cq.Solid.makeSphere(3.1,(x,y,z),angleDegrees1=-90))
    for i,j,k in m['links']:
        a,b=[cq.Vector(*m['nodes'][u][:3])for u in (i,j)]
        d=b-a
        p.append(cq.Solid.makeCylinder(.85 if k in [4,1,2,32]else .4,d.Length-6.2,a+3.1*d.normalized(),d.normalized()))
    for x,y,h,k in m['pins']:p.append(cq.Solid.makeCylinder(1.75,h,(x,y,0)))
    cq.exporters.export(cq.Compound.makeCompound(p),name)
    f=Path(name);f.write_text('\n'.join(x.rstrip()for x in f.read_text().splitlines())+'\n')
def check(name,m):
    solids=cq.importers.importStep(name).solids().vals()
    assert len(solids)==60
    centers=[];pins=[];nodes=m['nodes']
    for s in solids:
        assert s.isValid()
        p=s.Center().toTuple();x,y,z=p
        if y< -5 and z>0:
            h=2*z
            assert abs(s.Volume()-math.pi*h*1.75**2)<1e-5
            pins.append([x,y,h,round(h/2-2)])
        else:centers.append(p)
    assert len(pins)==28 and [0 if k==0 else 2**(k-1)for x,y,h,k in sorted(pins)]==w
    for i,j,g in m['links']:
        mid=[(a+b)/2 for a,b in zip(nodes[i][:3],nodes[j][:3])]
        assert min(math.dist(mid,v)for v in centers)<1e-5
    for n in nodes:assert min(math.dist(n[:3],v)for v in centers)<1e-5
    print('STEP 60 valid solids. Recovered all 28 addresses, 10 centers and 20 link midpoints.')
if __name__=='__main__':
    m=layout()
    if len(sys.argv)==1:build('plates/Path.step',m)
    check(sys.argv[1]if len(sys.argv)>1 else 'plates/Path.step',m)
