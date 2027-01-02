"""Exact Clifford checks. Integer coefficients times powers of i. Positive common square roots omitted."""
from itertools import combinations
from collections import Counter
def bits(x):
    while x:
        a=x&-x
        yield a
        x-=a
def mul(a,b):
    x,p=a;y,q=b
    return x^y,(p+q+2*sum((y&(t-1)).bit_count()for t in bits(x)))%4
def dagger(a):
    x,p=a
    return x,(-mul(a,(x,0))[1])%4
def rotate(j,v):
    return mul(j,v) if mul(j,v)!=mul(v,j) else v
def monomial(v,i):
    # gamma_{2r}=Z...ZX, gamma_{2r+1}=Z...ZY
    x,p=v
    for t in reversed(list(bits(x))):
        a=t.bit_length()-1
        z=1<<(a//2)
        p+=2*(i&(z-1)).bit_count()+(a&1)*(1+2*bool(i&z))
        i^=z
    return i,(p%4)
def apply(v,state):
    out=Counter()
    for (i,p),n in state.items():
        x,q=monomial(v,i)
        out[x,(q+p)%4]+=n
    return out
def add(*V):
    out=Counter()
    for v in V:out.update(v)
    return Counter({(x,p):n-out[x,p+2] for x in set(i for i,y in out)for p in (0,1)if (n:=out[x,p])!=out[x,p+2]})
def inj(k,sign):
    B=[1<<(2*j)for j in range(k)]
    D=[1<<(2*k+j)for j in range(k)]
    p=(int(k==4)+2*sign)%4
    J=sum(D),p;M=sum(B),p
    assert mul(J,J)==mul(M,M)==(0,2)
    Z=list(zip(D,B))
    fixes=[];bad=0
    for T in range(1<<k):
        G=(0,0)
        for i,(d,b)in enumerate(Z):
            if T>>i&1:G=mul(G,mul((d,0),(b,0)))
        fix=rotate(J,dagger(G))
        assert fix[0].bit_count()%2==0
        assert mul(fix,G)==(0,0) if T.bit_count()%2==0 else mul(fix,G)==J
        fixes.append(fix)
    for x in range(1<<(k//2)):
        v=Counter({(x<<k,0):1})
        target=add(v,apply(J,v))
        y=add(v,apply(M,v))
        for d,b in Z:y=add(y,apply((d|b,2),y)) # data index larger than b
        branches=[Counter()for _ in fixes]
        for (i,r),n in y.items():branches[i%len(fixes)][i,r]=n
        for T,w in enumerate(branches):
            assert sum(n*n for n in w.values())==2
            assert add(apply(fixes[T],w))==target
            bad+=add(apply(fixes[T^1],w))!=target
    assert bad==len(fixes)*(1<<(k//2))
    print('k',k,'orientation',sign,'branches',len(fixes),'max pair products',max(x.bit_count()//2 for x,p in fixes),'basis-branches',bad,'all wrong-record controls failed')
def complement():
    # P=i^5 gamma_0...gamma_9. A=013578. B=2469.
    A=(427,0);B=(596,1);P=(1023,1)
    assert mul(P,P)==(0,0) and mul(A,A)==mul(B,B)==(0,2)
    print('A B',mul(A,B),'parity',P)
    for x in range(32):
        a,p=monomial(A,x);b,q=monomial(B,x)
        y,z=monomial(P,x)
        assert a==b and y==x and (p-q)%4==(z+mul(A,dagger(B))[1]-P[1])%4
    print('complement parity both sectors, 32 basis states')
def score(N,T):
    cols=[1<<j for j in range(N)]
    for t in T:
        cols=[x^t if (x&t).bit_count()%2 else x for x in cols]
    return sum(x.bit_count()!=1 for x in cols)
def test_scores():
    for d in range(10):
        L=[j for j in range(10)if j!=d]
        for t in range(0,1024):
            if t.bit_count()%2 or (t>>d)&1:continue
            z=sum(1<<j for j,i in enumerate(L)if t>>i&1)
            assert score(9,[z])==(0 if t.bit_count()<=2 else t.bit_count())
            assert score(9,[z,z])==0
    print('2560 missing-endpoint turns and their squares')
    # Products on 9 Majoranas, check the full labelled covariance by paired input stabilizers.
    layers=Counter()
    for a,b in combinations(range(512),2):
        if a.bit_count()!=6 or b.bit_count()!=6:continue
        stabilizers=[(1<<j)|(512<<j) for j in range(9)]
        for t in [a,b]:stabilizers=[x^t if (t&x).bit_count()%2 else x for x in stabilizers]
        group=[0]
        for v in stabilizers:group+=[x^v for x in group]
        k=9-sum(z.bit_count()==2 for z in group)
        assert k==score(9,[a,b])
        layers[(a&b).bit_count(),k]+=1
    print('two six-turns (intersection,cost)',sorted(layers.items()))
if __name__=='__main__':
    complement()
    for k in [4,6]:
        for sign in [0,1]:inj(k,sign)
    test_scores()
