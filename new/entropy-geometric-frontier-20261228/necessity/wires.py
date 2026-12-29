"""Independently compare the native evaluation tables to the proof inputs."""
from pathlib import Path
import subprocess
import json
import sys
if not __debug__: raise RuntimeError('Enable assertions')
work=Path(sys.argv[1]).resolve()
def read(name):
    p=Path(__file__).resolve().with_name(name+'.obl')
    out=subprocess.check_output([work/'target/debug/obelisk-lang','run',p],cwd=work)
    r=json.loads(out)['payload']['result']
    assert r['all_satisfied']
    return r['values']

v=read('Oracle')
for i in range(16):
    a,b,x,y=[(i>>j)&1 for j in (3,2,1,0)]
    assert v['lost'][i]==(len({a,b,x,y})>1)
    assert v['mismatch'][i]==(x!=y)
v=read('Rows')
for i,(x,y) in enumerate(zip('0AA0BB1AA1BB','0A0BBB1A1BBB',strict=True)):
    assert v['left'][i]==(x=='A' and i not in [1,7])
    assert v['right'][i]==(y=='A' and i not in [1,7])
    assert v['normal'][i]==(x=='A') and v['light'][i]==(y=='A')
v=read('Sensor')
for i in range(512):
    assert v['h'][i]==((i>>6).bit_count()&1)
    assert v['g'][i]==((i & (i>>1) & 0x55).bit_count()&1)
    assert v['mix'][i]==v['g'][i]^v['h'][i]
print('Oracle 16, Rows 12, Sensor 512 all match. PASS')
