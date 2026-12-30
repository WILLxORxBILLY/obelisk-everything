"""Recover the actual native judgments and count ordered active hinges."""
from fractions import Fraction as Q
import sys,tempfile
from pathlib import Path
from collections import Counter
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
if not __debug__:raise SystemExit('enable assertions')
with tempfile.TemporaryDirectory(dir='.') as t:
    out=check(Path('../..')/'cross/wide/Modes.obl',Path(t))
U=[tuple(1-2*b for b in out[f'r{i}']) for i in range(16)]
assert len(set(U))==16 and all(len(v)==5 and sum(v)%4==1 for v in U)
n=Counter()
b=Q(0)
for u in U:
    for v in U:
        c=Q(sum(a*d for a,d in zip(u,v)),5)
        b+=u[0]*v[0]*(c**3-3*c/7)/256
        n[c,u[0]+v[0]]+=1
assert b==Q(16,875)>Q(1,1300)
assert sum(n.values())==256
assert n[Q(1,5),-2]==n[Q(1,5),2]==48 and n[Q(1,5),0]==64
assert Q(25,4)*Q(n[Q(1,5),-2],256)*Q(6,5)==Q(45,32)
print('B3/V',b,'exact price gain 45 rho/32')
for key,c in sorted(n.items()):print(str(key[0]),key[1],c)
