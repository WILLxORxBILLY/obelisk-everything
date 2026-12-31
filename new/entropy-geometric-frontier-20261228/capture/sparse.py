"""Adversarial change to the monitored alphabet of the two packet destinations."""
from collections import Counter
def product(j,q):
    # Carryless polynomial product, then reduction from high to low.
    v=0
    for i in range(4):
        if q&(1<<i):v^=j<<i
    for i in range(8,5,-1):
        if v>>i&1:v^=67<<(i-6)
    return v
tags={(j,q):q+16*product(j,q)for j in range(1,64) for q in range(1,16)}
inv={v:k for k,v in tags.items()}
assert len(inv)==945
assert Counter((x>>4) for x in range(256)if ((x&15)&(x>>4)).bit_count()%2)==Counter({i:8 for i in range(1,16)})
for j,y in [(26,789),(27,837)]:
    assert inv[y]==(j,5)
    twins=[(k,inv[t^y])for k,t in tags.items()if t^y in inv and k[0]<inv[t^y][0]]
    assert len(twins)==427
    assert all(a!=b and j not in [a,b] and q^r==5 for (a,q),(b,r)in twins)
    assert set(Counter(tuple(sorted([q,r])) for (a,q),(b,r)in twins).values())=={61}
    assert not any(a^b==y for a in [789,837] for b in [789,837])
    print(j,y,"two contacts in full alphabet",len(twins),"first",twins[0],"restricted two-site alphabet 0")
print('PASS')
