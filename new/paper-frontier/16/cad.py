"""Nine distinct closed-in-position trajectories. Millimetres are drawing units."""
import cadquery as cq
import math,json,sys
from pathlib import Path
from OCP.Geom import Geom_BSplineCurve
from OCP.TColgp import TColgp_Array1OfPnt
from OCP.TColStd import TColStd_Array1OfInteger,TColStd_Array1OfReal
from OCP.gp import gp_Pnt
from OCP.BRepBuilderAPI import BRepBuilderAPI_MakeEdge
W=json.load(open('stars.json'))['stars']['9']['spokes']
def pos(i):
    theta=math.pi*(i-1)/4
    return (28*math.cos(theta),28*math.sin(theta)) if i else (0,0)
def spline(paths):
    # Quartic Bezier each call. Compress consecutive straight runs.
    P=[];times=[0]
    for k,(a,b) in enumerate(zip(paths,paths[1:])):
        if a==b and k<len(paths)-2 and paths[k+2]==b:continue
        x,y=pos(a);u,v=pos(b);z=times[-1]
        if not P:P.append([x,y,z*16])
        for j,t in enumerate([0,.5,1,1],1):
            d=(8/3)*5.0/28 if j==2 else 0
            P.append([x+t*(u-x)-d*(v-y),y+t*(v-y)+d*(u-x),16*(z+(k+1-z)*j/4)])
        times.append(k+1)
    poles=TColgp_Array1OfPnt(1,len(P))
    for i,p in enumerate(P):poles.SetValue(i+1,gp_Pnt(*p))
    knots=TColStd_Array1OfReal(1,len(times));mult=TColStd_Array1OfInteger(1,len(times))
    for i,t in enumerate(times):
        knots.SetValue(i+1,t);mult.SetValue(i+1,5 if t in (0,len(W)) else 4)
    curve=Geom_BSplineCurve(poles,knots,mult,4,False)
    for i in range(2,len(times)):assert curve.RemoveKnot(i,3,1e-7)
    return cq.Edge(BRepBuilderAPI_MakeEdge(curve).Edge())
def run(dest):
    path=[list(range(9))]
    for i in W:
        t=path[-1][:]
        t[0],t[i+1]=t[i+1],t[0];path.append(t)
    assert path[0]==path[-1]
    solids=[]
    for label in range(9):
        seq=[p.index(label) for p in path]
        edge=spline(seq)
        x,y=pos(label)
        body=cq.Workplane("XY",origin=(x,y,0)).circle(.48).sweep(edge,normal=(0,0,1)).val()
        assert body.isValid() and len(body.Solids())==1
        solids.append(body)
    obj=cq.Compound.makeCompound(solids)
    cq.exporters.export(obj,str(dest))
    copy=cq.importers.importStep(str(dest)).val()
    assert len(copy.Solids())==9 and copy.isValid()
    print('STEP round trip, nine solids',round(copy.Volume(),2))
if __name__=='__main__':run(Path(sys.argv[1]))
