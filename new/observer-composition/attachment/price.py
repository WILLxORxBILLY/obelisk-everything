"""Exact linear-reference capacity after automatic acquisition, across both installations."""
from stamp import *
def derive():
    table={}
    differences=[set()for _ in gold]
    total=0
    for n,g in BANKS.items():
        target=signatures(g,gold)
        table[n]=sum(target[:4],())
        assert len({choose(i,table[n])for i in range(256)})==256
        def profile(x):return sum(B(x,y)<<i for i,y in enumerate(table[n]))
        for t,a in enumerate(gold):
            v=step(g,*a);x,y=stamp(v)
            assert B(x,y)==0
            if t>=4:
                for p,s,(u,r)in opportunities(g):
                    if p==a:continue
                    assert B(u,r)==0
                    code=profile(u^x),profile(r^y)
                    assert code!=(0,0)
                    differences[t].add(code)
                    total+=1
            g=v
    assert gram(table['E'])==gram(table['U'])
    return differences,table,total

def optimize(verbose=False):
    lists,table,N=derive()
    differences=set.union(*lists)
    masks=[x for x in range(256) if all((a|b)&x for a,b in differences)]
    x=min(masks,key=int.bit_count)
    assert [p for p in masks if p.bit_count()<=5]==[151]
    forbidden={a|b for a,b in differences if 0 in (a,b)or a==b}
    forbidden2={tuple(sorted([a,b,a^b]))for a,b in differences if a and b and a!=b}
    available=set(range(1,256))-forbidden
    spaces=[(0,)];sizes=[]
    for d in range(1,5):
        newer=set()
        for q in spaces:
            for a in available:
                coset={u^a for u in q}
                if not coset<=available:continue
                if any(tuple(sorted([b,c,b^c]))in forbidden2 for b in q if b for c in coset):continue
                newer.add(tuple(sorted(set(q)|coset)))
        spaces=sorted(newer);sizes.append(len(spaces))
    assert N==4012 and sizes==[173,2713,1382,0]
    keep=[j for j in range(8)if x>>j&1]
    panels=[];cost=Counter()
    for k,D in enumerate(lists):
        if k<4:
            # The within-pair value is identically zero. Only compare different moments.
            panels.append([[j,l]for j in range(2*k)for l in range(2)])
            continue
        taps=list(product(keep,range(2)))
        value={sum(((item[l]>>j)&1)<<i for i,(j,l)in enumerate(taps)) for item in D}
        best=min((t for t in range(1<<10)if all(t&m for m in value)),key=int.bit_count)
        cost[best.bit_count()]+=1
        panels.append([list(p)for i,p in enumerate(taps)if best>>i&1])
    if verbose:
        print('First four pairs span eight on each bank. Common Gram. Retained indices',keep)
        print('Wrong candidates, admissible kernels by dimension 1 to 4',N,sizes)
        print('Post-bootstrap minimum taps per cut',sorted(cost.items()),'total with bootstrap',sum(map(len,panels)))
    return dict(retain=keep,panels=panels,basis=table,dimensions=sizes)
if __name__=='__main__':save('evidence/panels.json',optimize(True))
