"""Fresh-actor separation, disjoint placements and rank. All arithmetic exact."""
from itertools import combinations,product
from functools import cache
from math import comb,factorial
from collections import defaultdict,Counter

def part(s,m):
    if s==0:yield ();return
    for a in range(1,min(s,m)+1):
        for b in part(s-a,a):yield (a,)+b
def panels(n):
    for i in range(n+1):
        for a,b in product(part(i,i),part(n-i,n-i)):
            yield tuple(sorted(a+tuple(-k for k in b)))
def slots(X):
    d=sum(map(abs,X));a=sum((abs(x)+int(x>0))//2 for x in X)
    return a,d-a

@cache
def shuf(v,prev=False):
    if not v:return (1,)
    out=[0]*(sum(map(abs,v))+1)
    for x,n in Counter(v).items():
        w=list(v);w.remove(x)
        if abs(x)>1:w.append((1 if x>0 else -1)-x)
        inc=int(prev and x<0)
        for j,a in enumerate(shuf(tuple(sorted(w)),x>0)):out[j+inc]+=n*a
    while not out[-1]:out.pop()
    return tuple(out)
def place(x,m):
    d=sum(map(abs,x))
    return sum(n*comb(m+v,d) for v,n in enumerate(shuf(tuple(sorted(x)))))
@cache
def total(X):
    if not X:return 1
    z=0
    for x,m in Counter(X).items():
        if x<0:continue
        Y=list(X);Y.remove(x);Y=[-j for j in Y]
        if x>1:Y.append(x-1)
        z+=m*total(tuple(sorted(Y)))
    return z

def marked(v,m):
    tab=Counter()
    def step(i,mask):
        if i==len(v):
            j=mask
            while True:
                tab[j]+=1
                if j==0:break
                j=(j-1)&mask
            return
        x=v[i]
        for places in combinations(range(2*m),abs(x)):
            if any((a%2==0)!=(bool(x>0)^(j%2==1)) for j,a in enumerate(places)):continue
            r=sum(1<<a for a in places)
            if not r&mask:step(i+1,r|mask)
    step(0,0)
    return tab
def rank(a):
    # Exact fraction-free elimination.
    n=len(a);p=1
    for k in range(n):
        i=next((i for i in range(k,n) if a[i][k]),None)
        if i is None:raise AssertionError(('deficient',k,n))
        a[k],a[i]=a[i],a[k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                u=a[k][k]*a[i][j]-a[i][k]*a[k][j]
                a[i][j],r=divmod(u,p);assert r==0
        p=a[k][k]
    return n,abs(p).bit_length()
def audit():
    seen=0
    for d in range(7):
        for x in panels(d):
            a,b=slots(x)
            for m in range(max(a,b),d+3):
                y=x+(1,)*(m-a)+(-1,)*(m-b)
                assert place(x,m)*factorial(m-a)*factorial(m-b)==total(tuple(sorted(y)))
                seen+=1
    print('Exact singleton padding checks',seen)
    samples=[x for d in range(4) for x in panels(d)]
    for m in range(1,5):
        data={x:marked(x,m) for x in samples}
        for x,y in product(samples,repeat=2):
            q=sum((-1)**j.bit_count()*a*data[y][j] for j,a in data[x].items())
            assert q==place(x+y,m)
    print('Inclusion-exclusion on marked slots',4*len(samples)**2)
    for d in range(1,8):
        groups=defaultdict(list)
        for x in panels(d):groups[slots(x)].append(x)
        z=[0]*3
        for g in groups.values():
            for x,y in combinations(g,2):
                for j,v in enumerate([(),x,y]):
                    if any(place(x+v,m)!=place(y+v,m) for m in range(2*d+1,4*d+2)):
                        z[j]+=1;break
                else:raise AssertionError((x,y))
        print('Length',d,'same slot pairs',sum(z),'separations',z)
    shuf.cache_clear()
    for n in range(1,9):
        banks=[tuple(2*i for i in v) for v in part(n,n)]
        a=[[place(x+y,3*n) for x in banks] for y in banks]
        r,b=rank(a)
        print('Weight',n,'fixed paid length',6*n,'rank',r,'absolute determinant bits without pad factorials',b)
if __name__=='__main__':audit()
