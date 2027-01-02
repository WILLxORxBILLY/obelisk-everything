"""Single bad location after any transversal gate of the 30-pulse program.
Build the Clifford suffix images backwards. Seven columns are equivalent, but
we check the syndrome against all seven distinct addresses.
"""
from bank import *
import json,sys
circuits=json.load(open(sys.argv[1]))
tape=[]
for loop in LOOPS:
    for a in loop:
        cmd=circuits[str(a)]
        tape+=cmd['ctrl']+cmd['ref']+[[g,*(i+74 for i in w)] for g,*w in cmd['data']]
assert len(tape)==9877
# Verify correction of each possible local component for each location.
H=(85,102,120)
def decoder(x):
    syn=sum(parity(x&r)<<i for i,r in enumerate(H))
    return 0 if not syn else 1<<(syn-1)
for i in range(7):
    for error in range(4):
        x,z=(error&1)<<i,(error>>1)<<i
        assert decoder(x)==x and decoder(z)==z
# Each bit pair of a suffix mask identifies X and Z on one block at this column.
X=[1<<(2*i) for i in range(78)]
Z=[v<<1 for v in X]
ix,iz=X[:],Z[:]
count=peak=0
for name,*args in reversed(tape):
    masks=[0]
    for i in args:
        masks=[v^w for v in masks for w in (0,X[i],Z[i],X[i]^Z[i])]
    assert len(set(masks))==4**len(args)
    for v in masks[1:]:
        assert 0<v<1<<156
        count+=1
        spread=((v|(v>>1))&sum(ix)).bit_count()
        peak=max(peak,spread)
    if name=='H':
        i,=args
        X[i],Z[i]=Z[i],X[i]
    elif name=='CX':
        c,t=args
        X[c]^=X[t]
        Z[t]^=Z[c]
    else: assert name in ('X','Z')
# Only legal starts must return. The chosen affine actions span the whole chart.
assert X==ix and Z==iz
assert count==9722*15+155*3
print('level 1 Pauli locations incl. choices',count*7,'largest propagated block support',peak,
      'one column; all local components corrected')
