"""Parametric incidence model, millimetres for fabrication reference only."""
import json,math,sys,itertools
from pathlib import Path
import cadquery as cq
from cadquery import Vector as V
from OCP.BRepExtrema import BRepExtrema_DistShapeShape as distance
z=json.load(open('results.json'))['chart'][2]
# H0 at centre. Outer nodes form a tetrahedron. The other six form an octahedron.
axes=[[0,0,0],[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]]
pts=[[sum(k)*(85 if i==0 else 22) for k in zip(axes[i],axes[j])]for i,j in z['V']]
# Coordinates shared with the viewer. Principal square lies in the yz plane.
def build():
    xyz=list(map(lambda p:V(*p),pts))
    store=[];links=[]
    assembly=cq.Assembly(name="PairFold_8")
    def add(s,name,color):
        assert s.isValid() and len(s.Solids())==1
        assembly.add(s,color=cq.Color(color),name=name)
        store.append((name,s))
    for i,p in enumerate(xyz):
        col='gold' if i in z['F'][12]['ring'] else 'turquoise' if i<4 else 'steelblue'
        add(cq.Solid.makeSphere(11,p,angleDegrees1=-90),'grade_'+str(z['G'][i]),col)
    for e,(i,j) in enumerate(z['E']):
        d=xyz[j]-xyz[i];L=d.Length;u=d.normalized()
        # Spherical end cuts seat exactly on both hubs. Midpoint collar is integral.
        tube=cq.Solid.makeCylinder(1.45,L,xyz[i],u)
        cap=cq.Solid.makeCylinder(2.8,7,xyz[i]+u*(L/2-3.5),u)
        bar=tube.fuse(cap).cut(store[i][1]).cut(store[j][1])
        add(bar,'side_%02d_actor_%d'%(e,z['G'][z['actor'][e]]),
            'orange' if e in z['F'][12]['sides'] else 'lightsteelblue')
        links.append([e,i,j,z['G'][i],z['G'][j],z['G'][z['actor'][e]],round(L,6)])
    clearance=1e6
    for (i,(_,a)),(j,(_,b)) in itertools.combinations(enumerate(store),2):
        d=distance(a.wrapped,b.wrapped).Value()
        if i<10<=j and i in z['E'][j-10]:
            assert d<1e-6 and abs(a.intersect(b).Volume())<1e-6
        else:
            assert d>0.01,(i,j,d)
            clearance=min(clearance,d)
    assembly.export('PairFold.step')
    assembly.export('PairFold.glb',tolerance=0.025,angularTolerance=.15)
    file=Path('PairFold.step')
    file.write_bytes(b'\n'.join(t.rstrip() for t in file.read_bytes().split(b'\n')))
    body=cq.importers.importStep('PairFold.step')
    assert len(body.solids().vals())==40
    v=sum(t.Volume() for _,t in store)
    assert abs(v-sum(t.Volume()for t in body.solids().vals()))<.001
    Path('parts.csv').write_text('side,i,j,start_grade,end_grade,actor,centre_distance_mm\n'+
                                    ''.join(','.join(map(str,row))+'\n' for row in links))
    print(json.dumps(dict(pts=pts,vertices=10,bars=30,contacts=60,otherPairs=720,
                         clearance_mm=round(clearance,5),volume_mm3=round(v,3),
                         version=cq.__version__),indent=1))
if __name__=='__main__':build()
