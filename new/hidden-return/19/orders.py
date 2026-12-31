"""Length-tight ordered occurrence histories. No unpriced change of actor chart."""
from live import *
from functools import lru_cache
metric=[lin(B,i) for i in range(1024)]
@lru_cache(None)
def edges(columns):
    # x ^ columns(x) -> one preimage
    src={0:0}
    for i,z in enumerate(columns):
        v=(1<<i)^z
        if v not in src:src.update({a^v:x^(1<<i) for a,x in src.items()})
    ans=[]
    for v,x in src.items():
        if not dot(metric[v],x):continue
        vrow=tuple(y^v*dot(metric[v],y) for y in columns)
        ans.append((v,vrow))
    return tuple(ans)
@lru_cache(None)
def live(c):
    return c==tuple(1<<i for i in range(10)) or any(live(y) for _,y in edges(c))
def order(C,k):
    # Remove last factors of inverse = prefixes of original.
    inv=tuple(word(C[::-1],1<<i) for i in range(10))
    layer=Counter({inv:1});counts=[1];size=[1]
    # Terminal flags on x=1, tracking all histories attaining a particular pattern.
    hits={(inv,''):1}
    for _ in range(k):
        ns=Counter();nh=Counter()
        for col,n in layer.items():
            for v,out in edges(col):
                if live(out):ns[out]+=n
        for (col,h),n in hits.items():
            # residual col carries final signal to the current one
            signal=lin(col,word(C,1))
            for v,out in edges(col):
                if live(out):nh[out,h+str(dot(metric[v],signal))]+=n
        layer=ns;hits=nh
        counts.append(sum(layer.values()));size.append(len(layer))
        assert sum(hits.values())==counts[-1]
    assert list(layer)==[tuple(1<<i for i in range(10))]
    data={h:n for (c,h),n in hits.items()}
    print(k,'prefixes',counts,'sum',sum(counts),'hit histories at 1',len(data),'maximum multiplicity',max(data.values()))
    return dict(k=k,prefixes=counts,total=sum(counts),residuals=size,hits=data)
if __name__=='__main__':save('orders',[order(g,5),order(a,7)])
