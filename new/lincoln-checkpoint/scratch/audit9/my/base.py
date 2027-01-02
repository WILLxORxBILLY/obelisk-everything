# own code, exact integers. meanings are bit masks; B is the standard pairing on r pairs.
def B(u,v,r): return sum(((u>>2*k)&1)*((v>>2*k+1)&1)^((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))&1
def tab(r): N=4**r; return N,[[B(u,v,r) for v in range(N)] for u in range(N)]
def D(w,b): # silents minus others, for each y
    N=len(w); return [sum(w[s]*(1-2*b[s][y]) for s in range(N)) for y in range(N)]
def yes(w,b): return frozenset(y for y,d in enumerate(D(w,b)) if d<0)
