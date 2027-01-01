"""Splice reversible binary register orbits, with oldest bit at position zero."""
import json
from pathlib import Path
assert __debug__
def bit(x):return x.bit_count()%2
def flip(g,x):return (x>>1)|(((x&1)^g[x>>1])<<(len(g).bit_length()-1))
def cycles(g):
    seen=set();C=[]
    for i in range(2*len(g)):
        if i in seen:continue
        c=[];x=i
        while x not in seen:
            c.append(x);seen.add(x);x=flip(g,x)
        assert x==i
        C.append(c)
    return C
def tree(rule):
    f=rule.copy();n=len(f);c=cycles(f);index={x:i for i,y in enumerate(c)for x in y}
    par=list(range(len(c)))
    def root(k):
        while k!=par[k]:k=par[k]
        return k
    joins=[]
    for j in range(n):
        a,b=map(root,[index[2*j],index[2*j+1]])
        if a!=b:par[a]=b;f[j]^=1;joins.append(j)
    assert len(joins)==len(c)-1 and len(cycles(f))==1
    return f,joins,c
def transit(f,h):
    u=f.copy()
    yield u.copy(),[]
    while u!=h:
        p=next(i for i in range(len(u))if u[i]!=h[i])
        u[p]^=1
        a,b=cycles(u);A=set(a)
        q=next(i for i in range(len(u)) if u[i]!=h[i] and ((2*i in A)!=(2*i+1 in A)))
        u[q]^=1
        assert len(cycles(u))==1
        yield u.copy(),[p,q]
def character(f,k):
    return 2*sum((-1)**(b^bit(i&k)) for i,b in enumerate(f))
def spectrum(m,k):
    base=[bit(i&k) for i in range(1<<(m-1))]
    f,j,a=tree(base)
    h,l,b=tree([1-x for x in base])
    C={};path=[]
    for u,e in transit(f,h):
        v=character(u,k);C.setdefault(v,u)
        path.append([v,e])
    lo=-2**m+4*(len(b)-1);hi=2**m-4*(len(a)-1)
    assert set(C)==set(range(lo,hi+1,8))
    if m>=3:assert all(v%8==4 for v in C)
    return C,dict(m=m,k=k,cycles=[len(a),len(b)],upper=hi,lower=lo,joins=[j,l],path=path,spans=[list(map(len,c))for c in [a,b]])
def inventory(w):
    n=len(w);t=w+w[:10]
    count=[[0]*4 for _ in range(2)];bias=[[0]*4 for _ in range(2)]
    for i in range(n):
        a,b,c,d,e,f=t[i:i+11:2]
        s=(-1)**(a^c^d^f)
        for j,h in enumerate([(a^c)+2*f,(a^e)+2*(b^f)]):
            count[j][h]+=1;bias[j][h]+=s
    return count,bias
def bits(w):return ''.join(map(str,w))
def fullcycle(g):
    c,=cycles(g)
    return [x&1 for x in c]
def check(g):
    s=character(g,40)
    c,d=inventory(fullcycle(g))
    assert d==[[s//4]*4]*2
    for u,k in zip(c,[8,130]):
        t=character(g,k)
        assert u==[256+s0*(t//4)for s0 in (1,-1,-1,1)]
        assert all(v%2 for v in u)
    return [s,character(g,8),character(g,130)]
def small(m):
    seen=[set()for _ in range(1<<(m-1))]
    for x in range(1<<(1<<(m-1))):
        f=[x>>j&1 for j in range(1<<(m-1))]
        if len(cycles(f))==1:
            for k,V in enumerate(seen):V.add(character(f,k))
    for k,V in enumerate(seen):assert set(spectrum(m,k)[0])==V
for m in range(2,6):small(m)
C,cert=spectrum(10,40)
print('All masks exhaustively matched at orders 2 through 5')
print('Order ten, ideal cycles, range, cardinality',cert['cycles'],cert['lower'],cert['upper'],len(C))
spec=[]
for v,u in sorted(C.items()):
    s,a,b=check(u);assert s==v
    spec.append(dict(S=s,Q=a,R=b,rule=bits(u)))
print('Closest',[(x['S'],x['Q'],x['R']) for x in spec if abs(x['S'])==4])
w=fullcycle(tree([0]*1024)[0])
assert inventory(w)==([[512]*4]*2,[[0]*4]*2)
print('Order eleven all clear',len(w))
Path('spectra.json').write_text(json.dumps(dict(proof=cert,samples=spec,eleven=bits(w)),separators=(',',':'))+'\n')
def improve(g):
    g=g.copy();seq=[]
    while character(g,130)<-4:
        idx=[i for i,b in enumerate(g)if b!=bit(i&130)]
        for p in idx:
            g[p]^=1;A=set(cycles(g)[0])
            q=next((q for q in idx if (bit(170&(p^q))==bit(138&(p^q))==1)and ((2*q in A)!=(2*q+1 in A))),None)
            if q is not None:
                g[q]^=1;seq.append([p,q]);break
            g[p]^=1
        else:raise AssertionError()
    assert check(g)==[4,-4,-4]
    return seq,g
seq,g=improve(C[4])
print('Three simultaneous minima',seq,check(g))
Y=json.load(open('spectra.json'));Y.update(dict(sharp=bits(g),swaps=seq))
Path('spectra.json').write_text(json.dumps(Y,separators=(',',':'))+'\n')
