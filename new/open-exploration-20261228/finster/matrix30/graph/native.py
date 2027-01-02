"""Compile a deterministic decoder against the comparison bank."""
from pathlib import Path
from fractions import Fraction as F
from collections import Counter
import os,sys,runpy,json,tempfile,subprocess
assert __debug__
dictionary=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
assert [d['token'] for d in dictionary['entries']]==words
src=Path('../../coherence27/balanced/Six.obl').read_text().split('w10 =')[0]
assert src.count('produce(')==112
src+=''.join(f'read t{i} = change(live,b0{i})\n' for i in range(1,6))
src+="""
read tail = change(other(live,t3),other(live,t4))
read left = change(t1,other(live,tail))
read right = change(t2,other(live,tail))
read full = [live,t1,t2,t3,t4,t5]
read addr = [live,t1,t2,t3,t4]
read axis = [live,left,right,tail]
read out = [live,left,right,tail,t5]
prove covers(full,out)
prove covers(addr,axis)
prove force(tail,1,right,0)
prove force(tail,1,left,0)
refute covers(addr,out)
refute covers(out,addr)
refute covers(axis,t1)
refute covers(axis,t3)
refute covers(axis,t5)
"""
path=Path('Encoder.obl')
if '--write' in sys.argv:path.write_text(src)
assert path.read_text()==src
with tempfile.TemporaryDirectory()as d:v=runpy.run_path('../../frames/native.py')['check'](path,Path(d))
w=Counter(); paid=Counter()
for i,x in enumerate(v['live']):
    if x:
        q=tuple(v[f't{k}'][i] for k in range(1,6))
        w[q]+=1
        a,b,c=[v[n][i] for n in ('left','right','tail')]
        assert a+2*b+4*c==(4 if q[2]==q[3]==0 else q[0]+2*q[1])
        paid[a+2*b+4*c,q[-1]]+=1
assert len(w)==32 and set(w.values())=={2}
assert sorted(paid.values())==[6]*8+[8]*2
price=F(7,50)+8*sum(F(z,64)**2 for z in paid.values())
assert price-F(47,50)==F(1,80)
print('32 words and 32 live records x2. Signed counts',sorted(i//2 for i in paid.values()),'iid',price,'same draw',F(7,50)+8)
for N in (32,64,1024,32768):
    q,r=divmod(N,10)
    assert 8*(F(q,N)**2*(10-r)+F(q+1,N)**2*r)-F(4,5)==F(8*r*(10-r),10*N*N)>0
print('Four fixed sample sizes. Positive integral obstructions confirmed.')
