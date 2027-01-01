"""Admitted hit contexts on installed E and U."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from joint import *
from functools import lru_cache
def cases(tag):
 V=enter(tag,0)
 I=[grades(V).index(h) for h in H]
 cases={}
 for u in language():
    W=V[:]
    for j,t in enumerate(u):
        a=I[int(t)]
        if t=='4':
            assert not hit(W[7],W[a]);continue
        cases.setdefault((a,W[7]&255),u[:j])
        move(W,a,7)
 return sorted(cases)
def shadow(w,a,x):return hit(w,x)+2*hit(w,a)
