"""Exact six-label kernel checks. Python 3, no dependencies."""
from itertools import product,combinations
def spaces(m,n):
    # All n-dimensional row spaces of m bits via reduced row-echelon bases
    for piv in combinations(range(m),n):
        rows=[]
        for p in piv:
            free=[j for j in range(p+1,m) if j not in piv]
            rows.append([1<<p|sum(a<<j for a,j in zip(bits,free))
                         for bits in product((0,1),repeat=len(free))])
        for B in product(*rows):
            yield span(B)
def span(B):
    L=[0]
    for x in B: L.extend([x^y for y in L])
    return tuple(L)
def delta(x):return int(x!=0)^((x.bit_count()*(x.bit_count()-1)//2)%2)
def D(x,k):return sum(delta((x>>(4*i))&15) for i in range(k))%2
def legal(S,d):
    size=1
    while size<len(S):
        for i in range(size):
            if d[S[i]]^d[S[size]]!=d[S[size+i]]:return False
        size*=2
    return True
def liftable(S,d):
    K=set(S)
    for x in range(1,len(d)):
        if x in K: continue
        V=[x^y for y in S]
        if legal(S+tuple(V),d):return x
        K.update(V)
    return None
for k in (1,2):
    d=[D(x,k) for x in range(1<<(4*k))]
    n=hit=0
    for S in spaces(4*k,2*k-1):
        n+=1
        if legal(S,d):
            hit+=1
            assert liftable(S,d)
    print('sites',k,'all defect-one kernels',n,'legal',hit,'extendible',hit)
def E(z,w,t):return z^2*w^7*t
def embed(z,w,a,b):return E(z,w,a)|E(z,w,b)<<4|E(z,w,a^b)<<8
S=span([embed(int(i==0),int(i==1),int(i==2),int(i==3)) for i in range(4)])
d=[D(x,3) for x in range(4096)]
assert len(set(S))==16 and legal(S,d)
assert all(d[x]==((x&3).bit_count()&1) for x in S)
assert liftable(S,d) is None
print('sites 3 defect-two example',sorted(S))
print('legal True, correction mask 3, proper one-dimension enlargements successful 0 of 255')
G=(0,1,2,4,8,15)
T={}
for a,b,c in product(G,repeat=3):
    x=a|b<<4|c<<8
    f=(sum(i!=0 for i in (a,b,c))+(x&3).bit_count())&1
    assert T.setdefault(min(x^k for k in S),f)==f
assert len(T)==154
print('actual tuples',len(G)**3,'occupied words',len(T),'available',256,'corrected ones',sum(T.values()))
print('sites 5 with two singleton planes: occupied',len(T)*4**2,'available',256*4**2)
# Reversal: replace the third t=a+b with t=a, introducing nonlinearity
bad=span([embed(1,0,0,0),embed(0,1,0,0),embed(0,0,1,0),7<<4])
assert not legal(bad,d)
x,y=next((x,y) for x,y in product(bad,repeat=2) if d[x]^d[y]!=d[x^y])
print('reversal fails linearity at',x,y,x^y,'values',d[x],d[y],d[x^y])
# Check all active linear and affine h choices on a pair. Count h variation
# independently for each quotient word, then compare the product formula.
for ell in range(1,16):
    vals=[set() for i in range(16)]
    for x,y in product(G,repeat=2):
        vals[x^y].add((ell&x).bit_count()&1)
    assert all(len(A)==1+int(z==0 or (ell&z).bit_count()%2==1) for z,A in enumerate(vals))
    assert sum(len(A)==1 for A in vals)==7
num=sum(a<3 and b<3 and c<3 and len(vals[t])==1 for a,b,c,t in product(range(4),range(4),range(4),range(16)))
assert num==189 and (1024-4*num)//4==67
print('15 active pair functionals: 7 rigid values each. With three active singles: rho 189/1024, p at least 67/256')
