"""Parametric, colored OCP assemblies for the causal diagrams. Units are display mm."""
import json,math,struct,sys
from pathlib import Path
import cadquery as cq
V=cq.Vector;S=cq.Solid
data=json.loads(Path('cases.json').read_text())['E']
out=Path(sys.argv[1]);out.mkdir(exist_ok=True,parents=True)
names=['P0','P1','P2','P3','P4','P5','A','X','J','W']
teal=cq.Color(.055,.72,.7);source=cq.Color(1,.41,.11)
steel=cq.Color(.57,.71,.78);edge=cq.Color(.14,.22,.3);ivory=cq.Color(.85,.915,.95)
for name in ['detour','equal','relay','shift','one']:
    ex=data[name];ops=ex['ops'];cuts=ex['cuts'][0]
    ids=set(sum(ops,[]))|{6,7,9}
    layout=[i for i in (6,7,9,8,3) if i in ids]
    assembly=cq.Assembly(name='Obelisk_'+name)
    def add(shape,id,color):
        assert shape.isValid()and len(shape.Solids())>0
        assembly.add(shape,name=id,color=color)
    def origin(x,i):return V(31.5*x,-layout.index(i)*22.5,0)
    def hue(k,i):return source if cuts[k]['path'][i]&64 else teal
    for i in layout:
        tag=names[i];exx=V(1,0,0);ez=V(0,0,1)
        for k in range(len(ops)+1):
            v=origin(k,i)
            grade,sign=cuts[k]['values'][i]
            part=f'{tag}_{k}_{"minus" if sign else "plus"}{grade}_'
            add(S.makeCylinder(3.36,8,v-exx*4,exx),part+'socket',edge)
            lips=[S.makeTorus(3.35,.47,v+exx*offset,exx)for offset in (-3.4,3.4)]
            add(cq.Compound.makeCompound(lips),part+'rims',steel)
            add(S.makeCylinder(3,1.1,v+ez*2.85,ez),part+'bezel',ivory)
            add(S.makeCylinder(2.65,.75,v+ez*3.95,ez),part+'key',hue(k,i))
            if k<len(ops):
                add(S.makeCylinder(1.65,23.5,v+exx*4,exx),part+'retain',hue(k,i))
                bands=[S.makeCylinder(1.91,.8,v+exx*d,exx)for d in (5,25.7)]
                add(cq.Compound.makeCompound(bands),part+'rings',steel)
    for k,(i,j) in enumerate(ops):
        p=origin(k,i)+V(1.4,0,4.7);q=origin(k+1,j)+V(-1.4,0,4.7)
        h=18.8+abs(q.y-p.y)*.17
        path=cq.Edge.makeBezier([p,p+V(0,0,h),q+V(0,0,h),q])
        shell=cq.Workplane('XY',origin=p).circle(.99).sweep(cq.Wire.assembleEdges([path]),isFrenet=True).val()
        lab=f'Step{k+1}_{names[i]}_to_{names[j]}'
        add(shell,lab,hue(k,i))
        add(S.makeCone(2.15,.9,4.3,path.positionAt(.52),path.tangentAt(.52)),lab+'_direction',hue(k,i))
    target=str(out/name)
    assembly.export(target+'.step',exportType='STEP')
    assembly.export(target+'.glb',exportType='GLTF',tolerance=.09,angularTolerance=.2)
    chk=cq.importers.importStep(target+'.step').val()
    n=len(assembly.toCompound().Solids())
    assert chk.isValid() and len(chk.Solids())==n
    raw=Path(target+'.glb').read_bytes()
    assert struct.unpack_from('<4sII',raw)==(b'glTF',2,len(raw))
    l=struct.unpack_from('<I',raw,12)[0]
    g=json.loads(raw[20:20+l]);assert len(g['meshes'])>=len(ops)*2
    print(name,'valid STEP solids',n,'GLB meshes',len(g['meshes']),flush=True)
(out/'READ.txt').write_text("""Five annotated role diagrams in STEP and binary glTF. Choose detour and equal for the matched five-write pair. The x pitch of 31.5 display mm is one proposed write. Rails from top to bottom in the XY view are A, X, W and the optional fourth (J for relay, P3 for shift). Time runs toward +X. Each raised bridge points from actor to destination. Cones taper in the direction of use. Orange means a possible time-respecting path from the actor's current input. Turquoise carries other data. These are symbolic solids with embedding and touching parts, for visualization only. They do not model the dimensions, forces or construction of a physical device. Bank E, even entrance, no veto. See the atlas for values, active path labels and signs.
""")
