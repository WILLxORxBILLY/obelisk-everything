"""Static signed alphabet, rank-four exception and finite checks for the stable bound."""
from itertools import combinations as C,product
from functools import cache
import json
assert __debug__
def mul(a,b):
    x,s=a;y,t=b
    return x^y,s^t^(sum((y&((1<<j)-1)).bit_count() for j in range(x.bit_length())if x>>j&1)%2)
def norm(k,v):
    return mul(v,(15,0)) if k==4 and v[0]&8 else v
def hit(k,i,v):
    return norm(k,mul((1<<i,0),v))
def swap(k,i,v):
    x,s=v;a=x>>i&1;b=x>>(i+1)&1
    y=x^((a^b)*(3<<i)),s^(a&b)
    if k==4:y=mul(y,(1<<[2,3,0][i],int(i==0)))
    return norm(k,y)
def perm(i,x):return x+int(i==x)-int(i+1==x)
def size(k):return 8 if k==4 else 1<<k
def check(k):
    for v in product(range(size(k)),range(2)):
        for i in range(k):
            assert hit(k,i,hit(k,i,v))==v
            for j in range(i):
                a=hit(k,i,hit(k,j,v));b=hit(k,j,hit(k,i,v))
                assert a==(b[0],b[1]^1)
        for i in range(k-1):
            assert swap(k,i,swap(k,i,v))==v
            for x in range(k):
                assert swap(k,i,hit(k,x,v))==hit(k,perm(i,x),swap(k,i,v))
            if i<k-2:
                assert swap(k,i,swap(k,i+1,swap(k,i,v)))==swap(k,i+1,swap(k,i,swap(k,i+1,v)))
            for j in range(i-1):
                assert swap(k,i,swap(k,j,v))==swap(k,j,swap(k,i,v))
    return [k,size(k),2*size(k)]
def move(t,a,b,v):
    k=len(t)
    i=t.index(a);u=tuple(sorted([b]+[c for c in t if c!=a]));j=u.index(b)
    v=hit(k,i,v)
    while i!=j:
        h=1 if i<j else -1
        v=swap(k,min(i,i+h),v)
        i+=h
    return u,v
def paths(k):
    n=k+2;cnt=0
    for t in C(range(n),k):
        c,d=sorted(set(range(n))-set(t))
        for a in t:
            for b in t:
                if a==b:continue
                for v in product(range(size(k)),range(2)):
                    u,w=move(t,a,c,v);l,h=move(t,b,d,v)
                    assert move(u,c,a,w)==(t,v)
                    m,x=move(u,b,d,w);q,y=move(l,a,c,h)
                    assert m==q and x==(y[0],y[1]^1)
                    cnt+=1
    return cnt
def sym(x,y):return ((x&y).bit_count()^x.bit_count()*y.bit_count())&1
def small(k):
    # Exhaust every isotropic subspace by adding one orthogonal generator.
    L={frozenset([0])};seen=set();stats=[]
    while L:
        K=set()
        for U in L:
            for x in range(1,1<<k):
                if x not in U and all(not sym(x,y) for y in U):
                    K.add(U|{x^y for y in U})
        out=[]
        for U in L:
            if U in seen:continue
            O={U};todo=[U]
            while todo:
                V=todo.pop()
                for i in range(k-1):
                    W=frozenset(x^((((x>>i)^(x>>(i+1)))&1)*(3<<i)) for x in V)
                    if W not in O:todo.append(W);O.add(W)
            seen.update(O)
            if len(O)<len(U):
                out.append([len(O),len(U),sorted(U)])
                assert U=={0,(1<<k)-1} or (2*len(O)>=len(U) and any(x.bit_count()==2 for x in U))
        stats.append([len(L),sorted(out)])
        L=K
    return stats
def hard(m):
    pairs=[((j+1,m+1-i),(i,j)) for j in range(2,m)for i in range(1,min(j,m-j))]
    r=len(pairs)
    assert len({p for pair in pairs for p in pair})==2*r
    assert all(max(f)<min(a) for k,(_,f) in enumerate(pairs)for a,_ in pairs[k:])
    assert r==(m-2)**2//4==min((j-1)*(j-2)//2+(m-j)*(m-j-1)//2 for j in range(1,m+1))
    return [m+2,r,(r+1)//2]
if __name__=='__main__':
    print(json.dumps(dict(algebra=[check(k)for k in range(2,10)],paths=[paths(k)for k in range(2,6)],
        spaces=[small(k)for k in range(2,8)],hard=[hard(m)for m in range(4,43)])))
