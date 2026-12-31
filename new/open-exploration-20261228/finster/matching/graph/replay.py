"""All Demicube subsets, rational 2-by-2 tests, explicit transitive orbit counts."""
import csv
from fractions import Fraction as F
from collections import Counter
assert __debug__
masks=[x for x in range(32) if (bin(x).count('1')%2)==0]
for name,edges,p in [('incidence',25,F(47,50)),('forest',22,F(554,607))]:
    with open(name+'.csv') as f:
        rows=[list(map(int,r))for r in list(csv.reader(f))[1:]]
    assert len(rows)==160 and sorted((i,x)for i,j,x,a,h in rows)==[(i,x)for i in range(10)for x in masks]
    avail={(i,x)for i,j,x,a,h in rows if a}
    assert avail=={(k+5*(1-((x>>k)&1)),x)for x in masks for k in range(5)}
    H={(i,x)for i,j,x,a,h in rows if h}
    assert len(H)==edges and H<=avail
    nb=[sum(1<<i for i,x in H if x==m) for m in masks]
    minB=[10]*17
    seen=[0]
    for e in nb:
        seen.extend([z|e for z in seen])
    for t,z in enumerate(seen):
        k=t.bit_count()
        minB[k]=min(minB[k],z.bit_count())
    def valid(n,m,s):
        # diagonal normalized by uniform conditional masses
        return (8+n*(F(14,100)-s))*(10+m*(F(315,1000)-s))>=n*m*(s-F(21,100))**2
    assert all(valid(10-z,k,p)for k,z in enumerate(minB))
    # uniform average under signed-coordinate translations and cyclic shifts
    counts=Counter()
    for r in range(5):
        for mask in masks:
            for i,x in H:
                k=(i%5+r)%5
                y=(((x<<r)&31)|(x>>(5-r)))^mask
                counts[k+5*((i//5)^((mask>>k)&1)),y]+=1
    assert set(counts)==avail and set(counts.values())=={edges}
    print(name,'D subset controls',len(seen),'transitive orbit weight',F(edges,80))
    if edges==25:
        assert [min(m for m in range(17) if valid(k,16-m,p))for k in range(11)]==[0,2,4,6,7,9,10,12,13,15,16]
    else:
        assert [min(m for m in range(17) if valid(k,16-m,p+F(1,10**10)))for k in range(11)]==[0,1,3,5,7,8,10,11,13,14,16]
# Exact upper limits for conflict graphs from the neighborhood overlap count.
def partitions(n,h=1):
    if n==0:
        yield ()
    for a in range(h,n+1):
        for rest in partitions(n-a,a):yield (a,)+rest
for budget,order in [(4,10),(3,7)]:
    for ds in partitions(budget):
        if order==10 and len(ds)<2:continue
        capacities=sum({1:1,2:3,3:5}[d]for d in ds)
        assert capacities<order-len(ds)
print('All excess degree partitions passed')
