"""How many comparison tables can share literal designated operands?"""
from join import *
@cache
def alt(k,h):
    if h<0:return 0
    if k<2:return 1
    return alt(k-1,h)+((1<<(k-1))-1)*(1<<(k-2))*alt(k-2,h-2)
@cache
def rect(t,k,b):
    if b<0 or b>min(t,k):return 0
    if not t:return int(b==0)
    return (1<<b)*rect(t-1,k,b)+(((1<<k)-(1<<(b-1)))*rect(t-1,k,b-1)if b else 0)
def count(N,d,p,k):
    t=d-p;h=N-p-2*t
    assert h>=0 and p%2==0 and N%2==0 and t>=0
    return (1<<(p*k))*sum(rect(t,k,b)*(1<<(math.comb(k,2)-math.comb(k-b,2)))*alt(k-b,h)for b in range(min(t,k)+1))
def exhaust():
    # Canonical representatives for all (p,t), plus dependencies.
    total=0
    for N,maxK in [(2,4),(4,3),(6,2)]:
        M=tuple(1<<(i^1)for i in range(N))
        for p in range(0,N+1,2):
            for t in range((N-p)//2+1):
                S=tuple(1<<i for i in list(range(p))+list(range(p,p+2*t,2)))
                for E in [S,S+(sum(S),0)]:
                    for k in range(maxK+1):
                        values={gram(M,E+T)for T in product(range(1<<N),repeat=k)}
                        assert len(values)==count(N,p+t,p,k)
                        total+=1
    print('completion count checks',total)
    D={}
    for name,V in banks().items():
        if name not in ('E8','U8','E6','U6'):continue
        n=len(V);data=[]
        for r in range(n+1):
            by={}
            for I in combinations(range(n),r):
                A=tuple(sum(bit(V,i,j)<<s for s,j in enumerate(I))for i in I)
                p=rank(A)
                by.setdefault(p,[count(n,r,p,n-r),0]);by[p][1]+=1
            data.append(by)
        D[name]=data
        assert rank(V)==n and data[1][0][0]==1<<math.comb(n,2)
        print(name,'independent retained roles, possible table counts by retained rank',data)
    write('fibre',D)
if __name__=='__main__':exhaust()
