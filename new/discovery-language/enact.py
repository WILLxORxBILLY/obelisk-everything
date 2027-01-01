"""Separate, explicitly ordered readout from the unordered result."""
import time
begin=time.perf_counter()
from search import table,read,discover,dump
from audit import expand,evalterm
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'discovery-cost'))
from recover import verify,certificate
inv=table();bank=read()
H,K,V,T,_=bank
a=time.perf_counter()
outcomes,log,counts=discover(V,T,inv)
b=time.perf_counter()
r=dict(rounds=[],keys=K,events=[],nodes=[],paid=0)
for i,P in outcomes:
    # Supplied convention for this demonstration only. No timing or circuit score.
    p=min(P)
    o=expand(V,T[i],p)
    assert evalterm(V,o)==T[i]
    r['rounds'].append(dict(solutions=[[i,o]],path=p))
    r['paid']+=len(p)
    V=V+[T[i]]
c=time.perf_counter()
assert r['paid']==4
verify(bank,r)
dump('certificate.json',certificate(bank,r))
dump('result.json',r)
import json
print(json.dumps(dict(load=a-begin,find=b-a,emit=c-b,certify=time.perf_counter()-c)))
