"""Second verifier for the physical and arithmetic address bridges."""
from pathlib import Path
import json,hashlib,sys
from itertools import combinations
import struct
def read(p):return json.loads(Path(p).read_bytes())
Y=struct.unpack('<8192Q',Path('deploy/raw.bin').read_bytes())
X={i:tuple(x^(i<<48) for x in Y[8*i:8*i+8]) for i in range(1024)}
A=[i for i in X if any(X[i])]
assert len(A)==231 and len({X[i] for i in A})==230
our=read('encoder/one.json');assert A==our['keys']
p=read('sources/sender.json')
def peer(x):
    bits=[(x&j).bit_count()%2 for j in p]
    return sum(y<<j for j,y in enumerate(bits[:8]))^((bits[8]&bits[9])<<7)
names=[our['encoding'],[peer(x) for x in A],read('access/access.json')['z'],read('access/panel.json')['codes']]
for U in names:
    assert len(set(U))==231 and max(U)<256
    assert len(set((z<<3)|i for z in U for i in range(8)))==1848
    for V in names:
        bridge=dict(zip(U,V));back=dict(zip(V,U))
        assert all(back[bridge[z]]==z for z in U)
# Check the plane census by a second method. Each bad plane contains a translate of three keys.
# A 3-space is good iff none of its seven planes is bad.
bad=set()
for x,y,z in combinations(A,3):
    bad.add(tuple(sorted((x^y,x^z,y^z))))
# Count good extensions of every good plane, with multiplicities 4*7.
count=0
for x in range(1,1024):
    for y in range(x+1,1024):
        if x^y<=y or (x,y,x^y) in bad:continue
        for z in range(1,1024):
            if z in (x,y,x^y):continue
            if all(tuple(sorted((u,v,u^v))) not in bad for u,v in [(x,z),(y,z),(x^y,z),(x,z^y),(y,z^x),(x^y,z^x)]):
                count+=1
assert count==28*len(our['kernels'])==28*1024
print('bridges',len(names)**2,'bad planes',len(bad),'count',count//28)
