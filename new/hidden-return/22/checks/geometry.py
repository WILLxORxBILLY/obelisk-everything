"""Audit the shipped and regenerated assembly independently of STEP style ordering."""
import json,sys,struct,csv
import numpy as np
from pathlib import Path
import cadquery as cq
from PIL import Image
root=Path(sys.argv[1])
base=Path('cad')
for n in ['frame.json','mesh.json','parts.csv']:
    assert (base/n).read_bytes()==(root/n).read_bytes(),n
rows=list(csv.DictReader((base/'parts.csv').open()))
solids=cq.importers.importStep(str(base/'Transit.step')).val().Solids()
assert len(rows)==len(solids)==10 and all(s.isValid() for s in solids)
orig=cq.importers.importStep(str(root/'Transit.step')).val().Solids()
for a,b in zip(solids,orig):
    assert max(abs(x-y)for x,y in zip(a.Center().toTuple(),b.Center().toTuple()))<1e-6
    assert abs(a.Volume()-b.Volume())<1e-5
file=(base/'Transit.glb').read_bytes()
assert struct.unpack_from('<4sII',file)==(b'glTF',2,len(file))
n=struct.unpack_from('<I',file,12)[0]
obj=json.loads(file[20:20+n]);data=file[n+28:]
assert len(obj['nodes'])==len(obj['meshes'])==10
mesh={a[0]:a[1:]for a in json.load((base/'mesh.json').open())}
assert {v['name']for v in obj['nodes']}==set(mesh)=={r['id']for r in rows}
def read(idx):
    x=obj['accessors'][idx];v=obj['bufferViews'][x['bufferView']]
    assert 'byteStride' not in v
    dtype={5126:'<f4',5125:'<u4',5123:'<u2'}[x['componentType']]
    return np.frombuffer(data,dtype=dtype,count=x['count']*(3 if x['type']=='VEC3'else 1),offset=x.get('byteOffset',0)+v.get('byteOffset',0))
for node in obj['nodes']:
    name=node['name'];v,t=mesh[name];p=obj['meshes'][node['mesh']]['primitives'][0]
    actual=read(p['attributes']['POSITION']).reshape((-1,3))*1000
    want=np.array(v)[:,[0,2,1]]*np.array([1,1,-1])
    assert np.max(np.abs(actual[read(p['indices'])]-want[np.array(t).flatten()]))<.00003,name
for s in ['assembly','orthographic']:
    pic=Image.open(Path('atlas')/(s+'.png'))
    assert pic.size==(1680,1280)
    pic.verify()
print('10 STEP solids and GLB triangle coordinates verified. Two 1680 × 1280 plates.')
