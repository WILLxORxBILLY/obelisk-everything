"""Exhaust all ordered lists of up to four binary positive births, including chains."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from core import *
def run(tag):
 V=grades(enter(tag,0))
 summary=[Counter() for _ in range(5)]
 panels={}
 def go(V,C,E):
    k=len(E);t=C[7];seen={0:1}
    for i,x in enumerate(C):
        if i==7:continue
        y=min(x,x^t);seen[y]=seen.get(y,0)+1
    b=(max(seen.values())-1).bit_length()+int(t==0)
    s=len(C)-len(seen)+int(t==0)
    summary[k][b]+=1
    panels.setdefault((k,b,s),E)
    if seen[0]+b<=1<<(b-int(t==0)):
        panels.setdefault((k,-b,s),E)
    if k==4:return
    for i,j in combinations(range(len(V)),2):
        if hit(V[i],V[j]):
            c=C+[2<<k];c[i]|=2<<k;c[j]|=2<<k
            go(V+[V[i]^V[j]],c,E+[(i,j)])
 go(V,[int(x in H) for x in V],[])
 for k,D in enumerate(summary):
    b=min(D);s=min(v for i,j,v in panels if i==k and j==b)
    print(tag,k,sum(D.values()),sorted(D.items()),b,s,panels[k,b,s],flush=True)
    assert b==[4,3,2,2,1][k]
    cand=[(v,e)for (i,j,v),e in panels.items() if i==k and j==-b]
    assert bool(cand)==(k in [0,1,3])
    print("also vulnerable",min(cand)if cand else None)
if __name__=='__main__':
 for tag in tags:run(tag)
