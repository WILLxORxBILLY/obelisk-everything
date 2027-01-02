"""Generate a direct-drive mechanical research fixture. mm. All exports from the same solids."""
import os,json,csv,math
from pathlib import Path
import cadquery as cq
from plan import *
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
assy=cq.Assembly(name="Travel")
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
# Universal bed can accept all four program inserts of either optional type.
mount=[polar(19,45+i*90) for i in range(4)]
leg=[polar(240,i*90) for i in range(4)]
bed=ring(0,0,254,12,0,6)
fasteners=[]
for j in range(4):
    for k,(poly,pts) in panel(90*j).items():
        fasteners+=pts
bed=bore(bed,fasteners+mount,3.4)
bed=bore(bed,leg,6.6)
add(bed,"Bed",white);export(bed,"Bed",True)
for k in cams:
    poly,pts=guide(k)
    guidebody=cq.Workplane('XY',origin=(0,0,6)).polyline(poly).close().extrude(6)
    guidebody=bore(guidebody,pts,2.5)
    export(guidebody,k,True)
    for j,n in layout():
        if n==k:add(spin(guidebody,90*j),k+str(j),{'pair':green,'target':coral,'pending':ochre}.get(k,navy))
# Bearing shell, two independently replaceable bearings and drive extension.
shell=ring(0,0,26,8,-32,32)
for z in [-32,-7]:shell=shell.cut(disk(0,0,11,z,7))
shell=bore(shell,mount,2.5)
add(shell,'Housing',steel);export(shell,'Housing')
for i,z in enumerate([-32,-7]):add(ring(0,0,11,4,z,7),'Bearing'+str(i),navy)
add(disk(0,0,4,-60,95),'Shaft',steel)
add(ring(0,0,6,4.1,0,15),'Spacer',ochre)
add(ring(0,0,6,4.1,-34,2),'Shim',pale)
def collar(z):
    s=ring(0,0,10,4.01,z,10)
    return s.cut(cq.Workplane('XZ',origin=(0,0,z+5)).circle(1.65).extrude(12))
add(collar(-44),'LowerStop',navy);export(collar(-44),'LowerStop')
# Assemble at the F read port of arm A in sector 0 and arm B in sector 2.
az=82
beam=box(-232,232,-19,19,15,6).union(disk(0,0,11,21,13))
beam=bore(beam,[(0,0)],8.02)
beam=beam.cut(cq.Workplane('XZ',origin=(0,0,28)).circle(1.65).extrude(14))
rails=[(84,172,'N'),(181,231,'R')]
for side in [-1,1]:
    for c in centers:beam=slot(beam,side*(c+4),0,18 if c==148 else 15,6.4)
    for l,r,k in rails:
        beam=bore(beam,[(side*x,y) for x in [l+5,r-5] for y in (-11,11)],3.4)
add(spin(beam,az),'Beam',navy);export(beam,'Beam')
for l,r,k in rails:
    rail=bore(box(l,r,7.2,15,21,5.6),[(l+5,11),(r-5,11)],3.4)
    cover=bore(box(l,r,-15,15,26.6,2),[(x,y) for x in [l+5,r-5] for y in (-11,11)],3.4)
    if k=='N':cover=slot(cover,161,0,20,7)
    export(rail,k+'Rail',True);export(cover,k+'Lid',True)
    for i in range(2):
        a=az+180*i
        add(spin(rail,a),k+'a'+str(i),steel)
        add(spin(rail.mirror('XZ'),a),k+'b'+str(i),steel)
        add(spin(cover,a),k+'Cover'+str(i),(.66,.89,.88,.38))
n=bore(box(92,164,-7,7,21.1,5),[(108,0),(148,0)],4.98)
n=bore(n,[(157,0)],4.98)
r=bore(box(187,219,-7,7,21.1,5),[(202,0)],4.98)
flag=bore(box(152,217,-6,6,30.1,2),[(157,0)],5.02)
for y in (-3,3):flag=flag.cut(box(200,204,y-1.25,y+1.25,30,3))
for key,rec in [('N',n),('R',r),('Flag',flag)]:export(rec,key,True)
for i in range(2):
    a=az+180*i
    dx=8*i
    def put(s,key,c):add(spin(s,a),key+str(i),c)
    put(n.translate((dx,0,0)),'N',green);put(r,'R',ochre)
    put(flag.translate((dx,0,0)),'Flag',coral)
    put(disk(157+dx,0,2.49,21.1,11),'Post',pale)
    for c in centers:
        if c==148 and not i:continue
        put(disk(c+(dx if c!=202 else 0),0,2.49,8.1,18),'Pin'+str(c)+'_',steel)
assy.export(str(out/'IX.step'))
with open(out/'installation.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['solid','xmin','ymin','zmin','xmax','ymax','zmax','volume_mm3'])
    for k,s in parts:
        b=s.BoundingBox()
        w.writerow([k]+[round(v,5) for v in [b.xmin,b.ymin,b.zmin,b.xmax,b.ymax,b.zmax,s.Volume()]])
print(len(parts),'solids in the F assembly')
