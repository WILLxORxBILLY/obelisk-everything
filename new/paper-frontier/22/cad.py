"""Same depth and ring embedding as the atlas, in arbitrary model millimeters."""
import math,sys,json
from pathlib import Path
import cadquery as cq
c=json.loads(Path('stock.json').read_text())
depth={1<<i:0 for i in range(11)}
for a,b,x in c['dag']:depth[x]=1+max(depth[a],depth[b])
P={};out=cq.Assembly(name='Sparse_A')
def color(x):return cq.Color(*([1,.64,.23] if x in c['roots']else ([.47,.65,.95]if depth[x]else [.13,.8,.72])))
for d in range(6):
    L=sorted(x for x in depth if depth[x]==d)
    for i,x in enumerate(L):
        t=math.tau*i/len(L)+.37*d
        P[x]=cq.Vector((d-2.5)*18,18*math.sin(t),14*math.cos(t))
        s=cq.Solid.makeSphere(1.38 if x in c['roots']else 1.02,P[x],angleDegrees1=-90)
        out.add(s,name=f'grade_{x}_depth_{d}',color=color(x))
for a,b,x in c['dag']:
    for y in (a,b):
        i,j=P[y],P[x]
        k=cq.Vector(.44*(j.x-i.x),0,0)
        edge=cq.Edge.makeBezier([i,i+k,j-k,j])
        section=cq.Wire.makeCircle(.119,i,cq.Vector(1,0,0))
        cable=cq.Solid.sweep(section,[],edge,True,False)
        out.add(cable,name=f'from_{y}_to_{x}',color=color(x))
out.export(sys.argv[1])
A=cq.importers.importStep(sys.argv[1]).solids().vals()
assert len(A)==len(P)+2*len(c['dag']) and all(a.isValid()and a.Volume()>0 for a in A)
print(len(P),'grades',len(A)-len(P),'operand strands',len(A),'valid positive-volume STEP solids')
