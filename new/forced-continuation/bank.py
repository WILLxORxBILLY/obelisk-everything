import sys, json, pathlib, os
from pathlib import Path
here=Path(__file__).resolve().parent
prev=here.parent/'force-discovery'
sys.path.insert(0,str(prev))
from discover import Core, finite_source, Span,pack,read,native,OUT,dump
from first import step,combine
def bank():
    c=Core()
    header,items,_=finite_source(c)
    c.close()
    keys=sorted(items)
    V=[(1<<len(keys))-1]+[pack(x>>j&1 for x in keys) for j in range(10)]
    T=[pack(items[x]>>j&1 for x in keys) for j in range(47)]
    first=step(V,T)
    a,b=first['products'][0]['factors']
    P=combine(V[1:],a)&combine(V[1:],b)
    assert first['directions']==1
    return keys,V+[P],T,header
