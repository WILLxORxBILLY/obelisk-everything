"""CAD for the educational bench. Lengths in mm. Local geometry instanced by name."""
import cadquery as c, json,os,math,sys
from pathlib import Path
base=Path(__file__).parent
out=Path(os.environ.get('GEOMETRY',base));out.mkdir(exist_ok=True,parents=True)
os.chdir(out)
# Palette sRGB, metallicity and roughness
pal={'hull':('243e50',.63,.32),'edge':('8da3ab',.78,.29),'light':('eff0df',.14,.23),
     'ceramic':('d8e3df',.38,.27),'carbon':('102331',.32,.32),'seal':('091721',.04,.38),
     'teal':('008c8a',.48,.23),'sea':('52e1c4',.30,.19),'gold':('e4a454',.76,.25),
     'amber':('ff8b35',.20,.29),'red':('cb523c',.2,.26),'screw':('d3d9d4',.92,.26),
     'chip':('114d55',.55,.31),'blue':('6eaee8',.41,.25),'ink':('172b39',.18,.3)}
A=c.Assembly(name='OBELISK_26')
parts=[]; shapes={};texts=[];solids={}
def box(x,y,z,r=0,b=0):
    a=c.Workplane('XY').box(x,y,z)
    if r:a=a.edges('|Z').fillet(r)
    if b:a=a.edges('not |Z').chamfer(b)
    return a
def disk(r,h,inside=0,b=0):
    a=c.Workplane('XY').circle(r)
    if inside:a=a.circle(inside)
    a=a.extrude(h).translate((0,0,-h/2))
    return a.edges('%CIRCLE').chamfer(b)if b else a
def put(g,id,material,pos,key,make):
    k=str(key);m=pal[material][0]
    if k not in solids:
        body=make().val()
        assert body.isValid() and body.Volume()>0,k
        solids[k]=body
    pos=list(pos)
    A.add(solids[k],name=id,loc=c.Location(c.Vector(*pos)),color=c.Color(*[int(m[j:j+2],16)/255 for j in (0,2,4)]))
    parts.append([g,id,material,pos,k])
def B(g,id,mat,x,y,z,w,d,h,r=.6,b=.16):
    put(g,id,mat,(x,y,z),('b',w,d,h,r,b),lambda:box(w,d,h,r,b))
def D(g,id,mat,x,y,z,r,h,ri=0,b=.1):
    put(g,id,mat,(x,y,z),('d',r,h,ri,b),lambda:disk(r,h,ri,b))
def mark(g,s,x,y,z,size=3,mat='light'):
    texts.append([g,s,x,y,z+.06,size,mat])
def fix(g,s,x,y,z):
    D(g,'cup_'+s,'carbon',x,y,z+.26,2.35,.52,b=.08)
    put(g,'hex_'+s,'screw',(x,y,z+1.01),'screw',lambda:disk(1.9,.98,b=.13).faces('>Z').workplane().polygon(6,2.1).cutBlind(-.54))
for i,(x,y)in enumerate([(-119,-66),(-119,66),(119,66),(119,-66)]):
    D(0,'foot%d'%i,'seal',x,y,2,8,4,b=.42)
B(0,'frame','hull',0,0,9,276,166,10,11,1.7)
B(0,'datum','edge',0,0,14.8,272,162,1.6,10,.35)
B(0,'deck','carbon',0,0,17.1,270,160,3,9,.55)
for j,x in enumerate([-128,128]):
 for i,y in enumerate([-72,72]):fix(0,'deck%d%d'%(j,i),x,y,18.6)
for i in range(36):
 B(0,'scale%d'%i,'edge',-120+i*3,-74,18.8,.52,3 if i%5 else 6,.4,.18,.06)
mark(0,'OBELISK     /     26',45,-73,18.6,5,'ceramic')
mark(0,'CUT    •    020',100,-73,18.6,3,'gold')
# Parallel copper return and data tracks. The lower deck is continuous.
for j,(y,d) in enumerate([(-62,1.6),(-58,.7),(65,1.4),(69,.7),(6.9,1),(5.1,1)]):
 B(0,'trace%d'%j,'gold' if j%2==0 else 'teal',-1,y,18.87,234,d,.54,.28,.08)
for i,x in enumerate([-111,-61,14,88,114]):
 for j,y in enumerate([-62,65]):D(0,'pad%d%d'%(i,j),'gold',x,y,19.55,2.3,.82,b=.1)
# Hardware on the base with individual insulator supports
def baseplate(g,x,y,w,d,mat='hull'):
    for i,dx in enumerate((-w/2+5,w/2-5)):
     for j,dy in enumerate((-d/2+5,d/2-5)):
        D(g,'standoff%d%d%d'%(g,i,j),'gold',x+dx,y+dy,21.3,3,5.4,b=.3)
        fix(g,'frame%d%d%d'%(g,i,j),x+dx,y+dy,28)
    B(g,'bed%d'%g,mat,x,y,26,w,d,4,4,.6)
baseplate(1,-110,3,32,112,'ceramic')
mark(1,'IN',-110,53,28,3.8,'ink')
for i,l in enumerate('ABCDE'):
 y=40-19*i
 B(1,'surround'+l,'carbon',-110,y,29.1,21,16,2.2,3,.38)
 D(1,'collar'+l,'gold',-110,y,30.86,7.2,1.32,b=.17)
 D(1,'act'+l,'teal' if i<4 else 'amber',-110,y,33.6,6.45,4.16,b=.65)
 mark(1,l,-110,y,35.68,6)
 D(1,'status'+l,'ink',-98,y,28.5,.93,1,b=.09)
# Capture stack
baseplate(2,-59,3,60,112)
mark(2,'SOURCE',-59,51,28,4.4)
for i in range(5):
 x=-59;y=10
 B(2,'spacer%d'%i,'edge',x,y,29+4*i,42,44,2,2,.15)
 B(2,'wafer%d'%i,'chip',x,y,31+4*i,50,51,2,2,.25)
 for j in range(10):
    B(2,'tooth%d_%d'%(i,j),'gold',x-20.25+4.5*j,y-23.8,32.25+4*i,2.65,3,.5,.28,.08)
B(2,'corebase','gold',-59,10,49,33,33,2,2,.4)
B(2,'processor','carbon',-59,10,51.5,31.5,31.5,3,2,.39)
mark(2,'452',-59,11,53,8.5,'sea')
mark(2,'ACTIONS',-59,2,53,2.7)
for j in range(9):
 B(2,'keypin%d'%j,'gold',-79+5*j,-32,30,3.2,13,4,.8,.3)
mark(2,'SEALED KEY',-59,-44,28,2.8)
# Cut palette plus trit cursor
baseplate(3,4,3,56,112,'ceramic')
mark(3,'LABEL',4,51,28,4,'ink')
B(3,'matrix','carbon',4,12,29.7,42,65,3.4,3,.3)
for j in range(28):
 x=4+(j%4-1.5)*9.5;y=39-j//4*9
 D(3,'ring%d'%j,'edge',x,y,31.95,3.65,1.1,b=.1)
 D(3,'label%d'%j,'amber' if j==7 else 'teal',x,y,33.28,3.1,1.56,b=.24)
mark(3,'28    /    CUT',4,-25,28,3.1,'ink')
for j in range(3):
 x=4+13*(j-1)
 D(3,'bezel%d'%j,'carbon',x,-37,29.5,5.8,3,b=.35)
 D(3,'trit%d'%j,['edge','sea','amber'][j],x,-37,31.8,4.8,1.6,b=.3)
 mark(3,['0','+','–'][j],x,-37,32.6,5,'ink')
# Test selectors
baseplate(4,81,33,88,52)
mark(4,'CONTEXT     /     20',81,52,28,3.7)
B(4,'socket','seal',81,30,29.7,76,30,3.4,2,.3)
for j in range(20):
 x=81+7.3*(j%10-4.5);y=37 if j<10 else 23
 B(4,'card%d'%j,'edge',x,y,35.4,5.7,12,8,.85,.4)
 B(4,'probe%d'%j,'amber' if j==8 else 'blue',x,y,40.45,5.6,11.9,2.1,.9,.25)
 mark(4,str(j+1),x,y,41.5,2.55,'ink')
# History and inverse wheel
baseplate(5,81,-24,88,58)
mark(5,'HISTORY',82,-3,28,3.5)
B(5,'rail','carbon',81,-16,29.5,78,15,3,1.4,.22)
for j in range(9):
 x=81+8.4*(j-4)
 B(5,'cell%d'%j,'sea' if j<9 else 'hull',x,-16,32.5,7.45,11,3,1,.42)
 mark(5,('ABCDEDCBA')[j],x,-16,34,4.3,'ink'if j<9 else 'ceramic')
D(5,'worm','gold',61,-37,29.6,11,3.2,b=.44)
D(5,'wheel','carbon',61,-37,32.1,9.7,1.8,b=.33)
for j in range(12):
 a=j*math.pi/6
 D(5,'notch%d'%j,'gold',61+7.1*math.cos(a),-37+7.1*math.sin(a),33.35,.72,.7,b=.04)
D(5,'wheelhub','screw',61,-37,34,4.4,2,b=.29)
mark(5,'RETURN',95,-39,28,4.1,'sea')
for j in range(7):
 B(5,'return%d'%j,'gold',78+5.5*j,-31,28.8,3.2,5,1.6,.6,.2)
print(len(parts),len(solids),'CAD parts / prototypes',flush=True)
# Interference tested on every pair with nonempty volume bounding-box overlap
def check():
    solids2=[solids[k].translate(tuple(pos))for g,i,m,pos,k in parts]
    bounds=[v.BoundingBox()for v in solids2];checks=0
    for j,b in enumerate(bounds):
        for i,a in enumerate(bounds[:j]):
            if all(min(getattr(a,x+'max'),getattr(b,x+'max'))-max(getattr(a,x+'min'),getattr(b,x+'min'))>1e-5 for x in 'xyz'):
                v=solids2[j].intersect(solids2[i]).Volume();checks+=1
                assert abs(v)<1e-5,(parts[i][1],parts[j][1],v)
    print('Interference test passed',checks,flush=True)
check()
for k,o in solids.items():
    vertices,faces=o.tessellate(.12,.25)
    shapes[k]=[[[round(v,4)for v in p.toTuple()]for p in vertices],faces]
Path('mesh.json').write_text(json.dumps(dict(pal=pal,parts=parts,texts=texts,shapes=shapes),separators=(',',':')))
A.export('Bench.step')
print('STEP export',Path('Bench.step').stat().st_size)
assert len(c.importers.importStep('Bench.step').solids().vals())==len(parts)
print('PASS STEP reimport')
