"""Parametric inspection model in mm. Z up, origin on the bottom of the main deck."""
import cadquery as cq, math,json,sys
W=cq.Workplane
def point(i):
 j=i if i<7 else 7
 t=math.pi*j/4
 return (round(79*math.sin(t),6),round(79*math.cos(t),6))if i!=7 else(0,0)
xy=list(map(point,range(9)))
def ring(r,h,d=0,z=0):
 a=W('XY',origin=(0,0,z)).circle(r)
 return (a.circle(d)if d else a).extrude(h)
deck=ring(111,8).edges('%Circle').chamfer(1).faces('>Z').workplane().pushPoints(xy).hole(32)
deck=deck.faces('>Z').workplane().pushPoints([(101*math.sin(i*math.pi/4+math.pi/8),101*math.cos(i*math.pi/4+math.pi/8))for i in range(8)]).cboreHole(4,8,3)
parts=[
 ('deck',deck,'273849',0),
 ('base',ring(108,4,100,-4).edges('%Circle').chamfer(.5),'081521',0),
 ('trim',ring(111,.8,108,-.8),'c68b51',0),
 ('scale',ring(52,.6,51,8),'e7b87a',0),
 ('inner',ring(49,.6,48.6,8),'799cb1',0),
 ('socket',ring(15.8,14,11,-3).edges('%Circle').chamfer(.45),'678094',1),
 ('flange',ring(21,4,16,8).edges('%Circle').chamfer(.7),'9cabb4',1),
 ('sleeve',ring(15.8,7,11,11).edges('%Circle').chamfer(.6),'182432',2),
 ('pin',ring(10.8,23,0,-3).edges('%Circle').chamfer(.6),'b17b45',2),
 ('crown',ring(18,3,11,18).edges('%Circle').chamfer(.5),'edb471',3),
 ('bezel',ring(17,2,10.9,21).edges('%Circle').chamfer(.45),'21364a',3),
 ('cap',ring(10.8,3,0,20).edges('%Circle').chamfer(.6),'19283b',3)]
if '--check'in sys.argv:
 solids=cq.importers.importStep('Roster.step').solids().vals()
 assert len(solids)==68 and all(s.isValid() for s in solids)
 vol=sum(p.val().Volume()*(9 if k else 1)for name,p,c,k in parts)
 assert abs(sum(s.Volume() for s in solids)-vol)<.001
 print('68 valid STEP solids · mm³',round(vol,3));sys.exit()
A=cq.Assembly(name='Nine');out=[]
for name,p,c,k in parts:
 assert p.val().isValid()
 pts,tri=p.val().tessellate(.1,.15)
 out.append([name,c,k,[round(v,4)for q in pts for v in q.toTuple()],[v for q in tri for v in q]])
 for i,(x,y) in enumerate(xy if k else [(0,0)]):
    A.add(p,name=name+str(i),loc=cq.Location((x,y,0)),color=cq.Color(*[v/255 for v in bytes.fromhex(c)]))
A.export('Roster.step')
json.dump([xy,out],open('mesh.json','w'),separators=(',',':'))
