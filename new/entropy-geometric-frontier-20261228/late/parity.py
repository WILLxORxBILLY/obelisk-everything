"""Exact rank, symmetric bounds and orthogonality controls for the 118 active four-sets."""
import json
from fractions import Fraction as Q
from itertools import product
from math import comb
from pathlib import Path
data=json.loads(Path('../reuse/angles.json').read_text())
S=int(data['scale'])
def cosine_bounds(j):
    l,h=map(int,data['nodes'][j][:2]);return 1-Q(h,3*S),1-Q(l,3*S)
assert cosine_bounds(85)[0]>Q(1,2)>cosine_bounds(86)[1]>Q(1,3)
assert 2*cosine_bounds(63)[0]**2>1>2*cosine_bounds(65)[1]**2
F=json.loads(Path('../reuse/cycle.json').read_text())['F']
blocks=json.loads(Path('width/partition.json').read_text())
assert sorted(sum(blocks,[]))==list(range(512))
balanced=0
for block in blocks:
    if sum(F[i]for i in block)!=2:continue
    balanced+=1
    codes={0}
    for j in range(265):
        z=sum((comb(i,j)%2)<<k for k,i in enumerate(block))
        codes|={n^z for n in codes}
    assert codes=={i for i in range(16) if i.bit_count()%2==0}
    s=sum(F[i]<<k for k,i in enumerate(block))
    assert all(len({0,15,s,15^s,e,15^e,e^s,e^s^15})==8 for e in codes-{0,15,s,15^s})
assert balanced==118
for j in range(1,100):
    # Squared overlaps of the two real residual modes along their sum and difference.
    c=Q(j-50,50);p=(1+c)/2;q=1-p
    assert p*q==(1-c*c)/4 and p-q==c
    for s,h in product((-1,1),repeat=2):
        # In coordinates z,sum,difference the three contractions have one exchanging pair each.
        coeff=[Q(1),h,s*h];squares=[Q(1,2),p/2,q/2]
        for a,b,truth,m in [(1,2,s,p*q),(0,1,h,p),(0,2,s*h,q)]:
            assert coeff[a]*coeff[b]==truth and 4*squares[a]*squares[b]==m
print('118 balanced circuits, all even truth tables; 99 rational mode cosines x 4 inputs x 3 effects. Grid indices 86,64,64.')
