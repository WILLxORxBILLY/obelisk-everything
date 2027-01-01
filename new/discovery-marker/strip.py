"""Strip the terminal ban and the cardinality criterion. Solve on observable components."""
from invariant import *
from symmetric import model
def solutions(V,t):
    piv={};kernel=[]
    for i,v in enumerate(V):
        q=1<<i
        while v:
            k=v.bit_length()
            if k not in piv:piv[k]=(v,q);break
            x,w=piv[k];v^=x;q^=w
        if not v:kernel.append(q)
    b=0
    while t:
        if t.bit_length() not in piv:return [],len(piv)
        x,w=piv[t.bit_length()];t^=x;b^=w
    S=[b]
    for z in kernel:S+=[x^z for x in S]
    return S,len(piv)
def main():
    R,K,_,_=meta()
    P=[tuple('ABCDE'.index(i) for i in r['h']) for r in R]
    g=json.loads((Path(sys.argv[1])/'rank0.json').read_text())
    n=len(K);A=evalnet(g,n,[pack(k>>i&1 for k in K) for i in range(10)]+[0]*3)
    # Truncate before decoder. The static net precedes the first use of request pins.
    first=next(i for i,(op,a,b) in enumerate(g['nodes']) if a in (12,13,14) or b in (12,13,14))
    A=A[:15+first]
    W={tuple(w):s for w,s in dict(model()['cases'])[5]}
    root={w[0] for w in W}
    active=set(range(4))
    perm=[p+(4,) for p in itertools.permutations(active) if {p[i] for i in root}==root]
    def rep(w):return min(tuple(p[i] for i in w) for p in perm)
    paths=sorted({rep(w) for w in W})
    t=pack(W[w] for w in paths)
    stats=[];records=[]
    for L in [root,active-root,active,set()]:
        def comp(w):
            while w and w[-1] in L:w=w[:-1]
            return rep(w)
        G=sorted({comp(w) for w in P})
        cols=[pack(sum(a in L and comp(w[:i])==k for i,a in enumerate(w))%2 for w in paths) for k in G]
        # A zero contribution is removable regardless of the other columns.
        G=[k for k,v in zip(G,cols) if v];cols=[v for v in cols if v]
        candidates,rank=solutions(cols,t)
        minimal=[b for b in candidates if not any(a!=b and a&b==a for a in candidates)]
        stats.append(dict(letters=sorted(L),columns=cols,rank=rank,generated=len(candidates),minimal=len(minimal)))
        for b in minimal:
            selected={k for i,k in enumerate(G) if b>>i&1}
            Q=pack(comp(w) in selected for w in P)
            S=[0]
            for i,r in enumerate(R[1:],1):
                j=r['parent']
                if r['last'] in L:assert (Q>>j&1)==(Q>>i&1)
                S.append(S[j]^((Q>>j)&int(r['last'] in L)))
            assert all(S[i]==W[w] for i,w in enumerate(P) if w in W)
            q=solve(A,Q);s=solve(A,pack(S))
            records.append(dict(L=sorted(L),support=Q.bit_count(),generators=sorted(selected),Q=q,S=s,
                                predictive=all(not (Q>>i&1) for i,w in enumerate(P) if w in W)))
    X=[int(r['predictive']) for r in records]
    Y=[int(r['Q'] is not None and r['S'] is not None) for r in records]
    z=[x&y for x,y in zip(X,Y)]
    print(stats,len(records),sum(X),sum(Y),sum(z),[r['support'] for r,y in zip(records,Y) if y])
    assert sum(z)==1
    a,=[r for r,k in zip(records,z) if k]
    assert a['L']==sorted(active-root) and a['support']==40
    assert a['Q']==json.loads((Path(sys.argv[2])/'test.json').read_text())['terms']
    src=H+f'read early = {X}\nread available = {Y}\nread target = {z}\n'+'''read zero = other(early,early)
read bothok = change(early,available)
prove force(zero,0,other(bothok,target),0)
prove force(early,1,target,"free")
prove force(available,1,target,"free")
refute covers(early,target)
refute covers(available,target)
prove covers([early,available],target)
prove derive([early,available],target)
'''
    native('Policy',src)
    c=Core()
    price=c('filters',records=[0]*len(z),targets=z,probes=[X,Y])['repair']
    c.close()
    assert price['minimum']==2
    dump('orders.json',dict(counts=stats,cases=records,selected=z.index(1),rank=len(Span(A))))
if __name__=='__main__':main()
