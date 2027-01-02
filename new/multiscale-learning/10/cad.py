"""Generate a direct-drive mechanical research fixture. mm. All exports from the same solids."""
import os,json,csv,math
from pathlib import Path
import cadquery as cq
def polar(r,t):return r*math.cos(math.radians(t)),r*math.sin(math.radians(t))
out=Path("mechanism")
out.mkdir(exist_ok=True)
def disk(x,y,r,z,h):
    return cq.Workplane("XY",origin=(x,y,z)).circle(r).extrude(h)
def box(x0,x1,y0,y1,z,h):
    return cq.Workplane("XY",origin=((x0+x1)/2,(y0+y1)/2,z)).rect(x1-x0,y1-y0).extrude(h)
def bore(s,pts,d):
    return s.cut(cq.Workplane('XY',origin=(0,0,-70)).pushPoints(pts).circle(d/2).extrude(140))
def slot(s,x,y,d,w,z=14):
    return s.cut(cq.Workplane('XY',origin=(x,y,z)).slot2D(d,w).extrude(25))
def ring(x,y,r,r0,z,h):return disk(x,y,r,z,h).cut(disk(x,y,r0,z-1,h+2))
def spin(s,a):return s.rotate((0,0,0),(0,0,1),a)
def export(s,name,flat=False):
    assert s.val().isValid(),name
    cq.exporters.export(s,str(out/(name+'.step')))
    if flat:
        # The outline is the top-face XY projection. Machining depth is in BUILD.md.
        w=s.faces('>Z').wires()
        cq.exporters.export(w,str(out/(name+'.dxf')))
parts=[]
assy=cq.Assembly(name="Triple")
def add(s,key,col):
    assert s.val().isValid(),key
    parts.append((key,s.val()))
    assy.add(s,name=key,color=cq.Color(*col))
navy=(.1,.22,.29)
ochre=(.91,.56,.14)
green=(.02,.53,.44)
pale=(.77,.81,.81)
coral=(.79,.24,.13)
white=(.98,.97,.89)
steel=(.38,.45,.5)
a=100/math.sqrt(2)
bed=bore(box(-90,280,-94,94,0,12),[(x,0) for x in (0,100,200)],16)
bed=bore(bed,[(x,y) for x in (-80,270) for y in (-84,84)],6.6)
add(bed,'Bed',white);export(bed,'Bed',True)
for x,z,key in [(0,14,'D'),(100,23,'L'),(200,44,'H')]:
    add(ring(x,0,8,4.03,0,z-2),'Sleeve'+key,steel)
    add(ring(x,0,8,4.2,z-2,2),'Pad'+key,navy)
    top={0:20,100:41,200:52}[x]
    add(disk(x,0,4,-5 if x else -19,top+(5 if x else 19)),'Shaft'+key,steel)
    add(ring(x,0,8,4,-4.9,4.8),'Collar'+key,steel)
def crank(angles):
    s=disk(0,0,13,0,6)
    for deg in angles:
        u=box(0,a,-8,8,0,6).union(disk(a,0,8,0,6))
        s=s.union(spin(u,deg))
    return bore(bore(s,[(0,0)],8),[polar(a,t) for t in angles],5)
for x,z,ang,name,col in [(0,14,[-60,60,180],'Driver',navy),(100,35,[-45],'Carry',ochre)]:
    s=crank(ang)
    export(s,name,True)
    add(s.translate((x,0,z)),name,col)
    for i,t in enumerate(ang):
        u,v=polar(a,t)
        add(disk(x+u,v,2.5,z,18),'Pin'+name+str(i),coral)
s=ring(0,0,64,4,0,8)
w=2.8
lip=w+20*.55
poly=[(24,-w),(55,-w),(75,-lip),(75,lip),(55,w),(24,w)]
for k in range(4):
    tool=cq.Workplane('XY',origin=(0,0,-1)).polyline(poly).close().extrude(10)
    s=s.cut(spin(tool,45+90*k))
export(s,'Cross',True)
for x,z,name,col in [(100,23,'Low',green),(200,44,'High',navy)]:
    add(s.translate((x,0,z)),name,col)
    # Painted radial fiducial, nominal 0.05 mm film.
    add(box(x-2,x+2,15,58,z+8,.05),'Mark'+name,white)
assy.export(str(out/'X.step'))
with open(out/'installation.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['solid','xmin','ymin','zmin','xmax','ymax','zmax','volume_mm3'])
    for k,s in parts:
        b=s.BoundingBox()
        w.writerow([k]+[round(v,5) for v in [b.xmin,b.ymin,b.zmin,b.xmax,b.ymax,b.zmax,s.Volume()]])
print(len(parts),'solids')
