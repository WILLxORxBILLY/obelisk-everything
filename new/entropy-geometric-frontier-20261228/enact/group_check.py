"""Check the charge-pair subgroup by independent binary turn products and span ranks."""
from itertools import product,permutations
from collections import Counter
from math import comb
if not __debug__: raise RuntimeError('enable assertions')

def rank(xs):
    d={}
    for x in xs:
        while x:
            i=x.bit_length()
            if i not in d:
                d[i]=x
                break
            x ^= d[i]
    return tuple(d.values())

def phi(w,v):return (w^v,w) # R0=T_g T_s : s -> s+g, g -> s
def turns(m,p,q):
    return {(w,p[w]) for w in range(1<<m)} | {(q[v],v) for v in range(1<<m)}

def dims(m,edges):
    assert (0,0) in edges
    d=rank(w | (v<<m) for pair in edges for w,v in (pair,phi(*pair)))
    assert len(d)%2==0
    r=len(d)//2
    def wedge(w,v):
        return sum(((((w>>i)&(v>>j))^((w>>j)&(v>>i)))&1) << (m*i+j)
                   for i in range(m) for j in range(i+1,m))
    mask=(1<<m)-1
    c=rank(wedge(x&mask,y>>m)^wedge(y&mask,x>>m) for x in d for y in d)
    assert len(c)==comb(m,2)-2*comb(m-r,2)
    return r,len(c),3<< (len(d)+len(c))

def actual(m,edges):
    # Full nondegenerate ambient, including dual leaves.
    n=2+2*m
    unit=tuple(1<<i for i in range(n))
    dual=(2,1)+unit[m+2:]+unit[2:m+2]
    def trans(x):
        return tuple(a^x if (x&b).bit_count()%2 else a for a,b in zip(unit,dual))
    def act(A,v):
        y=0
        while v:
            y ^= A[(v&-v).bit_length()-1]
            v &= v-1
        return y
    def mul(A,B):return tuple(act(A,v) for v in B)
    gen=[mul(trans(1|(w<<2)),trans(3|(v<<2))) for w,v in edges]
    assert all(mul(A,mul(A,A))==unit for A in gen)
    todo=[unit]
    seen=set(todo)
    for A in todo:
        for B in gen:
            C=mul(A,B)
            if C not in seen:
                seen.add(C)
                todo.append(C)
    return len(seen)

for m in range(3):
    counts=Counter()
    for p,q in product(permutations(range(1<<m)),repeat=2):
        edges=turns(m,p,q)
        # Centre the chosen plane on the first edge.
        centred={(w,v^p[0]) for w,v in edges}
        size=actual(m,edges)
        assert dims(m,centred)[-1]==size
        counts[size]+=1
    print('m',m,'all pivot permutations, group order : frequency',sorted(counts.items()))

def linear(m,x):
    y=0
    for i in range(0,m-1,2):
        a,b=phi(x>>i&1,x>>(i+1)&1)
        y |= a<<i | b<<(i+1)
    if m%2:y |= x&(1<<(m-1))
    return y
for m in range(10):
    I=tuple(range(1<<m))
    J=tuple(linear(m,x) for x in I)
    K=tuple(J[x] for x in J)
    assert all(J[K[x]]==x for x in I)
    fixed=dims(m,turns(m,I,I))
    affine=dims(m,turns(m,J,J))
    paired=dims(m,turns(m,J,K))
    assert fixed==affine and fixed[0]==m and paired[0]==(m+1)//2
    print('m',m,'(r, central dimension, order) affine',affine,'paired',paired)
print("PASS")
