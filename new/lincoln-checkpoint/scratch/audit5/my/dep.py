# Starts that are NOT independent: smallest start (distinct nonzero profiles, separated) where [x,z], x,z silent, not in the start, becomes present by positive turns; and starts where parity cannot be read off the meaning but a silent sum is still never made.
import itertools
from trace_lib import pc
def Bs(d):   # standard nondegenerate form on GF(2)^d
    def B(u,v): return sum(((u>>2*i&1)&(v>>2*i+1&1))^((u>>2*i+1&1)&(v>>2*i&1)) for i in range(d//2))&1
    T=[[B(u,v) for v in range(1<<d)] for u in range(1<<d)]; return T
def clos(T,S):
    X=set(S); todo=list(X)
    while todo:
        u=todo.pop()
        for v in list(X):
            if T[u][v] and u^v not in X: X.add(u^v); todo.append(u^v)
    return X
T=Bs(4)
for k in (4,5,6):
    made=tot=0; ex=None
    for S in itertools.combinations(range(1,16),k):
        r=set([0])
        for s in S: r|={x^s for x in r}
        if len(r)<16: continue
        tot+=1; X=clos(T,S)
        sil=[x^z for x in X for z in X if x!=z and not T[x][z]]
        got=[ (x,z) for x in X for z in X if x<z and not T[x][z] and (x^z) in X and (x^z) not in S]
        if got:
            made+=1; ex=ex or (S,got[0],len(X))
    print(f'rank 4, {k} start items spanning: {tot} starts; a silent sum gets made by acts in {made}; example {ex}')
