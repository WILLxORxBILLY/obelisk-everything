"""Independent finite controls. The unbounded proofs are in Lean."""
from itertools import product,combinations
G=range(4)
def yes(q,p):return int(bool(q and p and q!=p))
def pair(q,p):return p if yes(q,p) else q
def wider(q,p):return q if p==0 else p
def test(move,start,word):
    ans=[]
    for q in word:
        ans.append(yes(q,start))
        start=move(q,start)
    return start,ans
def native():
    n=0
    for i in range(10):
        for w in product([1,2,3],repeat=i):
            for s in G:
                assert test(pair,s,w)==test(wider,s,w)
                n+=1
    print(n,'active-only runs matched in all answers and final states through length nine.')
    for s,q in product(G,repeat=2):
        assert pair(s,pair(q,s))==s
        assert all(yes(q,f(q,s))==yes(q,s) for f in [pair,wider])
        assert wider(q,s)==(q if {i for i in G if yes(i,s)} < {i for i in G if yes(i,q)} else s)
    for n in range(3):
        for w in product(G,repeat=n):
            assert test(pair,0,w)[1]==test(wider,0,w)[1]
    assert test(pair,0,[1,0,2])[1]==[0,0,0] and test(wider,0,[1,0,2])[1]==[0,0,1]
    print('Neutral question X 0 Z from zero gives 000 vs 001. No shorter word separates them.')
def graphs():
    total=0
    for k in range(1,6):
        pts=range(k)
        edges=list(combinations(pts,2))
        for mask in range(1<<len(edges)):
            ns=[set() for _ in pts]
            for j,(a,b) in enumerate(edges):
                if mask>>j&1:ns[a].add(b);ns[b].add(a)
            for p in pts:
                for q in pts:
                    for b0,b1 in product([0,1],repeat=2):
                        def t(s,r):return r if (b0,b1)[int(r in ns[s])] else s
                        assert t(t(p,q),p)==p
                    if ns[p]<ns[q]:
                        assert p not in ns[q]
                        for r in ns[q]-ns[p]:
                            assert all(p not in ns[a] and r in ns[a] for a in pts if ns[q]<=ns[a])
            total+=1
    print(total,'labeled symmetric irreflexive tables checked through five states.')
if __name__=='__main__':
    if not __debug__: raise SystemExit('Run without -O.')
    native()
    graphs()

def replay():
    # Exhaust all two-question deterministic machines of 1, 2, or 3 states.
    total=both=fail_one=fail_other=0
    Q=range(2)
    for n in (1,2,3):
        S=range(n)
        for moves in product(S,repeat=2*n):
            for bits in product(Q,repeat=2*n):
                total+=1
                d=[tuple(bits[2*s+i]^bits[2*moves[2*s+i]+j] for i,j in product(Q,repeat=2)) for s in S]
                c=[tuple(d[moves[2*s+i]][2*j+i] for i,j in product(Q,repeat=2)) for s in S]
                e=[tuple(x^y for x,y in zip(d[s],c[s])) for s in S]
                stable=len(set(e))==1
                coherent=all(x[0]==x[3]==0 and x[1]==x[2] for x in c)
                if stable and coherent:
                    both+=1
                    for s,i in product(S,Q):
                        u=moves[2*s+i]
                        assert all(c[u][2*j+k]==(c[s][2*j+k]^e[s][2*j+i]^e[s][2*k+i]) for j,k in product(Q,repeat=2))
                        assert d[s]==d[moves[2*u+i]]
                    # Every disagreement after any common continuation.
                    for a,b in product(S,repeat=2):
                        if c[a]==c[b]:
                            assert d[a]==d[b]
                            assert all(c[moves[2*a+i]]==c[moves[2*b+i]] for i in Q)
                if stable!=coherent and any(d[s]!=d[moves[2*moves[2*s+i]+i]] for s,i in product(S,Q)):
                    fail_one+=int(stable)
                    fail_other+=int(coherent)
    assert both and fail_one and fail_other
    print(total,'two-question machines exhausted up to three states.',both,'passed both global laws and all replay checks.')
    print(fail_one,'stable-only and',fail_other,'coherent-only machines failed even a single-question replay.')
if __name__=='__main__':replay()
