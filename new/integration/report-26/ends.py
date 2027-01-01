"""Peak total read decision. Pseudo-polynomial for an explicit bank.
Separate from the compressed polynomial mirror compiler."""
from law import *
def select(hist,k):
    bill=price(hist,k);b=bill['B']
    if b<2:return 2*b
    if bill['H']>2*b*k:return 2*b
    if bill['H']-bill['D']<=b*k:return b+1
    if b==2:return 4
    # high entries, high pairs, low entries
    for r in range(1,k+1):
        u=k-r;front={(0,0,0)}
        for (c,d),n in hist.items():
            vals=set()
            for p in range(max(0,c+d-k),d+1):
                z=c+d-p
                for x in range(min(p,r)+1):
                    for y in range(min(z-p,r-x)+1):
                        if z-x-y<=u:vals.add((x+y,x,z-x-y))
            for _ in range(n):
                front={(h+i,a+j,l+t)for h,a,l in front for i,j,t in vals if
                       h+i<=r*(b+1)and a+j<=r*(b-1)and l+t<=b*u}
        if any(h==r*(b+1)and l>=u for h,a,l in front):return b+2
    return 2*b
if __name__=='__main__':
    from itertools import permutations,combinations_with_replacement
    from functools import lru_cache
    # exact cover recursion. Enumerate all nonempty label subsets, both test orders independently.
    @lru_cache(None)
    def local(x,y,b):
        n=x+y
        def depths(order):
            if n>b+(order[-1]>=x):return
            inv=[order.index(i)+1 for i in range(n)]
            if order[-1]>=x:inv[order[-1]]-=1
            return inv
        v=[u for p in permutations(range(n))if(u:=depths(p))]
        return min((max(a+c for a,c in zip(p,q))for p in v for q in v),default=100)
    def brute(g,k,b):
        from itertools import product
        @lru_cache(None)
        def solve(g,k):
            if not k:return 100 if any(g)else 0
            res=100
            for row in product(*[range(2) if v else [0] for v in g]):
                if not any(row):continue
                left=tuple(v-u for v,u in zip(g,row))
                if max(left)>=k or sum(left)<k-1:continue
                x=sum(i*j for i,j in zip(row[::2],row[1::2]))
                res=min(res,max(local(x,sum(row)-2*x,b),solve(left,k-1)))
            return res
        return solve(sum(g,()),k)
    num=0
    for i in range(1,6):
        for g in combinations_with_replacement([(c,d)for c in range(1,4)for d in range(c+1)],i):
            if sum(sum(v)for v in g)>9:continue
            for k in range(max(g)[0],sum(sum(v)for v in g)+1):
                z=price(Counter(g),k);b=z['B']
                x=brute(g,k,b);assert x==select(Counter(g),k),(g,k,b,x)
                num+=1
    print('Independent two-order optima',num)
    for g in [[(2,2),(2,2),(2,1),(1,0)],[(2,2),(2,2),(2,2),(1,0)],[(2,2),(2,2),(2,0),(1,1)]]:
        print('peak',g,select(Counter(g),2))
