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
assy=cq.Assembly(name="Wheel")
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
from machine import wiring
def save(name):
    global parts,assy
    assy.export(str(out/(name+'.step')))
    with open(out/(name+'.csv'),'w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['solid','xmin','ymin','zmin','xmax','ymax','zmax','volume_mm3'])
        for k,s in parts:
            b=s.BoundingBox()
            w.writerow([k]+[round(v,5) for v in [b.xmin,b.ymin,b.zmin,b.xmax,b.ymax,b.zmax,s.Volume()]])
    print(name,len(parts),'solids')
    parts=[];assy=cq.Assembly(name='Matrix')
# One axial sliding crank and one indexed cross. Wheel parity zero, driver withdrawn.
a=50/math.sqrt(2)
arm=box(-a,0,-4,4,0,4).union(disk(-a,0,4,0,4)).union(disk(0,0,8,0,4))
arm=arm.union(disk(0,0,5,-6,6)).union(disk(0,0,8,-7.5,1.5))
arm=bore(arm,[(-a,0)],2.5)
# Square sliding drive bore.
arm=arm.cut(box(-3.05,3.05,-3.05,3.05,-10,17))
add(arm,'Driver',navy);export(arm,'Driver',True)
add(box(-3,3,-3,3,-12,26),'Drive',steel)
add(disk(-a,0,1.25,0,10.5),'Pin',coral)
# Yoke tips engage the two cheeks of the spool.
for j,x in enumerate([-7,5.5]):
    add(box(x,x+1.5,-1,13,-5.8,5.6),'Fork'+str(j),ochre)
add(box(-7,7,12,16,-5.8,5.6).cut(box(-7.1,7.1,11.9,13,-6,6)),'Bridge',ochre)
s=ring(0,0,32,3,0,3)
w=1.4
lip=w+10*.55
poly=[(12,-w),(27.5,-w),(37.5,-lip),(37.5,lip),(27.5,w),(12,w)]
for k in range(4):
    tool=cq.Workplane('XY',origin=(0,0,-1)).polyline(poly).close().extrude(5)
    s=s.cut(spin(tool,45+90*k))
export(s,'Cross',True)
add(s.translate((50,0,13)),'Cross',green)
add(disk(50,0,3,6,21),'Spindle',steel)
add(ring(50,0,5.5,3.08,11,2),'Brake',pale)
# Arcs measured positive from the downward vertical. 0 is the blocking state.
def arcpoint(r,t):return polar(r,t-90)
def arc(wp,r,t,u):return wp.threePointArc(arcpoint(r,(t+u)/2),arcpoint(r,u))
q=cq.Workplane('XY').moveTo(*arcpoint(21,-23))
for j in (0,180):
    q=arc(q,21,j-23,j+23).lineTo(*arcpoint(13.5,j+67))
    q=arc(q,13.5,j+67,j+113)
    if not j:q=q.lineTo(*arcpoint(21,157))
read=bore(q.close().extrude(4),[(0,0)],6)
export(read,'Read',True)
add(read.translate((50,0,20)),'Read',ochre)
add(box(49,51,-34,-21,20.5,3),'Follower',coral)
save('Wheel')
# Matrix. All 48 index plates have the same two cuts, clocked by installation.
R=360
t=360/54
q=cq.Workplane('XY').moveTo(*arcpoint(R,-60-.43*t))
for j in (-60,0):
    q=q.lineTo(*arcpoint(R-7.5,j-.21*t))
    q=arc(q,R-7.5,j-.21*t,j+.21*t).lineTo(*arcpoint(R,j+.43*t))
    q=arc(q,R,j+.43*t,(-.43*t if j else 300-.43*t))
plate=bore(q.close().extrude(6),[(0,0)],40)
# Six lightening windows leave an uninterrupted outer band, web and hub.
path=cq.Workplane('XY',origin=(0,0,-1)).moveTo(*arcpoint(330,-28))
path=arc(path,330,-28,28).lineTo(*arcpoint(52,28))
window=arc(path,52,28,-28).close().extrude(8)
for j in range(6):plate=plate.cut(spin(window,j*60))
export(plate,'Program',True)
def level(n):return -26-18*n
def along(s):return s.rotate((0,0,0),(1,1,1),120)
def peg(x,z,y):
    return cq.Workplane('XZ',origin=(x,y,z)).circle(1.5).extrude(10)
for i,(a,b,c,k,l) in enumerate(wiring()):
    x=16*i
    add(along(spin(plate,-(k+.5)*t)).translate((x-3,0,R)),'Plate%02d'%i,navy if i%16<8 else green)
    add(box(x-2,x+2,-2,2,-466,466),'Rod%02d'%i,pale)
    for key,j in [('a',a),('b',b),('c',c)]:
        add(peg(x,level(j)-1.5,12 if key=='c' else -2),key+str(i),ochre if key=='c' else coral)
for i in range(24):
    z=level(i)
    add(box(-12,764,-15,-6,z+.35,6),'Stop%02d'%i,green)
    add(box(-12,764,6,15,z+.8,6),'Lift%02d'%i,ochre)
add(along(disk(0,0,19.9,0,792)).translate((-20,0,R)),'DrumAxle',steel)
save('Matrix')
# Optional pair-only head. A second stationary shoe reads the opposite phase.
add(read.translate((50,0,20)),'Read',ochre)
add(box(49,51,-34,-21,20.5,3),'Follower',coral)
add(box(63.5,76.5,-1,1,20.5,3),'Opposite',green)
save('DualRead')
from pivot import layout
R=200
t=360/27
def plate2(two):
    start=-8*t if two else 0
    q=cq.Workplane('XY').moveTo(*arcpoint(R,start-.43*t))
    for j in ([start,0] if two else [0]):
        q=q.lineTo(*arcpoint(R-7.5,j-.21*t))
        q=arc(q,R-7.5,j-.21*t,j+.21*t).lineTo(*arcpoint(R,j+.43*t))
        q=arc(q,R,j+.43*t,(-.43*t if j else 360+start-.43*t))
    return bore(q.close().extrude(6),[(0,0)],40)
options=[plate2(False),plate2(True)]
for j,plate in enumerate(options):export(plate,['Single','Double'][j],True)
for i,(slots,controls,dest) in enumerate(layout()):
    x=16*i
    plate=options[len(slots)-1]
    add(along(spin(plate,-(slots[0]+.5)*t)).translate((x-3,0,R)),'Plate%02d'%i,navy)
    add(box(x-2,x+2,-2,2,-466,466),'Rod%02d'%i,pale)
    for j in controls:
        add(peg(x,level(j)-1.5,-2),'Test%d_%d'%(i,j),green if j<16 else coral)
    add(peg(x,level(dest)-1.5,12),'Output%d'%i,ochre)
for i in range(24):
    z=level(i)
    add(box(-12,956,-15,-6,z+(.35 if i<16 else .85),6),'Stop%02d'%i,green)
    if i<8:add(box(-12,956,6,15,z+1.25,6),'Lift%02d'%i,ochre)
add(along(disk(0,0,19.9,0,984)).translate((-20,0,R)),'Axle',steel)
save('Pair')
