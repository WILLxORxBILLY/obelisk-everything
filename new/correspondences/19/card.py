"""An inspection disc for the low-to-high four bits at each logical seam. Millimetres."""
from pathlib import Path
import sys,math,os
sys.path.insert(0,str(Path(__file__).resolve().parent))
from endogenous import inspect
def layout():
    h,_=inspect(5,1);assert h[:9]==h[9:]
    holes=[(0,0,5),(0,48,1.25)]
    for j,z in enumerate(h[:9]):
        t=2*math.pi*j/9
        for i in range(4):
            r=16+i*8
            if z>>i&1:holes.append((r*math.sin(t),r*math.cos(t),2 if i==3 else 1.6))
    return holes
def make():
    import cadquery as cq
    from cadquery import Solid,Vector
    holes=layout()
    v=3*math.pi*(53**2-sum(r*r for x,y,r in holes))
    if '--write'in sys.argv:
        obj=Solid.makeCylinder(53,3).cut(*[Solid.makeCylinder(r,5,Vector(x,y,-1))for x,y,r in holes]).clean()
        assert obj.isValid() and len(obj.Solids())==1
        cq.exporters.export(obj,'Orbit.step',opt={'write_pcurves':True})
        path=Path('Orbit.step')
        path.write_bytes(b'\n'.join(r.rstrip(b' ') for r in path.read_bytes().split(b'\n')))
        obj.exportStl('Orbit.stl',tolerance=.04,angularTolerance=.16,relative=False)
    obj=cq.importers.importStep('Orbit.step').val()
    assert obj.isValid()and len(obj.Solids())==1 and abs(obj.Volume()-v)<1e-5
    circles=[e for e in obj.Edges()if e.geomType()=='CIRCLE'and abs(e.Center().z)<1e-6]
    assert sorted((round(e.Center().x,5),round(e.Center().y,5),round(e.radius(),5))for e in circles)==sorted((round(x,5),round(y,5),r)for x,y,r in holes+[(0,0,53)])
    print('STEP',cq.__version__,len(holes),'through holes, valid single solid, volume',round(v,6))
if __name__=='__main__':make()
