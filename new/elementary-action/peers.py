"""Execute the published programs. Hash all eight scored read vectors on large cases."""
from pathlib import Path
import json,tempfile,hashlib,os,lzma,subprocess
assert __debug__
src=Path('source/blueprint')
def digest(b):return hashlib.sha256(b).hexdigest()
def run(name,body,h,n,width,q=None):
    assert digest(body)==h
    with tempfile.TemporaryDirectory() as tmp:
        f=Path(tmp)/(name+'.obl')
        f.write_bytes(body)
        a=subprocess.run([os.environ['B'],'run',f],check=True,stdout=subprocess.PIPE,timeout=420)
        r=json.loads(a.stdout)['payload']
    assert r['input']['source_sha256']==h
    t=r['result']
    assert t['all_satisfied'] and len(t['judgments'])==n
    obs={f'obs{k}':t['values'][f'obs{k}'] for k in range(8)}
    assert sum(map(len,obs.values()))==width
    actual=digest(json.dumps(obs,sort_keys=True).encode())
    if q:assert q==actual
    print('Blueprint 15',name,n,'judgments',width,'read positions',actual)
for row in (src/'collision.log').read_text().splitlines()[1:]:
    a=row.split()
    run(a[0],(src/(a[0]+'.obl')).read_bytes(),a[-1],int(a[-2]),int(a[-3]))
for file in ('guard.log','phase.log'):
    for row in (src/file).read_text().splitlines():
        a=row.split()
        run(a[0],lzma.decompress((src/(a[0]+'.obl.xz')).read_bytes()),a[-3],int(a[-4]),int(a[-5]),a[-1])
print('Blueprint scored reads recovered')
