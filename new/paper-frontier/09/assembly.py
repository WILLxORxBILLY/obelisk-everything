"""Exact local failures, disjoint squares, order-four entropy fixture and restricted histories."""
import itertools as it, json, math,sys
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
def swap(p,s):
    q=list(p);i,j=s;q[i],q[j]=q[j],q[i]
    return tuple(q)
def parity(p):return sum(a>b for a,b in it.combinations(p,2))%2
def orbit(n,fun):
    ps=list(it.permutations(range(n)))
    vals={p:fun(p) for p in ps}
    pairs=list(it.combinations(range(n),2))
    tri=list(it.combinations(range(n),3))
    triples=Counter()
    for p,t in it.product(ps,tri):
        triples[t,tuple(p[j] for j in range(n) if j not in t)] += (-1)**parity(p)*vals[p]
    assert all(i==0 for i in triples.values())
    E=sum(vals.values())/F(len(ps))
    av=[[sum(vals[p] for p in ps if p[i]==j)/F(math.factorial(n-1)) for j in range(n)] for i in range(n)]
    def residual(p):
        return vals[p]-E-F(n-1,n)*sum(av[i][p[i]]-E for i in range(n))
    rem={p:residual(p) for p in ps}
    assert all(sum(rem[p] for p in ps if p[i]==j)==0 for i in range(n) for j in range(n))
    weights=Counter()
    rho=sum(v*v for v in rem.values())/len(ps)
    for p in ps:
        for s in pairs:
            q=swap(p,s)
            for t in it.combinations([i for i in range(n) if i not in s],2):
                weights[vals[p]-vals[q]-vals[swap(p,t)]+vals[swap(q,t)]]+=1
    D=F(sum(i*i*c for i,c in weights.items()),weights.total())
    assert n*(n-3)*D==32*rho
    return dict(triples=len(triples),ordered=weights.total(),nonzero=weights.total()-weights[0],residual=str(rho),squares=str(D))
def fixture(p):
    return int((p[0]<2)==(p[1]<2))
def worlds():
    ps=list(it.permutations(range(4)))
    j=tuple(range(4));s=(0,2);t=(1,3)
    out=[]
    for a,b,r,e in it.product(range(2),repeat=4):
        # r selects either unchanged coordinates or a legal convex average.
        # Raw coefficients are compared in hundredths at the rational transfer of 4.41.
        cost=[18,27]
        def fails(k):return int(10000*cost[k]>441*2*(29*11 if r else 30*10))
        h={p:2**(e*fixture(p)) for p in ps}
        assert all(4*sum(h[p] for p in ps if p[i]==k)==sum(h.values()) for i in range(4) for k in range(4))
        split=int(h[j]*h[swap(swap(j,s),t)]!=h[swap(j,s)]*h[swap(j,t)])
        out.append((a,b,r,0,split,fails(a^b),fails(1^a^b)))
    assert len({p[4:] for p in out})==6
    return out
def program():
    w=worlds()
    print('model Assembly {\n  port [same, different]\n  compare = [[0,1],[1,0]]\n}')
    for j,key in enumerate('slotA slotB blended cubic split now flipped'.split()):
        print('read '+key+' = ['+','.join(str(p[j]) for p in w)+']')
    print("""read delta = other(slotA,slotB)
read mobile = other(now,flipped)
prove covers([delta,blended],now)
prove covers([delta,blended],flipped)
refute covers([delta,cubic],now)
refute covers([blended,cubic],now)
refute covers([slotA,blended],now)
refute covers([slotB,blended],now)
prove covers(mobile,blended)
prove covers(blended,mobile)
refute covers([now,split],flipped)
refute covers([flipped,split],now)
refute covers([now,flipped,cubic],split)
refute covers([now,flipped,split],delta)
prove covers([now,blended,split],[now,flipped,split])
prove covers([now,flipped,split],[now,blended,split])""")
if __name__=='__main__':
    if sys.argv[1:]:program()
    else:
        d={'balanced':orbit(4,fixture),'histories':worlds()}
        for n in range(4,8):
            d[n]=orbit(n,lambda p:sum(i*j for i,j in enumerate(p))**2)
            assert d[n]['nonzero']==d[n]['ordered']
        print(json.dumps(d,indent=2))
