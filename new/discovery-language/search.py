"""All proper residual paths. No previous synthesis procedure is imported."""
import time, sys, json, random, collections, itertools, statistics, hashlib
from pathlib import Path
from response import table
from discover import Span, Core, finite_source, pack, dump
if not __debug__: raise RuntimeError("assertions required")

def read():
    c=Core()
    H,d,meta=finite_source(c)
    c.close()
    K=sorted(d)
    X=[(1<<len(K))-1]+[pack(k>>i&1 for k in K) for i in range(10)]
    T=[pack(d[k]>>i&1 for k in K) for i in range(47)]
    return H,K,X,T,meta

def present(X,T,seed):
    rng=random.Random(seed);p=list(range(X[0].bit_count()));rng.shuffle(p)
    a=list(range(1,len(X)));rng.shuffle(a)
    def move(x):return pack(x>>i&1 for i in p)
    V=[X[0]]+[move(X[j])^(X[0]*rng.getrandbits(1)) for j in a]
    b=list(range(len(T)));rng.shuffle(b)
    return V,[move(T[j]) for j in b],p,b

def linear(X,m):
    z=0
    for j,x in enumerate(X):
        if m>>j&1:z^=x
    return z
def lift(X,t):
    K=[];B={}
    for i,v in enumerate(X):
        u=1<<i
        while v and v.bit_length() in B:
            y,z=B[v.bit_length()];v^=y;u^=z
        if v:B[v.bit_length()]=v,u
        else:K.append(u)
    u=0
    while t:
        v,z=B[t.bit_length()];u^=z;t^=v
    return u,K
def reduce(B,t):
    for j,z in B:
        if t>>j&1:t^=z
    return t
def space(B):
    out=[0]
    for x in B:out.extend([v^x for v in out])
    return out
def nextspace(A,B):
    return list(Span(a&b for a in A for b in B).basis.values())

def paths(V,t,levels,counts,slow=False):
    # Each nonempty tuple describes the nested supports of the active child.
    cache={}
    def visit(M,k):
        if (M,k) in cache:return cache[M,k]
        counts['domains']+=1
        A=Span(v&M for v in V)
        if not A.residual(t&M):return {()}
        if k==0:return set()
        if not slow and Span(z&M for z in levels[k]).residual(t&M):
            counts['degree_reject']+=1
            return set()
        base=list(A.basis.values())
        counts['before_filter']+=1<<len(base)
        if slow:cuts=space(base)
        else:
            # Inactive h satisfies h*t=h*a, so h*t belongs to A*A.
            B=sorted(Span(z&M for z in levels[1]).basis.items(),reverse=True)
            _,K=lift([reduce(B,x&t) for x in base],0)
            cuts=space([linear(base,m) for m in K])
        counts['after_filter']+=len(cuts)
        out=set()
        for h in cuts:
            if not h or h==M:continue
            if Span(v&h for v in base).residual(t&h):continue
            counts['retained']+=1
            e=M^h
            for suffix in visit(e,k-1):out.add((e,)+suffix)
        cache[M,k]=out
        return out
    return visit(V[0],len(levels)-1)

def discover(V,T,inverse):
    # The compiled transformation requires exactly this native preimage.
    assert [(x['status'],x.get('value')) for x in inverse]==[
        ('free',None),('infeasible',None),('forced',False),('forced',True)]
    counts=collections.Counter(); outcomes=[];log=[]
    for stage in range(2):
        levels=[list(Span(V).basis.values())]
        free=Span(V)
        while True:
            levels.append(nextspace(V,levels[-1]))
            D=Span(levels[-1]);layer={}
            eligible={}
            for i,t in enumerate(T):
                if not free.residual(t) or D.residual(t):continue
                P=paths(V,t,levels,counts)
                eligible[i]=len(P)
                if P:layer[i]=P
            log.append([stage,len(levels)-1,len(D),eligible])
            if layer:break
            if len(D)==len(V) or len(levels)>V[0].bit_count()+1:raise ValueError('no return')
        # There is no tie to resolve in the requested bank.
        if len(layer)!=1:raise ValueError('multiple outputs, return the branches separately')
        ((j,P),)=layer.items()
        outcomes.append((j,P));V=V+[T[j]]
    return outcomes,log,dict(counts)
def identity(result,p,b):
    def restore(x):
        return sum(((x>>j)&1)<<i for j,i in enumerate(p))
    D={z:restore(z) for _,P in result for path in P for z in path}
    return [(b[i],sorted(tuple(D[x] for x in path) for path in P)) for i,P in result]
def digest(o):return hashlib.sha256(json.dumps(o,separators=(',',':')).encode()).hexdigest()
def run():
    start=time.perf_counter()
    inv=table()
    H,K,V,T,meta=read()
    t=time.perf_counter()
    ref,l,c=discover(V,T,inv)
    u=time.perf_counter()
    full=identity(ref,list(range(len(K))),list(range(len(T))))
    key=digest(full)
    dump('sets.json',full)
    dump('stages.json',dict(log=l,work=c,digest=key))
    print(l,c,key,flush=True)
    rows=[];timings=[]
    for seed in range(128):
        x,y,p,b=present(V,T,seed)
        a=time.perf_counter_ns()
        r,log,counts=discover(x,y,inv)
        d=time.perf_counter_ns()
        got=identity(r,p,b)
        assert got==full and counts==c
        rows.append(dict(seed=seed,frame=digest([x,y]),setHash=digest(got),log=log))
        timings.append([d-a,time.perf_counter_ns()-d])
    assert len(set(x['frame'] for x in rows))==128
    dump('transport.json',rows)
    dump('times.json',dict(readAndRule=t-start,reference=u-t,ns=timings,all=time.perf_counter()-start))
    print('128 equal sets, median ns',statistics.median(z[0] for z in timings),flush=True)
if __name__=='__main__':run()
