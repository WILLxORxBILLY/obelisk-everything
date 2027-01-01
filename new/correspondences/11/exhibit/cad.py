"""One watertight connected demonstrator and a named, coloured STEP assembly."""
from geometry import *
import cadquery as cq, json, itertools, math
from pathlib import Path
from cadquery import Vector as V, Solid
from OCP.STEPControl import STEPControl_Reader
parts=cq.Assembly(name='Obelisk_11')
pieces=[]
manifest={}
def put(obj,name,color):
    parts.add(obj,name=name,color=cq.Color(color))
    pieces.append(obj)
    manifest[name]=dict(volume=obj.Volume(),colour=color)
for h,p in points.items():
    put(Solid.makeSphere(10 if h==96 else 8,V(p),V(.321,.537,.788),angleDegrees1=-90),'axis_'+str(h),'goldenrod' if h==96 else 'slategray')
for a,b in itertools.combinations(points,2):
    k=a^b
    P,Q=V(points[a]),V(points[b]);D=(Q-P).normalized();L=(Q-P).Length
    R=radius(k)
    colour='teal' if k in (3,35) else 'darkorange' if k in (4,68) else 'lightsteelblue'
    def segment(h,r,t,d=D,p=P):
        return Solid.makeCylinder(r,h,p+d*t,d)
    beam=segment(L-10,R,5)
    for p,d in [(P,D),(Q,-D)]:
        beam=beam.fuse(segment(5,R+1.15,15,d,p),segment(1.45,R+1.0,21.25,d,p))
        if k in (4,68):beam=beam.fuse(segment(1.45,R+1,24,d,p))
    put(beam,'edge_%03d_%d_%d'%(k,a,b),colour)
    manifest[list(manifest)[-1]].update(endpoints=[a,b],length=L,diameter=2*R)
parts.export('Contact-assembly.step')
merged=pieces[0].fuse(*pieces[1:]).clean()
assert merged.isValid() and len(merged.Solids())==1
cq.exporters.export(merged,'Contact-solid.step',opt={"write_pcurves":True,"precision_mode":1})
merged.exportStl('Contact-solid.stl',tolerance=.035,angularTolerance=.11,relative=False)
for f in ['Contact-solid.step','Contact-assembly.step']:
    obj=cq.importers.importStep(f)
    count=len(obj.solids().vals())
    assert count==(1 if 'solid' in f else 15)
    assert all(v.isValid() for v in obj.vals())
    print(f,count,'valid solids')
import vtk
reader=vtk.vtkSTLReader();reader.SetFileName('Contact-solid.stl');reader.Update()
def filt(cls,inp):
    f=cls();f.SetInputConnection(inp.GetOutputPort());return f
top=filt(vtk.vtkFeatureEdges,reader)
top.ManifoldEdgesOff();top.FeatureEdgesOff();top.BoundaryEdgesOn();top.NonManifoldEdgesOn();top.Update()
assert top.GetOutput().GetNumberOfCells()==0
mesh=reader.GetOutput()
edge=filt(vtk.vtkExtractEdges,reader);edge.Update()
chi=mesh.GetNumberOfPoints()-edge.GetOutput().GetNumberOfCells()+mesh.GetNumberOfCells()
conn=filt(vtk.vtkPolyDataConnectivityFilter,reader);conn.SetExtractionModeToAllRegions();conn.Update()
print("regions, chi",conn.GetNumberOfExtractedRegions(),chi,mesh.GetNumberOfPoints(),mesh.GetNumberOfCells())
assert conn.GetNumberOfExtractedRegions()==1 and chi==-10
print('closed connected surface, Euler characteristic',chi,'genus 6, triangles',mesh.GetNumberOfCells())
Path('assembly.json').write_text(json.dumps(dict(units='mm',nodes=points,parts=manifest,solid_volume=merged.Volume(),bounds=mesh.GetBounds(),triangles=mesh.GetNumberOfCells(),euler=chi),indent=2)+'\n')
if __import__('os').environ.get("MESH_FOLDER"):
    folder=Path(__import__('os').environ["MESH_FOLDER"])
    folder.mkdir(exist_ok=True)
    for name,part in zip(manifest,pieces):
        part.exportStl(str(folder/(name+'.stl')),tolerance=.02,angularTolerance=.075,relative=False)
