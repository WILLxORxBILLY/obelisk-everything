"""Recover a controller's residuals from an unannotated packed relation."""
from pathlib import Path
import struct
def read(path):
    return struct.unpack('<8192Q',Path(path).read_bytes())
def extract(Y):
    groups={}
    for i,y in enumerate(Y):groups.setdefault(y,[]).append(i)
    dif={x^y for g in groups.values() for x in g for y in g}
    q=len(dif)
    assert dif==set(range(q)) and q&(q-1)==0
    R=[Y[j::q] for j in range(q)]
    idle,={r for r in R if R.count(r)>1}
    n=len(idle)
    shift,=[j for j in range(65-n.bit_length()+1) if all((y>>j)&(n-1)==x for x,y in enumerate(idle))]
    D=[tuple(y^(x<<shift) for y in row) for x,row in enumerate(zip(*R))]
    return D,shift,R.index(idle)
