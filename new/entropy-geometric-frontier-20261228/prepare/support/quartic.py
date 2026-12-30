"""Exclude every quartic first gain after two ancillary products."""
from pathlib import Path
from collections import Counter
from itertools import combinations
from functools import lru_cache
import json,sys,hashlib
import os
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('enable assertions')
def indices(n):
    while n:
        u=n&-n
        yield u.bit_length()-1
        n^=u
def span(cols):
    V=[0]
    for v in cols:V.extend([x^v for x in V])
    return V
class Basis(dict):
    def reduce(self,x,v=0):
        while x:
            i=x.bit_length()
            if i not in self:break
            y,w=self[i]
            x^=y;v^=w
        return x,v
    def add(self,x,v=0):
        x,v=self.reduce(x,v)
        if not x:return v
        self[x.bit_length()]=x,v
        return None
def bit(x):return x.bit_count()&1
def array(n):return [sum(((j>>i)&1)<<j for j in range(1<<n))for i in range(n)]
ALL=(1<<512)-1; HALF=(1<<256)-1
word=Path('../../cycle/winner.txt').read_text().strip()
assert len(word)==512
X=[int((word+word)[j:j+9],2) for j in range(512)]
assert len(set(X))==512
A=[sum(((x>>i)&1)<<j for j,x in enumerate(X))for i in range(9)]
L=span(A);V=span(array(9))
def diff(x):return (x^(x>>256))&HALF
def derivatives(f,u):
    z=f
    for i in indices(u):
        j=1<<i;mask=V[j]
        z=((z&mask)>>j)|((z<<j)&mask)
    return z^f
def quartics():
    # Store a correction in the ordinary 512-bit truth order for each pivot.
    B=Basis();K=[]
    for j in range(1,4):
        for t in combinations(range(9),j):
            x=y=ALL
            for i in t:x&=A[i];y&=V[1<<i]
            f=B.add(diff(x),y)
            if f is not None:K.append(f)
    assert len(B)==125 and len(K)==4
    eqs=[]
    for j in range(1,257):
        if j in B:continue
        z=1<<(j-1)
        for i in sorted(B):
            if bit(B[i][0]&z):z|=1<<(i-1)
        assert all(not bit(z&x)for x,_ in B.values())
        eqs.append(z)
        if len(eqs)==16:break
    extra=span(K);deriv={}
    count=passed=0
    total=Counter()
    for a,b,c,d in combinations(range(9),4):
        flags=511^sum(1<<i for i in (a,b,c,d))
        def rows(i):
            return [(1<<i)|v for v in span([1<<j for j in indices(flags>>i<<i)])]
        ra,rb,rc,rd=map(rows,(a,b,c,d))
        for x in rd:
            for y in rc:
                z=L[x]&L[y]
                for r in rb:
                    h=z&L[r]
                    count+=len(ra)
                    for s in ra:
                        dx=diff(h&L[s])
                        if any((dx&m).bit_count()&1 for m in eqs):continue
                        rem,low=B.reduce(dx)
                        if rem:continue
                        passed+=1
                        W=[x,y,r,s]
                        kernel=[u for u in range(1,512) if all(not bit(u&w)for w in W)]
                        assert len(kernel)==31
                        match=[[]for _ in range(16)]
                        for u in kernel:
                            if u not in deriv:
                                table={}
                                for j,v in enumerate(extra):
                                    t=derivatives(v,u)
                                    table.setdefault(min(t,t^ALL),[]).append(j)
                                deriv[u]=table
                            h0=derivatives(low,u)
                            for j in deriv[u].get(min(h0,h0^ALL),[]):match[j].append(u)
                        for j,rad in enumerate(match):
                            rank=10-(len(rad)+1).bit_length()
                            assert len(rad)+1==1<<(9-rank)
                            total[rank]+=1
                            if rank>6:continue
                            E=Basis();t=W.copy()
                            for w in W:E.add(w)
                            for w in range(1,512):
                                if len(E)==rank:break
                                if all(not bit(w&u) for u in rad) and E.add(w) is None:t.append(w)
                            assert len(t)==rank
                            f=low^extra[j]^(V[x]&V[y]&V[r]&V[s])
                            yield t,f
    assert count==3309747 and passed==3619 and sum(total.values())==passed*16
    print('4-planes',count,'surviving mod cubics',passed,'dimensions',dict(sorted(total.items())))

def project(f,E):
    # Coordinates E determine f modulo a linear function.
    n=len(E)
    B=Basis()
    for j in range(9):
        B.add(sum(((x>>j)&1)<<i for i,x in enumerate(E)),1<<j)
    assert len(B)==n
    return sum(((f>>B.reduce(i)[1])&1)<<i for i in range(1<<n))

def normalize(h,n,R):
    if h&1:h^=(1<<(1<<n))-1
    for i in range(n):
        if (h>>(1<<i))&1:h^=R[1<<i]
    return h

def products():
    # A: H=(p+u)(q+v) mod affine, pq has rank-four top.
    panels=[]
    for a in range(1,16):
        for b in range(a+1,16):
            if a<b<a^b:panels.append((a,b))
    for j,(a,b) in enumerate(panels):
        for c,d in panels[j+1:]:
            if len(set(span([a,b,c,d])))==16:yield a,b,c,d
@lru_cache(None)
def shadow(n):
    T=span(array(n))
    planes=list(products())
    assert len(planes)==280
    # Precompute all possible degree-3 corrections in the compact coordinates.
    mono=Basis()
    for i in range(n):
        x=T[1<<i]
        mono.add(x)
        for j in range(i):mono.add(x&T[1<<j])
    mono.add((1<<(1<<n))-1)
    def trunc(f):
        r=0
        while f:
            h=f.bit_length()
            if h in mono:f^=mono[h][0]
            else:r|=1<<(h-1);f^=1<<(h-1)
        return r
    rows=[]
    for a,b,c,d in planes:
        p=T[a]&T[b];q=T[c]&T[d]
        C=Basis()
        for i in range(n):
            C.add(trunc(q&T[1<<i]),1<<i)
            C.add(trunc(p&T[1<<i]),1<<(n+i))
        assert len(C)==2*n-4
        rows.append((a,b,c,d,p,q,trunc(p&q),C))
    return T,trunc,rows


def cases(F,n):
    T,trunc,rows=shadow(n)
    F=normalize(F,n,T)
    up=trunc(F)
    mask=(1<<(1<<n))-1
    for a,b,c,d,p,q,t,C in rows:
        rem,sol=C.reduce(up^t)
        if rem:continue
        U=sol%(1<<n);V=sol>>n
        # Linear corrections in the respective opposite planes are free.
        for u in span([c,d]):
            for v in span([a,b]):
                x=p^T[U^u];y=q^T[V^v]
                for z in (x,x^mask):
                    for w in (y,y^mask):
                        if normalize((z&w)^F,n,T):continue
                        yield (a,b,c,d,-1)
                        for i,j in ((c,d),(d,c),(c^d,d)):yield a,b,i,j^U^u,0
                        for i,j in ((a,b),(b,a),(a^b,b)):yield c,d,i,j^V^v,0
        # B: H=((p+c0)d0+e0)f0+rho*p.  Select the order and actual d0,f0
        # basis.  The third-degree part determines c0 modulo their plane.
        for i,j,k,l,P,Q,X,Y in ((a,b,c,d,p,q,U,V),(c,d,a,b,q,p,V,U)):
            if Y>=16:continue
            for s in (k,l,k^l):
                for f in (k,l,k^l):
                    if f==s:continue
                    for d0 in [T[s],T[s]^mask]:
                        for f0 in [T[f],T[f]^mask]:
                            # The omitted part must be f0 times a linear
                            # function plus an optional copy of P, mod affine.
                            h=F^((P^T[X])&d0&f0)
                            if trunc(h):continue
                            B=Basis()
                            for z in range(n):
                                B.add(normalize(f0&T[1<<z],n,T))
                            B.add(normalize(P,n,T))
                            if B.reduce(normalize(h,n,T))[0]:continue
                            yield i,j,s,X,1
                            yield i,j,s,X^f,1
def representatives():
    perm=[((2*x)&511)| (1^bit(x&385)) for x in range(512)]
    assert {frozenset([perm[x],perm[y]]) for x,y in zip(X[:256],X[256:])}=={frozenset([x,y]) for x,y in zip(X[:256],X[256:])}
    seen=set()
    for E,f in quartics():
        h=normalize(f,9,V)
        if h in seen:continue
        for _ in range(16):
            seen.add(h)
            h=normalize(sum(((h>>s)&1)<<j for j,s in enumerate(perm)),9,V)
        assert h==normalize(f,9,V)
        yield E,f
    assert len(seen)==384
def junk():
    counts=Counter()
    for E,f in representatives():
        g=project(f,E)
        T=span(E)
        found=set(cases(g,len(E)))
        counts[len(E),len(found)>0]+=1
        for a,b,c,d,t in sorted(found):
            p=V[T[a]]&V[T[b]]
            q=(V[T[d]]^(p if t>=0 else 0))&V[T[c]]
            x,y=normalize(p,9,V),normalize(q,9,V)
            l,m=sorted([x,y,x^y])[:2]
            yield l,m,L[T[a]]&L[T[b]],(L[T[d]]^((L[T[a]]&L[T[b]]) if t>=0 else 0))&L[T[c]]
    print('Orbits by (essential dimension, eligible)',dict(sorted(counts.items())))
def peel(B):
    m=HALF
    while m.bit_count()>1:
        piv=Basis();out=[]
        for i,x in enumerate(B):
            s=piv.add(diff(x)&m,x)
            if s is not None:out.append(s&m)
            for j,y in enumerate(B[:i]):
                s=piv.add(diff(x&y)&m,x&y)
                if s is not None:out.append(s&m)
        groups=[m]
        for v in out:
            groups=[j for x in groups for j in [v&x,x&~v] if j]
        if len(groups)==1:return m
        m=max(groups,key=int.bit_count)
    return m
def exact(B):
    m=HALF
    while m.bit_count()>1:
        out=Basis();piv=Basis()
        for x in B:
            y=piv.add(diff(x)&m,x)
            if y is not None:out.add(y&m)
        for z in span(B)[1:]:
            sim=Basis(piv)
            for x in B:
                y=sim.add(diff(x&z)&m,x&z)
                if y is not None:out.add(y&m)
        groups=[m]
        for v,w in out.values():
            groups=[j for x in groups for j in [v&x,x&~v] if j]
        if len(groups)==1:return m
        m=max(groups,key=int.bit_count)
    return m

def main():
    D={(l,m):(p,q) for l,m,p,q in junk()}
    counts=Counter();examples={}
    seal=hashlib.sha256()
    for (l,m),(p,q) in sorted(D.items()):
        B=A+[p,q]
        restrict=peel(B)
        method='quadratics'
        if restrict.bit_count()<13:
            restrict=exact(B)
            method='products'
        assert restrict.bit_count()>=13
        key=method+' '+str(restrict.bit_count())
        counts[key]+=1
        cert=list(map(hex,[l,m,p,q,restrict]))
        examples.setdefault(key,cert)
        seal.update((' '.join(cert)+'\n').encode())
    assert len(D)==8969
    print('Ancillary spaces',len(D),'| locked subsets by test and size',dict(sorted(counts.items())))
    data=dict(counts=counts,example=examples,sha256=seal.hexdigest())
    report=json.dumps(data,sort_keys=True,indent=2)+'\n'
    f=Path('quartic.json')
    if '--build' in sys.argv:f.write_text(report)
    assert f.read_text()==report
    print('PASS')
if __name__=='__main__':main()
