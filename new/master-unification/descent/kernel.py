"""Build the historical finite Lean dependency closure in an empty scratch directory."""
import subprocess as sp,sys,re,os
from pathlib import Path
from hashlib import sha256
assert __debug__
here=Path(__file__).resolve().parent
base='d92abba426b55635cc47e15e88d22c280556e9bf:'
dictionary='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/'
core='2-core-and-proofs/20261222-repo-obelisk-v6/core/'
dst=Path(sys.argv[1]).resolve()
dst.mkdir(exist_ok=True,parents=True)
os.environ['LEAN_PATH']=str(dst)
done=set()
def build(m):
    if m in done or m.split('.')[0] in ['Lean','Std','Init']:return
    assert m.split('.')[0] in ['Obelisk','ObeliskV6','UnifiedDots','Fundamental','ForceDictionary'],m
    done.add(m)
    rel=m.replace('.','/')+'.lean'
    src=base+(core if '.' in m else dictionary)+rel
    content=sp.check_output(['git','show',src],cwd=here)
    p=dst/rel
    p.parent.mkdir(exist_ok=True,parents=True)
    p.write_bytes(content)
    for i in re.findall(r'^(?:public )?import +([\w.]+)',content.decode(),re.M):build(i)
    print(m,sha256(content).hexdigest(),flush=True)
    if not p.with_suffix('.olean').exists():
        old=sp.run(['lean','-j2','-o',str(p.with_suffix('.olean')),rel],cwd=dst,stdout=sp.PIPE,stderr=sp.STDOUT)
        if old.returncode:print(old.stdout.decode()[:2000]);old.check_returncode()
for m in ['ForceDictionary','ObeliskV6.Bridges.PortNotions','ObeliskV6.Bridges.ConeSign']:build(m)
print('core Lean dependencies',len(done))
