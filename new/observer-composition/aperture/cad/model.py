"""Parametric Obelisk classroom relief. Coordinates are millimetres, z-up."""
from pathlib import Path
from functools import lru_cache
from dataclasses import dataclass, asdict
import itertools, math, json, sys, re
import cadquery as cq
from cadquery import Workplane as WP

@dataclass(frozen=True)
class Dimensions:
    width:float=304
    depth:float=204
    rail_pitch:float=28.5
    stud_pitch:float=46
    row_pitch:float=28
    letter_pitch:float=12.5
    plate_bottom:float=8
    deck:float=11
    access_radius:float=8

P=Dimensions()
W,H=P.width,P.depth
Z=P.deck
color=dict(ink='102738',body='1d3847',deep='0c1c27',paper='f6f4ed',stone='d9e1dc',
           silver='a7b8bf',mint='9cdace',teal='00857c',ochre='df6431',gold='ce9b50',
           light='ffffff',copper='ae613b',grey='52717b',tan='f4dbad')
assy=cq.Assembly(name='Observer_45')
models={};meshes={};parts=[];labels=[]
@lru_cache(None)
def block(w,d,h,r=1,ch=.2):
    box=WP('XY').box(w,d,h,centered=(True,True,False))
    if r:box=box.edges('|Z').fillet(r)
    if ch:box=box.faces('>Z or <Z').edges().chamfer(ch)
    return box
@lru_cache(None)
def disk(r,h,ch=.2,hole=0):
    ring=WP('XY').circle(r)
    if hole:ring=ring.circle(hole)
    ring=ring.extrude(h)
    if ch:ring=ring.faces('>Z or <Z').edges().chamfer(ch)
    return ring
@lru_cache(None)
def poly(points,h):
    return WP('XY').polyline(points).close().extrude(h)
def add(name,obj,x,y,z,c,layer):
    key=next((n for n,o in models.items() if o is obj),None)
    if key is None:
        key='part%02d'%len(models);models[key]=obj
    # Store one tessellation per unique shape for the studio render.
    rgb=[int(color[c][i:i+2],16)/255 for i in (0,2,4)]
    rgb=[u/12.92 if u<.04045 else ((u+.055)/1.055)**2.4 for u in rgb]
    assy.add(obj,loc=cq.Location(cq.Vector(x,y,z)),color=cq.Color(*rgb),name=name)
    parts.append(dict(id=name,model=key,origin=(x,y,z),finish=c,level=layer))
def text(s,x,y,z,h,c='ink',style='bold',layer=1,align='CENTER',spacing=1):
    labels.append(dict(body=s,origin=(x,y,z+.04),height=h,finish=c,font=style,align=align,level=layer,spacing=spacing))

# Structural sandwich. Blade-shaped fastener recesses use real negative volume.
for i,(x,y) in enumerate(itertools.product([14-W/2,W/2-14],[14-H/2,H/2-14])):
    add('Foot_%d'%i,disk(7.8,2,.45),x,y,0,'deep',0)
add('Chassis',block(W,H,4.5,10,.7),0,0,2,'ink',0)
add('Reveal',block(W-2,H-2,1.5,9,.25),0,0,6.5,'gold',0)
add('Deck',block(W-2,H-2,Z-P.plate_bottom,9,.6),0,0,P.plate_bottom,'paper',1)
bolt=disk(3.35,1.35,.2).faces('>Z').workplane().slot2D(4.35,.93,35).cutBlind(-.65)
for i,(x,y) in enumerate(itertools.product([10-W/2,W/2-10],[10-H/2,H/2-10])):
    add('Head_%d'%i,bolt,x,y,Z,'silver',2)
# E panel
add('E_bank_rail',block(270,35,1.7,4,.32),0,73,Z,'ink',2)
text('ORIGINAL  E',-125,77,Z+1.7,4.2,'paper','bold',2,'LEFT',1.2)
text('8  /  INPUT GRADES',-125,67.5,Z+1.7,2.65,'mint','mono',2,'LEFT')
for i in range(8):
    x=-78+P.rail_pitch*i
    add('E_bezel_%d'%i,block(23.7,21,1.8,3,.36),x,75,Z+1.7,'grey',3)
    add('E_grade_%03d'%2**i,block(21.5,18.8,4,2.5,.8),x,75,Z+3.5,'paper',4)
    text(str(2**i),x,75,Z+7.5,6.1,'ink','bold',4)
    text('%02d'%i,x,60.8,Z+1.7,2.6,'stone','mono',2)
# Marked slot sequence is a row of snapshots, never simultaneous users.
text('TRANSFER',-132,43,Z,5.15,'ink','bold',1,'LEFT',1.15)
text('100  BY  64',-132,33,Z,3.2,'grey','mono',1,'LEFT')
for k,y in enumerate([22,22-P.row_pitch]):
    text('SLOT  %d'%(k+1),-132,y,Z,4.25,'ink','bold',1,'LEFT',1.1)
text('PAYLOAD',-132,-17,Z,2.9,'grey','mono',1,'LEFT')
text('128  →  164',-132,-23,Z,3.6,'ochre','bold',1,'LEFT')
states=[(36,64),(100,64),(100,36),(100,64),(36,64)]
x0=-68
for i,g in enumerate(states):
    x=x0+i*P.stud_pitch
    title=['OPEN','WRITE 1','ACT HERE','UNDO 2','UNDO 1'][i]
    text(title,x,43,Z,3.55,'ochre' if i==2 else 'grey','bold',1,spacing=1.12)
    if i==2:
        add('Visit_frame',block(31,55,.85,6,.18),x,8,Z,'tan',2)
    for k,n in enumerate(g):
        level=Z+(.85 if i==2 else 0)
        y=22-k*P.row_pitch
        c={36:'ochre',64:'teal',100:'ink'}[n]
        base='Snapshot_%d_Slot_%d'%(i,k+1)
        add(base+'_mount',disk(11.5,1.7,.3),x,y,level,'gold' if n==36 else 'silver',3)
        add(base+'_rim',disk(10.2,1.5,.25),x,y,level+1.7,'deep',3)
        add(base+'_grade_%d'%n,disk(9.5,3.8,.75),x,y,level+3.2,c,4)
        text(str(n),x,y,level+7,5.6,'light','bold',4)
        if i<4:
            # Each arrow denotes one column transition. The tip points right.
            a=P.stud_pitch/2-17
            arrow=poly(((-a,-.55),(a-2.9,-.55),(a-2.9,-2.1),(a,0),(a-2.9,2.1),(a-2.9,.55),(-a,.55)),.6)
            add(base+'_next',arrow,x+P.stud_pitch/2,y,Z,'grey' if n==states[i+1][k] else 'ochre',2)
# Order comparison. The open ring is deliberately unconnected to any path.
add('Routes_plate',block(270,62,1.6,4,.38),0,-61,Z,'body',2)
L=Z+1.6
text('ORDERS',-125,-45,L,4.6,'paper','bold',2,'LEFT',1.2)
text('X  =  128',-125,-56,L,3.35,'mint','mono',2,'LEFT')
text('ONE MISS',-125,-70,L,3.1,'paper','mono',2,'LEFT')
text('AT  E',-125,-78,L,3.1,'gold','mono',2,'LEFT')
add('Input_collar',disk(7.2,1.65,.28),-77,-61,L,'silver',3)
add('Input_chip',disk(6.25,3.3,.5),-77,-61,L+1.65,'paper',4)
text('X',-77,-61,L+4.95,5,'ink','bold',4)
scripts=['ABCDEBCDA','CBADEBADC']
text('RETAINED',76,-36,L,2.5,'mint','mono',2)
for i,s in enumerate(scripts):
    channel='UV'[i]
    c=['teal','ochre'][i]
    y=-48-26*i
    b=1-2*i
    # One tapered stroke per branch plus its backing rail.
    add('Leader_'+channel,poly(((-70,-61+3*b),(-70,-61+6*b),(-61,y+1.5*b),(-59,y+1.5*b),(-59,y-1.5*b),(-61,y-1.5*b)),.6),0,0,L,'gold',2)
    add('Path_'+channel,block(116,16,1.3,2.1,.25),0,y,L,c,3)
    for j,a in enumerate(s):
        x=(j-4)*P.letter_pitch
        add('Call_%s%d_%s'%(channel,j+1,a),block(10.7,12.5,2.6,1.8,.48),x,y,L+1.3,'gold' if a=='E' else 'paper',4)
        text(a,x,y,L+3.9,4.85,'ink','bold',4)
    add('Tag_bracket_'+channel,block(22.8,16.2,2.1,2.4,.38),76,y,L,'deep',3)
    add('Tag_'+channel,block(20.4,13.8,3.15,1.7,.42),76,y,L+2.1,c,5)
    text('t'+str(i),76,y,L+5.25,5.7,'light','mono',5)
add('Open_reference',disk(13,3.25,.48,P.access_radius),112,-61,L,'gold',3)
text('?',112,-61,L,8,'paper','bold',2)
text('COMBINE',112,-82,L,3.3,'paper','bold',2,spacing=1.08)
text('01    /    OBELISK      +      OBSERVER   45',-126,-97,Z,2.65,'grey','mono',1,'LEFT')
text('TEACHING RELIEF     /     E',127,-97,Z,2.65,'grey','mono',1,'RIGHT')

def test_logic():
    B=lambda x,y:sum((r&y).bit_count() for i,r in enumerate((22,41,73,134,97,146,148,104))if (x>>i)&1)%2
    T=lambda a,x:x^(a*B(a,x))
    assert T(64,100)==36
    a,b=states[0]
    for j,post in enumerate(states[1:]):
        if j in (0,3):a=T(b,a)
        else:b=T(a,b)
        assert (a,b)==post
    assert T(states[2][1],128)==164 and T(36,164)==128
    for script in scripts:
        x=128
        for a in script:
            h=(36,96,67,99,100)['ABCDE'.index(a)]
            assert B(x,h)==(a!='E')
            x=T(h,x)
        assert x==128
    return True

def make(folder):
    test_logic()
    folder.mkdir(exist_ok=True,parents=True)
    assert len(set(t['id']for t in parts))==len(parts)
    for key,o in models.items():
        assert o.val().isValid() and len(o.solids().vals())==1
        v,f=o.val().tessellate(.025,.16)
        meshes[key]=[[v.toTuple()for v in v],f]
    solids=[models[t['model']].val().translate(t['origin'])for t in parts]
    bounds=[s.BoundingBox()for s in solids]
    candidates=0
    for i,j in itertools.combinations(range(len(parts)),2):
        if all(min(getattr(bounds[l],a+'max')for l in (i,j))-max(getattr(bounds[l],a+'min')for l in (i,j))>1e-5 for a in 'xyz'):
            candidates+=1
            assert solids[i].intersect(solids[j]).Volume()<1e-5,(i,j)
    path=folder/'Aperture.step'
    assy.export(str(path),'STEP')
    path.write_text(''.join(line.rstrip()+'\n' for line in path.read_text().splitlines()))
    s=cq.importers.importStep(str(path))
    out=s.solids().vals()
    assert len(out)==len(parts) and all(o.isValid()for o in out)
    bbox=s.val().BoundingBox()
    print(bbox.xlen,bbox.ylen,bbox.zlen)
    assert all(abs(a-b)<1e-4 for a,b in zip([bbox.xlen,bbox.ylen,bbox.zlen],[W,H,18.85]))
    for a,b in zip(sorted(o.Volume()for o in solids),sorted(o.Volume()for o in out)):
        assert abs(a-b)<max(1e-6,1e-7*a)
    print(f'{len(parts)} valid single-solid components, {len(models)} distinct shapes. {candidates} overlapping boxes, zero positive-volume collisions.')
    (folder/'draw.json').write_text(json.dumps(dict(components=parts,colors=color,labels=labels,geometry=meshes)))
    (folder/'schedule.json').write_text(json.dumps(dict(params=asdict(P),grades=states,scripts=scripts,nmodels=len(models),solids=len(solids),volume=round(sum(a.Volume()for a in solids),4),components=parts),indent=2)+'\n')
if __name__=='__main__':make(Path(sys.argv[1])if len(sys.argv)>1 else Path('.'))
