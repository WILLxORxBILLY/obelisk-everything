"""Independently screen abstract cubes by the actual positive charge and positive closure."""
from audit import *
from functools import reduce
def best(pools,choices):
    masks=[sum(1<<j for j,s in enumerate(pools) if (s>>i)&1) for i in range(len(choices))]
    full=(1<<len(pools))-1
    for k in range(1,len(choices)+1):
        optimal=[p for p in combinations(range(len(choices)),k) if reduce(int.__or__,(masks[i] for i in p),0)==full]
        if optimal:return dict(first=[choices[i] for i in optimal[0]],size=k,count=len(optimal))
def screen(R,root):
    n=len(R);E=axes(n);A=table(R);Q=charge(R);S=close(A,E)
    M=list(combinations(range(n-1),3))
    J=[(i,j) for i,j in combinations(range(n),2) if R[i]>>j&1]
    def con(C):return sum2(C[i][j] for i,j in J)
    siphon=[con(unpack(n,1<<k)) for k in range(len(M))]
    assert rank(siphon)==n-1
    space={int(d):int(w) for d,w in (l.split() for l in (root/f'r{n}').read_text().splitlines())}
    complete={d for d,w in space.items() if not w}
    corpus={encode(F):F for F in orthos(n)}
    assert set(corpus)==complete
    assert all(apply(siphon,d)==sum2(v for v in F if not Q[v]) for d,F in corpus.items())
    odd=sorted(d for d in complete if not apply(siphon,d))
    legal=[d for d in odd if close(A,corpus[d])==S]
    pinned=[d for d in legal if set(E[4:])<=set(corpus[d])]
    assert len(pinned)==2
    false=sorted(d for d,m in space.items() if m and not apply(siphon,d))
    pairs=best(sorted(set(space[d] for d in false)),list(combinations(range(n),2)))
    ds=[x for x in range(1,1<<(n-1)) if 2<=x.bit_count()<=n-2]
    probes=[]
    for d in false:
        C=unpack(n,d)
        probes.append(sum(1<<i for i,x in enumerate(ds) if any(residual(C,x))))
    gen=best(sorted(set(probes)),ds)
    print(n,'odd',len(odd),'positive closure',len(legal),'pinned',pinned,'spans',len(M),len(M)-rank(siphon),rank(odd),rank(legal))
    print('Spurious after charge',len(false),'pair-optimal',pairs,'selector-optimal',gen)
    if n==6:
        assert false==[656,800]
        assert all(dot(A[39],apply(residual(unpack(n,d),A[18]),A[1])) for d in false)
    return dict(n=n,cols=siphon,pairs=pairs,arbitrary=gen,ambient=len(M),kernel=len(M)-rank(siphon),
                legalSpan=rank(legal),odd=odd,closed=legal,pinned=pinned,false=false)
if __name__=='__main__':put('charge',[screen(R,Path(sys.argv[1])) for R in (small,big)])
