"""A Schlegel projection of Delta(2,5). Engineering dimensions in mm only."""
from experiment import *
import numpy as np
import cadquery as cq
import math,re,itertools,csv
from OCP.BRepExtrema import BRepExtrema_DistShapeShape
from OCP.STEPControl import STEPControl_Reader
from OCP.IFSelect import IFSelect_RetDone
from pathlib import Path
from collections import defaultdict
unit=60;radius=11;shaft=1.1;bore=1.3;depth=8.75;seat=9
def draw(out):
    o=Path(out);o.mkdir(exist_ok=True)
    T=np.array([[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]])*unit
    data=census()
    C=np.array([T[j-1]if i==0 else (T[i-1]+T[j-1])//4 for i,j in data['incidence']])
    assert all(sum(C[i]==0)==(0 if 0 in a else 2)for i,a in enumerate(data['incidence']))
    edges=[[i,j]for i,j in combinations(range(10),2)if b(M[i],M[j])]
    assert len(edges)==30
    def vec(v):return cq.Vector(*map(float,v))
    def cyl(pt,v,r,h):return cq.Solid.makeCylinder(r,h,vec(pt),vec(v))
    def direction(i,j):
        u=C[j]-C[i];return u/np.linalg.norm(u)
    def body(i):
        s=cq.Solid.makeSphere(radius,vec(C[i]),cq.Vector(1.12,.57,.319),angleDegrees1=-90)
        for j in range(10):
            if b(M[i],M[j]):
                u=direction(i,j);s=s.cut(cyl(C[i]+depth*u,u,bore,6))
        assert s.isValid() and len(s.Solids())==1
        return s.Solids()[0]
    pairs=[];parts=[];colors=[];names=[]
    ass=cq.Assembly(name='HR21')
    def add(n,s,c):
        parts.append(s);names.append(n);colors.append(c)
        ass.add(s,name=n,color=cq.Color(*[int(c[k:k+2],16)/255 for k in (0,2,4)]))
    for i,x in enumerate(M):add('Hub_'+str(x),body(i),'D87427' if i==0 else '008483' if i==1 else 'C0CFD4')
    for i,j in edges:
        u=direction(i,j);L=np.linalg.norm(C[j]-C[i])-2*seat
        add('Rod_%s_%s'%(M[i],M[j]),cyl(C[i]+seat*u,u,shaft,L),'D87427' if j==1 else '52697A')
        pairs.append([i,j,round(float(L),6)])
    path=o/'Stock.step'
    ass.export(str(path),exportType='STEP',mode='default')
    # Remove run-local XCAF creation times and arbitrary instance IDs.
    s=path.read_text()
    s=re.sub(r"\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d","2027-01-01T00:00:00",s)
    s=re.sub(r"[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}","00000000-0000-0000-0000-000000000000",s)
    path.write_text(''.join(x.rstrip()+'\n' for x in s.splitlines()))
    imported=cq.importers.importStep(str(path)).val().Solids()
    assert len(imported)==40 and all(s.isValid() for s in imported)
    err=max(abs(p.Volume(1e-5)-s.Volume(1e-5)) for p,s in zip(parts,imported))
    print("max volume delta %.7f mm3"%err)
    assert err<0.02
    def clear(i,j):
        # Spherical hubs and convex shaft envelopes give a fast certified lower bound for remote pairs.
        if i<10 and j<10:return np.linalg.norm(C[i]-C[j])-2*radius
        if i<10 and i not in edges[j-10]:
            u,v=edges[j-10];e=direction(u,v);w=C[i]-C[u]
            return np.linalg.norm(w-e*np.clip(w@e,0,np.linalg.norm(C[u]-C[v])))-radius-shaft
        a,b=imported[i],imported[j]
        x=BRepExtrema_DistShapeShape(a.wrapped,b.wrapped)
        assert x.IsDone()
        return x.Value()
    values=[]
    for i,j in combinations(range(40),2):
        v=clear(i,j)
        if v<0.19999:print(i,j,v,names[i],names[j],flush=True)
        values.append(v)
    print('STEP solids',len(imported),'pairs',len(values),'min gap bound %.6f'%min(values),'mm')
    assert min(values)>0.19999
    print('Loop-free stock incidences',len(edges),'cut lengths',Counter(row[-1] for row in pairs))
    with (o/'parts.csv').open('w')as f:
        w=csv.writer(f,lineterminator='\n');w.writerow(['id','color_sRGB','volume_mm3','start_hub','end_hub','cut_length_mm'])
        for i,p in enumerate(parts):
            w.writerow([names[i],colors[i],round(p.Volume(),4)]+(['','',''] if i<10 else [M[edges[i-10][0]],M[edges[i-10][1]],pairs[i-10][2]]))
    obj=dict(centers=C.tolist(),rods=pairs,radius=radius,shaft=shaft,bore=bore,depth=depth,seat=seat,gap=round(min(values),6))
    (o/'frame.json').write_text(json.dumps(obj,indent=1)+'\n')
    mesh=[]
    for i,s in enumerate(parts):
        v,t=s.tessellate(.04,.19)
        mesh.append([names[i],[[round(x,4)for x in p.toTuple()]for p in v],t])
    (o/'mesh.json').write_text(json.dumps(mesh,separators=(',',':'))+'\n')
if __name__=='__main__':
    import sys
    draw(sys.argv[1] if len(sys.argv)>1 else 'cad')
