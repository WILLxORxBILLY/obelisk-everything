"""Check the common-tail test independently by enumerating point partitions."""
from itertools import combinations,product
from functools import lru_cache
from echo import save
def lists(leaves):
    T=len(next(iter(leaves)))
    layers=[sorted({w[:i]for w in leaves})for i in range(T+1)]
    orbits={}
    for level in layers:
        for p,q in combinations(level,2):
            u,v=p,q
            while u[-1]==v[-1]:u=u[:-1];v=v[:-1]
            orbits.setdefault((u,v),[]).append((p,q))
    return layers,{a:(not any(u in leaves and leaves[u]!=leaves[v]for u,v in g),g)for a,g in orbits.items()}

@lru_cache(None)
def partitions(n):
    if n==0:return ((),)
    return tuple(p+(i,) for p in partitions(n-1) for i in range(max(p,default=-1)+2))
def exact(leaves):
    layers,orbits=lists(leaves)
    def feasible(t,prior):
        if t==len(layers):return 0,set()
        wins=set();cost=None
        for a in partitions(len(layers[t])):
            mapping=dict(zip(layers[t],a))
            pairs=list(combinations(mapping,2))
            if t and any(u[-1]==v[-1] and ((prior[u[:-1]]==prior[v[:-1]])!=(mapping[u]==mapping[v])) for u,v in pairs):continue
            if t==len(layers)-1 and any(mapping[u]==mapping[v] and leaves[u]!=leaves[v]for u,v in pairs):continue
            c,L=feasible(t+1,mapping)
            if c is None:continue
            c+=len(set(a))
            cost=c if cost is None else min(c,cost)
            wins.update(L);wins.update((u,v) for u,v in pairs if mapping[u]==mapping[v])
        return cost,wins
    d,can=feasible(0,{})
    hit={z for ok,g in orbits.values() if ok for z in g}
    assert hit==can
    total=sum(map(len,layers));assert (d<total)==bool(hit)
    match=len({v for z in hit for v in z})==2*len(hit)
    if match:assert d==total-len(hit)
    return dict(layers=layers,lists=[[a,ok,g] for a,(ok,g) in orbits.items()],total=total,price=d,match=match)
if __name__=='__main__':
    k=h=t=0
    for n in [2,3]:
        words=list(map(''.join,product('01',repeat=n)))
        for w in range(1,min(4,len(words))+1):
            for subset in combinations(words,w):
                for colors in product([0,1],repeat=w-1):
                    r=exact(dict(zip(subset,(0,)+colors)));k+=1
                    h+=r['price']<r['total'];t+=r['match']
    fixtures=[dict(zip(L,range(len(L))))for L in [['0ax','1ay','0bx','1bx'],['0ax','1ay','0bx','1by'],['0a','1a','2b']]]
    obj=[dict(exact(x),leaves=x)for x in fixtures]
    assert obj[0]['price']==obj[0]['total']-1 and obj[1]['price']==obj[1]['total']-3
    assert [next(ok for a,ok,g in r['lists'] if a==('0','1'))for r in obj[:2]]==[False,True]
    print(k,'binary instances, all pairs against partition enumeration,',h,'saving,',t,'matching')
    save('forest',obj)
