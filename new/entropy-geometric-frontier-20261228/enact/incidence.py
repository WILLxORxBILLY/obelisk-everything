"""The actual packet-counter frame before choice. Repeated incidences have
one native port per profile. Packet multiplicities are restored by index."""
import contextlib,io,runpy
from pathlib import Path
from collections import Counter
if not __debug__:raise RuntimeError('Enable assertions')
here=Path(__file__).resolve().parent
with contextlib.redirect_stdout(io.StringIO()):
    bank=runpy.run_path(str(here.parent/'intrinsic'/'packet'/'check.py'))
packets=bank['packets']
counters=sorted(bank['register'])
types=list(dict.fromkeys(tuple(sorted(row)) for row in packets.values()))
packet={p:types.index(tuple(sorted(h))) for p,h in packets.items()}
assert len(counters)==36 and len(types)==26 and len(packet)==310
# The same matrix is tested independently by explicit counters and cyclic registers.
def col(k):return 'u'+str(k)
def fixture():
    right=['pkt'+str(i) for i in range(26)]
    left=[k.lower()+str(i) for k,i in counters]
    M=[[int(c in row) for row in types] for c in counters]
    rows=[[0]*36+v for v in M]+[list(v)+[0]*26 for v in zip(*M)]
    mat='['+',\n '.join('['+','.join(map(str,r))+']' for r in rows)+']'
    s='# Each case is one distinct packet incidence vector. Restore indexed copies in panels.py.\n'
    s+='model Incidence {\n port ['+','.join(left+right)+']\n compare = '+mat+'\n}\n'
    s+='case x = ['+','.join(right)+']\n'
    for i,c in enumerate(left):s+=f'read {col(i)} = compare({c},x)\n'
    s+='read early = ['+','.join(str(int(t in {packet[z] for z in bank["early"]})) for t in range(26))+']\n'
    # Every z has one E and one R. Every c has three T. A b has R,S,T.
    # Use two register parities to distinguish x, z, c, b.
    def group(k):
        v=[col(i) for i,c in enumerate(counters) if c[0]==k]
        while len(v)>1:v=[f'other({v[0]},{v[1]})']+v[2:]
        return v[0]
    for k in 'ERT':s+=f'read has{k} = {group(k)}\n'
    # x=(1,0,0), z=(1,1,0), c=(0,0,1), b=(0,1,1).
    s+='read predicted = other(hasR,hasT)\n'
    s+='read zero = other(early,early)\n'
    s+='prove force(zero,0,other(predicted,early),0)\n'
    s+='prove covers([hasR,hasT],early)\nrefute covers([hasR],early)\nrefute covers([hasT],early)\n'
    s+='prove derive([hasR,hasT],early)\n'
    s+='prove perp(['+','.join(col(i) for i in range(36))+'])\n'
    return s

def verify(name,v):
    assert name=='Incidence'
    assert all(set(c for i,c in enumerate(counters) if v[col(i)][t])==set(h)
               for t,h in enumerate(types))
    assert {p for p,t in packet.items() if v['predicted'][t]}==bank['early']
    print('All 26 packet profiles match the 36 actual counters and predict activity.')
