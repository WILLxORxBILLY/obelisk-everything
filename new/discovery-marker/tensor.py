"""Compile all 47 controller answers. No grade, history or role groups in synthesis."""
from history import *
from discover import Net,finite_source,Span,verify,apply_native,OUT
from collections import defaultdict
def part(T,m):
    chunks=defaultdict(dict)
    for x,y in T.items():chunks[x&m][x^ (x&m)]=y
    return chunks
def plan(m,chunks):
    # Optimize a disjoint decomposition of the mask alphabet. Leaf cost is
    # the exact cost of a complete Boolean basis. Every join pays one per live key.
    from functools import lru_cache
    @lru_cache(None)
    def shape(w):
        choices=[((1<<w.bit_count())-1-w.bit_count(),0)]
        a=(w-1)&w
        while a:
            b=w^a
            if a<b:choices.append((len({x&w for x in chunks})+shape(a)[0]+shape(b)[0],a))
            a=(a-1)&w
        return min(choices)
    return shape
def cuts(T):
    # Every assignment of input pins to the two sides. Constant row direction
    # can be supplied by the mask alone only when every entry exists.
    scores=[]
    for m in range(1024):
        a=10-m.bit_count();n=1<<a
        lower=n-1-a
        if lower>len(T):continue
        chunks=part(T,m);r=0
        for v in chunks.values():
            b=next(iter(v.values())) if len(v)==n else 0
            r+=len(Span(u^b for u in v.values()))

        h=plan(m,chunks)(m)[0]
        scores.append((lower+h+r,m,lower,h,r))
    return sorted(scores)
def compress(A,basis,x):
    z=0
    while x:
        k=x.bit_length()
        if k not in basis:
            y=1<<len(A)
            basis[k]=(x,y^z);A.append(x^expand(A,z))
            return y
        v,w=basis[k];x^=v;z^=w
    return z
def expand(A,z):
    q=0
    for j,b in enumerate(A):
        if z>>j&1:q^=b
    return q
def build(T,m,rep):
    net=Net(10);H=[i for i in range(10) if m>>i&1];L=[i for i in range(10) if i not in H]
    chunks=part(T,m)
    def mul(a,b):return net.op('change',a,b)
    def add(a,b):return net.op('other',a,b)
    shape=plan(m,chunks)
    def all_points(I):
        # All indicators with no more products than the dimension deficit.
        if not I:return {0:1}
        i=I[-1];rest=all_points(I[:-1])
        right={x:mul(v,i+2) for x,v in rest.items() if x}
        right[0]=net.parity([i+2]+list(right.values()))
        return {**{x:add(v,right[x]) for x,v in rest.items()},**{x^(1<<i):v for x,v in right.items()}}
    def masks(w):
        _,a=shape(w)
        if not a:return all_points([i for i in H if w>>i&1])
        left=masks(a);right=masks(w^a)
        return {x:mul(left[x&a],right[x&~a]) for x in sorted({k&w for k in chunks})}
    high=masks(m)
    assert net.cost()==shape(m)[0]
    hcost=net.cost()
    # A product basis on the low readings with exact dimension deficit.
    low=all_points(L)
    lcost=net.cost()-hcost
    def polynomial(s):return net.parity([low[x] for x in low if x in s])
    terms=[[] for _ in range(47+bool(rep))]
    ranks=[]
    for key,v in sorted(chunks.items()):
        G=high[key];off=0;A=[];basis={}
        # Choose independent output columns, so duplicate outputs share the product.
        for j in range(47+bool(rep)):
            z=pack((v.get(x,0)^off)>>j&1 for x in low)
            if j==0:
                ones=(1<<len(low))-1
                basis[len(low)]=(ones,1); A.append(ones)
            w=compress(A,basis,z)
            assert expand(A,w)==z
            if w&1:off|=1<<j
            w>>=1
            terms[j].append((G if off>>j&1 else 0,w,len(ranks)))
        ranks.append([mul(G,polynomial({x for i,x in enumerate(low) if z>>i&1})) for z in A[1:]])
    for e in terms:
        t=[g for g,w,k in e if g]+[i for g,w,k in e for l,i in enumerate(ranks[k]) if w>>l&1]
        net.roots.append(net.parity(t))
    if rep:
        live=net.roots.pop()
        for j,i in rep.items():net.roots[j]=add(net.roots[j],mul(live,i+2))
    return net.result(),dict(mask=m,high=hcost,low=lcost,ranks=list(map(len,ranks)))
def repeated(T):
    # Require the nearest input bit to more than halve the errors, then retain
    # only groups of maximal multiplicity.
    candidates={}
    for j in range(47):
        y=pack(v>>j&1 for v in T.values())
        score=sorted(((y^pack(x>>i&1 for x in T)).bit_count(),i) for i in range(10))
        if score[0][0]<min(y.bit_count()/2,score[1][0]):candidates[j]=score[0][1]
    k={i:list(candidates.values()).count(i) for i in range(10)}
    return {j:i for j,i in candidates.items() if k[i]==max(k.values())}
def shifted(T,rep):
    if not rep:return T
    return {x:((1<<47)|y)^sum(((x>>i)&1)<<j for j,i in rep.items()) for x,y in T.items()}
def main():
    c=Core();_,T,info=finite_source(c);c.close()
    results=[]
    for rep in [{},repeated(T)]:
        S=shifted(T,rep)
        scores=cuts(S);winner,runner=scores[:2];assert winner[0]<runner[0]
        price,m,lo,h,r=winner
        net,a=build(S,m,rep)
        assert (a['low'],sum(a['ranks']))==(lo,r)
        a.update(verify(net,T));a.update(source=info,first=winner,second=runner,echo=rep)
        assert net['ands']==price+len(set(rep.values()))
        print(a)
        results.append(a)
        dump(('shift' if rep else 'plain')+'.json',scores)
    assert results[1]['change']<results[0]['change']
    apply_native(net,H,T)
    dump('net.json',net);dump('summary.json',results)
if __name__=='__main__':main()
