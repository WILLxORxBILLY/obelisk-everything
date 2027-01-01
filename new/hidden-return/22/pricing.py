"""Complete incidence and insertion-cube tests. Re-execute the old split collision."""
from relay import *
import csv
def row(t,mask):
    selected=[u for u in t if mask>>u&1]
    return all((mask & ((1<<j)-1)).bit_count()%2==i%2 for i,j in enumerate(selected))
def equations(n,mask):
    return [mask&~((1<<j)-1) for j in range(n)
            if mask>>j&1 and (mask&((1<<j)-1)).bit_count()%2]
def cube(n,h):
    t=[0]
    for i in range(1,n):t.insert(0 if h>>i&1 else len(t),i)
    return t
def price():
    vals=[]
    for n in range(2,10):
        pairs=[3<<i for i in range(n-1)]
        for m in range(1,1<<n):
            eq=equations(n,m)
            for h in range(0,1<<n,2):
                assert row(cube(n,h),m)==all(not bit(h,r) for r in eq)
        for t in permutations(range(n)):
            assert all(row(t,z)for z in pairs)==(t==tuple(range(n)))
        vals.append([n,1<<(n-1),2*n-2,n+1,3*n-1])
    # Enumerate every observer family of cost at most 4 on three sites.
    import itertools
    routes=list(permutations(range(3)))
    dist=Counter()
    for k in range(5):
        for family in itertools.combinations_with_replacement(range(1,8),k):
            cost=sum(m.bit_count()for m in family)
            if cost>4:continue
            c=sum(all(row(t,z)for z in family)for t in routes)
            dist[cost,c]+=1
    assert dist[4,1]==1 and sum(dist[j,1]for j in range(4))==0
    with open('data/prices.csv','w')as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['interiors','cube','min_taps','route','total']);w.writerows(vals)
    print('Insertion equations all masks n=2..9 and all 409112 permutations. Unique minimum on three sites.')
def old():
    for k in 'EU':
        d=book[k+'-63-94'];p,u,v,x=d['order']
        r,t=json.load(open('../21/data/install.json'))[k]['order'][4:]
        S=[(u,v,0),(v,p,0),(v,u,0)]
        def invlist(w):return [(a,j,i^1)for a,j,i in reversed(w)]
        B=invlist(S)
        F=[(u,p,0),(p,x,0),(u,p,1)]
        H=[(u,8,0),(r,u,0),(t,u,0),(u,8,0),(t,u,1),(r,u,1)]
        for j,(a,h) in enumerate([(S+B+F+H,S+F+B+H),(S+F+H+B,F+S+H+B)]):
            assert Counter(a)==Counter(h)
            for m in range(256):
                init=[g(q,m>>i&1)for i,q in enumerate(d['installed'])]
                def apply(w):
                    V=init+[pair(init[p],init[u])]
                    if j:V[8]=pair(V[8],init[u]);V[x]=pair(V[x],pair(init[p],init[u]))
                    log=[];src=[]
                    for i,l,rev in w:
                        if (i,l,rev)==F[0]:src.append(V[u][0])
                        log.append(hit(V[i],V[l]))
                        if log[-1]:V[l]=mul(V[l],inv(V[i])if rev else V[i])
                    return V,src,sum(log)
                orig=apply(a);alt=apply(h)
                assert orig[0]==alt[0]and orig[1]!=alt[1]and orig[2]==alt[2]
    print('Old direct service collision with equal per-call addressed histograms, all root signs E/U')
if __name__=='__main__':
    price();old()
