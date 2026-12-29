"""Independent F22 minimization and reachability on all 256 ordered input pairs."""
from itertools import product
from collections import Counter
import json
if not __debug__: raise RuntimeError("Enable assertions")
V=range(16)
B=[[sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(4))%2 for y in V] for x in V]
T=[[v^a if B[a][v] else v for v in V] for a in V]
P=[[v^a if B[a][v] else 0 for v in V] for a in V]
pairs=list(product(V,V))
def pack(sig):
    keys={}
    return [keys.setdefault(k,len(keys)) for k in sig]

def audit(turns,products):
    actions=[T[a] for a in turns]+[P[g] for g in products]
    steps=[[16*m[x]+m[y] for m in actions] for x,y in pairs]
    classes=pack(x^y for x,y in pairs)
    while True:
        split=pack((classes[i],tuple(classes[j] for j in row)) for i,row in enumerate(steps))
        if classes==split: break
        classes=split
    # Build the pulled tests independently of the partition refinement.
    probes=set(products)
    while True:
        old=len(probes)
        probes.update(T[t][p] for p in list(probes) for t in turns)
        if old==len(probes):break
    span={0}
    for p in probes:span.update([x^p for x in span])
    def predicted(x,y):
        z=x^y
        if not z:return (0,)
        if any(B[p][z] for p in probes):return (z,min(x,y))
        return (z,tuple(B[p][x] for p in sorted(probes)))
    assert classes==pack(predicted(x,y) for x,y in pairs)
    assert classes==pack((x^y,tuple(P[p][x]^P[p][y] for p in sorted(probes))) for x,y in pairs)
    count=len(set(classes))
    assert count==1+(16//len(span)-1)*len(span)+(16-16//len(span))*8
    returns=0
    for i,(x,y) in enumerate(pairs):
        if x*y==0 or x==y:continue
        stack=[i]
        seen={i}
        while stack:
            j=stack.pop()
            if classes[i]==classes[j] and i!=j:
                a,b=pairs[j]
                assert a*b and B[x][y]==B[a][b]
                returns+=1
            for k in steps[j]:
                if k not in seen:stack.append(k);seen.add(k)
    return count,returns

menus=[(i,j) for i in [()]+[(k,) for k in range(1,16)]
             for j in [()]+[(k,) for k in range(1,16)]]
menus += [((1,2,4,8),(1,)),((1,2,4,8),(1,4)),((),(1,2,4)),
          ((1,2,5,8),(1,)),(tuple(range(1,16)),tuple(range(1,16)))]
results=[audit(*menu) for menu in menus]
# Concrete failure when the view retains only B(c+d, child).
u,v=14,10
start=(u,v)
after=(P[u][u],P[u][v])
later=(P[u][after[0]],P[u][after[1]])
assert (P[u][later[0]],P[u][later[1]])==after
assert [B[12][x^y] for x,y in (start,after,later)]==[1,1,1]
assert [B[x][y] for x,y in (start,after,later)]==[1,0,0]
print(json.dumps(dict(menus=len(menus),states_per_menu=256,classes=sorted(Counter(x for x,y in results).items()),
    nonidentity_reachable_equivalent_ordered_pairs=sum(y for x,y in results),
    bit_changes_on_full_view_returns=0,thin_view_cycle=[start,after,later,after]),indent=2))
