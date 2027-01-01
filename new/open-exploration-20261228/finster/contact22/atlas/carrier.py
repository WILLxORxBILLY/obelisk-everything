"""GLB 2.0 demicube view with full five-vectors and directed contact levels in extras."""
from pathlib import Path
from itertools import product,combinations
from fractions import Fraction
import csv,struct,json,math
import numpy as np
assert __debug__
def unit(v):return v/np.linalg.norm(v)
vs=np.array([v for v in product([1,-1],repeat=5)if math.prod(v)==1]+[[7/17,23/17,1,1,1]])/np.sqrt(5.)
phi=np.arange(5)*(2*math.pi/5)
matrix=np.array([np.cos(phi),np.ones(5)/math.sqrt(2),np.sin(phi)])*math.sqrt(2/5)
assert np.allclose(matrix@matrix.T,np.eye(3)) and np.allclose((vs**2).sum(1),1)
XYZ=vs@matrix.T
raw=[d['hinge'] for d in csv.DictReader(open('../force/prices.csv')) if d['j']=='16']
U=np.array([float(Fraction(d)) for d in raw])
H=[i for i,x in enumerate(U) if .1<x<.2]
assert len(H)==3
objects=[];meshes=[];acc=[];views=[];blob=bytearray()
def array(A):
 data=np.array(A,dtype='<f4').reshape(-1,3)
 assert np.isfinite(data).all()
 pos=len(blob)
 blob.extend(data.tobytes())
 views.append(dict(buffer=0,byteOffset=pos,byteLength=data.nbytes,target=34962))
 acc.append(dict(bufferView=len(views)-1,componentType=5126,type='VEC3',count=len(data),min=data.min(0).tolist(),max=data.max(0).tolist()))
 return len(acc)-1
def submit(name,pos,norm,color,ex):
 a=array(pos);b=array(norm)
 meshes.append(dict(name=name,primitives=[dict(attributes=dict(POSITION=a,NORMAL=b),material=color)]))
 objects.append(dict(name=name,mesh=len(meshes)-1,extras=ex))
def ball(i,x):
 p=[];n=[];radius=.046 if U[i]>.1 else .03
 def at(a,b):
    s=2*np.pi*a/32;t=np.pi*(b/16-.5)
    return np.array([math.cos(s)*math.cos(t),math.sin(t),math.sin(s)*math.cos(t)])
 for a,b in product(range(32),range(16)):
    for dx,dy in ([(0,0),(0,1),(1,1)] if b!=15 else [])+([(0,0),(1,1),(1,0)]if b!=0 else []):
        h=at(a+dx,b+dy);p.append(x+h*radius);n.append(h)
 submit('site '+str(i),p,n,3 if i==16 else 1 if i==0 else 2 if i in H else 4 if U[i] else 0,
        dict(unitFiveVector=vs[i].tolist(),addedHinge=raw[i]))
def join(i,j,k):
 p=[];n=[];x,y=XYZ[i],XYZ[j]
 axis=unit(y-x);u=unit(np.cross(axis,np.eye(3)[np.argmin(abs(axis))]));v=np.cross(axis,u)
 for a in range(10):
    for t,d in [(0,0),(0,1),(1,1),(0,0),(1,1),(1,0)]:
        ang=(a+d)*math.pi/5;N=math.cos(ang)*u+math.sin(ang)*v
        p.append((x,y)[t]+N*(.011 if k else .0024));n.append(N)
 submit('link %d %d'%(i,j),p,n,k,dict(endpoints=[i,j]))
for i,x in enumerate(XYZ):ball(i,x)
for i,j in combinations(range(16),2):
 if np.dot(vs[i],vs[j])>0:join(i,j,1 if i==0 and j in H else 0)
for i in [0]+H:join(i,16,1)
assert len(objects)==101
materials=[dict(name=name,doubleSided=True,pbrMetallicRoughness=dict(baseColorFactor=rgb+[1],metallicFactor=.18,roughnessFactor=.45)) for name,rgb in [('even edges',[.08,.23,.3]),('obstruction',[1,.47,.09]),('medium',[.03,.8,.64]),('additional',[.86,.14,.06]),('light',[.37,.51,1])]]
doc=dict(asset=dict(version='2.0',generator='Obelisk 22 / Contact'),scene=0,scenes=[dict(nodes=list(range(len(objects))),name='Carrier and three minimum certificates')],nodes=objects,meshes=meshes,accessors=acc,bufferViews=views,buffers=[dict(byteLength=len(blob))],materials=materials,extras=dict(projection=matrix.tolist(),price='7/172',added=16))
h=json.dumps(doc,separators=(',',':')).encode();h+=b' '*((-len(h))%4)
data=struct.pack('<4sIIII',b'glTF',2,len(h)+len(blob)+28,len(h),0x4e4f534a)+h+struct.pack('<II',len(blob),0x004e4942)+blob
file=Path('Carrier.glb');file.write_bytes(data)
# Reopen serialized geometry, independently count every face and check winding.
b=file.read_bytes()
sig,version,size,l,j=struct.unpack_from('<4sIIII',b)
assert (sig,version,size,j)==(b'glTF',2,len(b),0x4e4f534a)
z=json.loads(b[20:20+l]);assert struct.unpack_from('<II',b,20+l)==(len(b)-28-l,0x004e4942)
def read(k):
 a=z['accessors'][k];m=z['bufferViews'][a['bufferView']]
 return np.frombuffer(b,dtype='<f4',offset=l+28+m['byteOffset'],count=a['count']*3).reshape(-1,3,3)
count=0
for node in z['nodes']:
 a=z['meshes'][node['mesh']]['primitives'][0]['attributes']
 x=read(a['POSITION']);n=read(a['NORMAL'])
 area=np.cross(x[:,1]-x[:,0],x[:,2]-x[:,0])
 assert np.all((area*n.mean(1)).sum(1)>0) and np.allclose((n*n).sum(-1),1)
 count+=len(area)
print(len(z['nodes']),'nodes',count,'oriented triangles, 17 unit vectors and 84 contact links')
