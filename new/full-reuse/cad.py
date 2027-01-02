"""The positive cycle as a detachable 216-post illustration in millimeters."""
import math,sys,cadquery as cq
from cycles import *
def xy(i,j):
    u=i*math.pi/6
    return (25+5*j)*math.sin(u),(25+5*j)*math.cos(u)
def build(path):
    data=json.load(open('data/cycles.json'))['Six']
    solids=[cq.Solid.makeCylinder(114,2,(0,0,-2)),cq.Solid.makeBox(3,14,2,(-1.5,4,0))]
    for i,k in enumerate(data['rounds']):
        for j,(_,b) in enumerate(data['word']):
            h=4*(1+k['states'][j+1][b])
            solids.append(cq.Solid.makeCylinder(1.65,h,(*xy(i,j),0)))
    cq.exporters.export(cq.Compound.makeCompound(solids),path)
    f=Path(path);f.write_text('\n'.join(l.rstrip()for l in f.read_text().splitlines())+'\n')
def inspect(path):
    solids=cq.importers.importStep(path).solids().vals()
    assert len(solids)==218
    seen={};base=key=False
    for s in solids:
        assert s.isValid()
        x,y,z=s.Center().toTuple()
        if z<0:
            assert abs(s.Volume()-2*114**2*math.pi)<1e-4
            base=True;continue
        if math.hypot(x,y)<20:
            assert abs(x)+abs(y-11)+abs(s.Volume()-84)<1e-5
            key=True;continue
        i=round(math.atan2(x,y)*6/math.pi)%12
        j=round((math.hypot(x,y)-25)/5)
        u,v=xy(i,j);h=round(z/2)
        assert abs(x-u)+abs(y-v)+abs(z-2*h)+abs(s.Volume()-math.pi*1.65**2*4*h)<1e-5
        seen[i,j]=h
    # Decode by binary addition without the ternary formula.
    start,w=PROGRAMS['Six'];V=[x+1 for x in start];R=[]
    for i in range(12):
        R.append(V[0])
        for j,(a,b)in enumerate(moves(w)):
            assert V[a]!=V[b]
            V[b]^=V[a]
            assert V[b]==seen[i,j]
    assert base and key and len(seen)==216 and full(R) and V==[x+1 for x in start]
    print('STEP 218 valid solids, 216 decoded positive writes, 9 pairs and complete return')
if len(sys.argv)==1:
    build('plates/Orbit.step');inspect('plates/Orbit.step')
else:inspect(sys.argv[1])
