"""Standard-library independent check. No files, imports or data from check.py."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import prod

if not __debug__:
    raise SystemExit("enable assertions")

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def rank(rows):
    rows=[list(map(Q,x)) for x in rows]
    count=0
    for j in range(len(rows[0])):
        pivot=next((x for x in rows if x[j]),None)
        if pivot is None:
            continue
        count+=1
        rows.remove(pivot)
        for i,y in enumerate(rows):
            if y[j]:
                f=y[j]/pivot[j]
                rows[i]=[z-f*g for z,g in zip(y,pivot)]
    return count

V=list(x for x in product([1,-1],repeat=5) if prod(x)==1)
def near(x,y):
    return dot(x,y)==1
N={x:frozenset(y for y in V if dot(x,y)==-3) for x in V}
for x in V:
    assert len(N[x])==5 and [sum(col) for col in zip(*N[x])]==[-3*t for t in x]
    for y in V:
        assert len(N[x]&N[y]) == (5 if x==y else 2 if near(x,y) else 0)
        # Conditional second moment = 4/25 + (m*m)/5.
        assert sum(dot(z,y)**2 for z in N[x])==20+dot(x,y)**2
        assert (3+dot(x,y))== (8 if x==y else 4 if near(x,y) else 0)
assert rank([[3+dot(x,y) for x in V] for y in V])==6
assert rank([[2*int(x==y)+int(near(x,y)) for y in V] for x in V])==6
# Generate clique poset by peeling off a distinguished element.
def generate(labels,chosen=frozenset()):
    if len(chosen)>=4:
        yield chosen
    while labels:
        h,*labels=labels
        yield from generate([j for j in labels if near(h,j)],chosen|{h})
cliques=list(generate(V))
assert max(map(len,cliques))==5
assert {z for z in cliques if len(z)==5}==set(N.values())
count=0
for x,y in combinations(V,2):
    if y not in N[x]:
        continue
    count+=1
    J=set(V)-{x,y}
    assert sum(near(u,v) for u,v in combinations(J,2))==60
    full=[z for z in cliques if z<=J and len(z)==5]
    partial=[z for z in cliques if z<=J and len(z)==4 and max(len(z&b) for b in full)<=2]
    assert len(full)==6 and len(partial)==10
    assert set(partial)=={N[j]&J for j in V if not N[j]<=J}
    assert rank(list(J))==5
    columns=[[int(k in g) for k in J] for g in partial]
    assert all(map(sum,zip(*columns)))
    assert rank(columns)==9
    # All single-column deletions independent iff the null generator has no zero.
    assert all(rank(columns[:i]+columns[i+1:])==9 for i in range(10))
assert count==40
print('All 40 omitted opposite pairs, every residual deletion, incidence and 6D Gram verified')

# Reconstruct degree <=4 via Lagrange basis in integer coordinate u = 1000 t.
def times(p,q):
    z=[Q(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            z[i+j]+=x*y
    return z
def poly(f):
    c=[Q(0)]*5
    for k in range(-2,3):
        b=[f(Q(k,1000))]
        for j in range(-2,3):
            if j!=k:
                b=times(b,[Q(-j,k-j),Q(1,k-j)])
        c=[z+x for z,x in zip(c,b)]
    return c
def bound(f,n,c):
    a=poly(f)
    assert not any(a[:n]) and sum(map(abs,a)) * 1000**n<=c,(a,n,c)

def g(i,t):
    return Q(5,2)*(1+i*t)**2-1
def mark(f):
    return (f(1)+3*f(-1))/4
def v(i,t):
    return 16*(Q(47,50)-t/100-Q(7,50)*g(i,t)*mark(lambda j:g(j,t)))
def mean(t):
    return mark(lambda i:v(i,t))
def weight(i,j,q,t):
    # Expand K from the scalar, linear and tensor pieces.
    a,b=g(i,t)+1,g(j,t)+1
    return a+b+(Q(q*q,25)-1)*a*b+q*(1+i*t)*(1+j*t)
for i,j in product([-1,1],repeat=2):
    bound(lambda t:weight(i,j,5,t)-10-10*(i+j)*t,2,10)
    bound(lambda t:weight(i,j,1,t)+6*(i+j)*t,2,40)
    bound(lambda t:weight(i,j,-3,t)+2,0,1)
    bound(lambda t:v(i,t)-mean(t),1,30)
    bound(lambda t:v(i,t)-10,0,1)
bound(lambda t:mean(t)-10-Q(416,25)*t,2,32)
for x in map(Q,range(5)):
    b=Q(7,50)*(x-1)**2
    w=2*x+2*x/5-Q(24,25)*x*x
    p=b+(4*x+4*w)/16-Q(47,50)
    q=b+(4*x+5*w)/16-Q(47,50)
    assert 100*p==-(2*x-5)*(5*x-16)
    assert 25*q==-2*(x-2)*(2*x-5)
    assert 2*x-6*x/5-Q(16,25)*x*x+4*w==Q(4,25)*x*(65-28*x)
for u,v,t in product(map(Q,range(3)),repeat=3):
    a=(10+Q(416,25)*t-32*t*t)*u*u-60*t*u*v+9*v*v
    b=(10+14*t+170*t*t)*u*u+140*t*u*v
    assert a-b==(Q(66,25)-1452*t)*t*u*u+v*v+8*(v-Q(25,2)*t*u)**2
print('Reconstructed all degree-four bounds, homogeneous formulas and mixed factorization')
