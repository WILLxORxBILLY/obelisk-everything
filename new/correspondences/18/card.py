"""Machinable schedule plate. Coordinates are mm. Boolean truth controls holes."""
from pathlib import Path
import sys,math,os
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
def table():
    g=comb(5);rows=[]
    for x,v in cc_trials():
        state=[x,2];hits=[]
        for t,i in cc():
            a=state[1-t]if i<0 else unit(i)
            h=B(g,a,state[t]);hits.append(h)
            state[t]^=a*h
        assert state==[v,2]
        rows.append(hits)
    return rows
def X(j):return 7+j*4+3*(j>=16)+3*(j>=18)
def Y(i):return 133-i*4
def radius(j):return 1.50 if cc()[j][1]<0 else 1.05
def make():
    import cadquery as cq
    from cadquery import Solid,Vector
    rows=table()
    holes=[(X(j),Y(i),radius(j))for i,r in enumerate(rows)for j,b in enumerate(r)if b]
    v=3*(152*140-8-sum(math.pi*r*r for x,y,r in holes))
    if '--write'in sys.argv:
        base=cq.Workplane('XY').polyline([(0,0),(152,0),(152,140),(4,140),(0,136)]).close().extrude(3).val()
        obj=base.cut(*[Solid.makeCylinder(r,5,Vector(x,y,-1))for x,y,r in holes]).clean()
        assert obj.isValid() and len(obj.Solids())==1
        cq.exporters.export(obj,'Contacts.step',opt={'write_pcurves':True})
        path=Path('Contacts.step')
        path.write_bytes(b'\n'.join(r.rstrip(b' ') for r in path.read_bytes().split(b'\n')))
        obj.exportStl('Contacts.stl',tolerance=.04,angularTolerance=.16,relative=False)
    obj=cq.importers.importStep('Contacts.step').val()
    assert obj.isValid()and len(obj.Solids())==1 and abs(obj.Volume()-v)<1e-5
    circles=[e for e in obj.Edges()if e.geomType()=='CIRCLE'and abs(e.Center().z)<1e-6]
    assert sorted((round(e.Center().x,5),round(e.Center().y,5),round(e.radius(),5))for e in circles)==sorted(holes)
    print('STEP',cq.__version__,len(holes),'through holes, valid single solid, volume',round(v,6))
if __name__=='__main__':make()
