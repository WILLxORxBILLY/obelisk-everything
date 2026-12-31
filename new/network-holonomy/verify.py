"""Exact independent finite tests. Python standard library. No random samples."""
from itertools import product,combinations
from collections import defaultdict,Counter
from fractions import Fraction as F
from functools import lru_cache,reduce
from operator import xor
from math import prod
import re
from pathlib import Path
assert __debug__

def subsets(x):
    for r in range(len(x)+1): yield from combinations(x,r)

def finders(n):
    a=list(range(n))
    def rep(v):
        while a[v]!=v: v=a[v]
        return v
    def join(u,v):
        i,j=rep(u),rep(v)
        a[i]=j
        return i!=j
    return rep,join

def rank(rows):
    piv={}
    for a in rows:
        while a:
            i=a.bit_length()
            if i not in piv:
                piv[i]=a
                break
            a^=piv[i]
    return len(piv)

def networks(n,P=(),k=0):
    # Fresh labels in order of first use. Old label order within a question is irrelevant.
    if len(P)==n:
        yield P
        return
    for i,j in combinations(range(k+2),2):
        if j==k+1 and i!=k or (i,j) in P: continue
        yield from networks(n,P+((i,j),),max(k,j+1))

def contacts(P):
    return tuple((i,j) for i,j in combinations(range(len(P)),2) if set(P[i])&set(P[j]))

@lru_cache(None)
def basis(n,E):
    rep,join=finders(n)
    tree=[[] for _ in range(n)]
    cycles=[]
    def path(i,j,prev):
        if i==j:return (i,)
        for u in tree[i]:
            if u!=prev:
                p=path(u,j,i)
                if p:return (i,)+p
    for i,j in E:
        if join(i,j):tree[i].append(j);tree[j].append(i)
        else: cycles.append(path(i,j,None))
    c=len({rep(i) for i in range(n)})
    assert len(cycles)==len(E)-n+c
    return cycles,c

def walk(P,C):
    # Follow the actual name. At each contact, shared goes to shared.
    x=P[C[0]][0]
    for i,j in zip(C,C[1:]+C[:1]):
        assert x in P[i]
        if x not in P[j]:
            x,=set(P[j])-set(P[i])
    return P[C[0]].index(x)

def signature(P,E):
    return tuple(walk(P,C) for C in basis(len(P),E)[0])

def split(P,E):
    n=len(P)
    rep,join=finders(2*n)
    a={}
    for i,j in E:
        p,=set(P[i])&set(P[j])
        u,v=P[i].index(p),P[j].index(p)
        a[i,j]=u;a[j,i]=v
        join(2*i+u,2*j+v)
    C,c=basis(n,E)
    roots={rep(i) for i in range(2*n)}
    rows=[]
    for z in C:
        mask=sum(1<<i for j,i,k in zip(z[-1:]+z[:-1],z,z[1:]+z[:1]) if a[i,j]!=a[i,k])
        assert mask.bit_count()%2==walk(P,z)
        assert all(sum(rep(2*i+u)==r for i in z if mask>>i&1 for u in (0,1))%2==0 for r in roots)
        rows.append(mask)
    assert rank(rows)==n-len(roots)+c
    assert len(C)-rank(rows)==len(E)-2*n+len(roots)

def flags(n,E):
    # No host names. Exhaust every slot choice after fixing one local flip.
    slots=sorted([(i,j) for i,j in E]+[(j,i) for i,j in E])
    free=[s for k,s in enumerate(slots) if k and slots[k-1][0]==s[0]]
    for bits in product(range(2),repeat=len(free)):
        d=dict(zip(free,bits))
        rep,join=finders(2*n)
        for i,j in E:join(2*i+d.get((i,j),0),2*j+d.get((j,i),0))
        P=[(rep(2*i),rep(2*i+1)) for i in range(n)]
        if any(i==j for i,j in P) or len({frozenset(t) for t in P})!=n:continue
        yield signature(P,E),contacts(P)==E

def census():
    for n in range(1,7):
        sat=defaultdict(set)
        sel=defaultdict(set)
        count=0
        for P in networks(n):
            count+=1
            E=contacts(P)
            sat[E].add(signature(P,E))
            if n<=4:
                for D in subsets(E): sel[D].add(signature(P,D));split(P,D)
        dual=0
        for E,H in sat.items():
            if basis(n,E)[1]!=1:continue
            # Identify exceptional contact graphs by edge count and degrees.
            degrees=tuple(sorted(sum(i in e for e in E) for i in range(n)))
            exceptional=degrees in [(2,2,2),(2,2,3,3),(3,3,3,3,4),(4,4,4,4,4,4)]
            assert len(H)==1+exceptional,(degrees,H)
            dual+=exceptional
        if n<=4:
            for E in subsets(tuple(combinations(range(n),2))):
                A=set(flags(n,E))
                assert {h for h,_ in A}==sel[E]
                assert {h for h,t in A if t}==sat[E]
        print('n',n,'fresh-name trials',count,'connected ambiguous layouts',dual)

def gauge():
    count=0
    for n in range(1,5):
        for E in subsets(tuple(combinations(range(n),2))):
            C,c=basis(n,E)
            images=Counter(tuple(x[i]^x[j] for i,j in E) for x in product(range(2),repeat=n))
            for d in product(range(2),repeat=len(E)):
                count+=1
                g=dict(zip(E,d))
                bad=any(sum(g[tuple(sorted(e))] for e in zip(z,z[1:]+z[:1]))%2 for z in C)
                assert images[d]==(0 if bad else 2**c)
    print('Direct potential counts',count)

def trace_check(P,E):
    # Integer traceless matrices for the actual port coordinates in Subdivide.
    def matrix(pair):
        p,q=[ord(c)-96 for c in pair]
        return (-40*(p+q),3200,-2*p*q)
    def dot(a,b):
        return 2*a[0]*b[0]+a[1]*b[2]+a[2]*b[1]
    for cycle in basis(len(P),E)[0]:
        L=[matrix(P[i]) for i in cycle]
        t=prod(dot(a,b) for a,b in zip(L,L[1:]+L[:1]))
        norm=prod(dot(a,a) for a in L)
        assert norm>0 and t==(-1)**walk(P,cycle)*norm

def lift():
    text=Path('native/Subdivide.obl').read_text()
    cols=re.findall(r'case edges\d+ = \[(.*?)\]',text)
    assert len(cols)==6
    P0=['ab','cd','ef','gh']
    E=tuple(sorted((i,4+j) for j,e in enumerate(combinations(range(4),2)) for i in e))
    H=set()
    for row in zip(*(a.split(',') for a in cols)):
        P=P0+[s[1:] for s in row]
        assert len(set(map(frozenset,P)))==10 and set(E)<=set(contacts(P))
        split(P,E)
        trace_check(P,E)
        h=signature(P,E)
        H.add(h)
        for i,j in E:
            p,=set(P[i])&set(P[j])
            l,=set(P[i])-{p}
            r,=set(P[j])-{p}
            assert f'compose(L{l}{p},L{p}{r})' in text or f'compose(L{r}{p},L{p}{l})' in text
        for X in subsets(tuple(range(len(E)))):
            D=tuple(E[j] for j in X)
            if len(D)>=10:
                assert signature(P,D)==signature([p[::-1] if i%2 else p for i,p in enumerate(P)],D)
        P2=[p[::-1] for p in P]
        assert signature(P2,E)==h
    assert len(H)==8
    print('Subdivided K4: all',len(H),'signatures from native case columns')

def menu():
    for m in range(1,9):
        # Realize each page law and every erasure of the central edge.
        P=[('p','q'),('q','r')]+[('q',str(i)) for i in range(m)]
        E=((0,1),)+tuple((j,i+2) for i in range(m) for j in (0,1))
        rows=[P]+[P[:i]+[('p','r')]+P[i+1:] for i in range(2,m+2)]
        for A in rows: split(A,E)
        assert len({signature(A,E) for A in rows})==m+1
        assert len({signature(A,E[1:]) for A in rows})==(1 if m==1 else 2 if m==2 else m+1)
        assert all(sum(walk(A,(0,1,i+2))<<i for i in range(m))==x
                   for A,x in zip(rows,[0]+[1<<i for i in range(m)]))
        # Brute force nonadaptive and minimax adaptive simple cycle menus.
        tests=[z for z in range(1,1<<m) if z.bit_count()<=2]
        @lru_cache(None)
        def best(S):
            if S.bit_count()<=1:return 0
            return 1+min(max(best(S&z),best(S&~z)) for z in tests if S&z and S&~z)
        assert best((1<<(m+1))-1)==m//2+1
        def separates(A):
            cols={0}
            for i in range(m):
                a=sum(((z>>i)&1)<<j for j,z in enumerate(A))
                if a in cols:return False
                cols.add(a)
            return True
        k=(2*m+2)//3
        assert not any(map(separates,combinations(tests,k-1)))
        assert any(map(separates,combinations(tests,k)))
        assert separates([sum(1<<i for i in range(m) if (i+1)>>j&1) for j in range(m.bit_length())])
    print('Books 1..8: actual walks, erasures, optimal simple tests (fixed and adaptive), parity encoders')


def erasures():
    count=0
    for m in range(1,6):
        Q=['pq','qr']+[('q',str(i)) for i in range(m)]
        P=[Q]+[Q[:j]+['pr']+Q[j+1:] for j in range(2,m+2)]
        E=((0,1),)+tuple((j,i+2) for i in range(m) for j in (0,1))
        for D in subsets(E):
            count+=1
            r=sum((0,j) in D and (1,j) in D for j in range(2,m+2))
            sizes=Counter(signature(A,D) for A in P)
            if (0,1) in D or r>=3: want=[m+1-r]+[1]*r
            elif r==2:want=[m-1,2]
            else:want=[m+1]
            assert sorted(want)==sorted(sizes.values())
    print('Exact book erasure partitions',count)

def partitions(n):
    if n==1:yield (0,);return
    for p in partitions(n-1):
        for j in range(max(p)+2):yield p+(j,)

def area():
    count=0
    for n in range(2,8):
        width=1<<(n-1).bit_length()
        panel=[[(-1)**((i&mask).bit_count()) for i in range(n)] for mask in range(1,width)]
        for part in partitions(n):
            cells=[[i for i in range(n) if part[i]==j] for j in set(part)]
            delta=sum(sum(F(sum(row[i] for i in c)**2,len(c)*n) for c in cells)
                      -F(sum(row)**2,n*n) for row in panel)
            assert 1+delta*F(n,width)==len(cells)
            for row in panel:
                rankD=sum(0<abs(sum(row[i] for i in c))+1<=len(c) for c in cells)
                assert len(set(zip(part,row)))-len(cells)==rankD
            count+=1
    print('Walsh area and defect on all partitions through 7 states',count)
    # The three paid output signs on the six-state book fail the full span test.
    # Check exact column rank with a fraction elimination.
    def exact(A):
        piv={}
        for b in A:
            v=list(map(F,b))
            for i,row in piv.items():
                v=[x-v[i]*y for x,y in zip(v,row)]
            if any(v):
                i=next(i for i,a in enumerate(v) if a)
                piv[i]=[a/v[i] for a in v]
        return len(piv)
    panel=[[(-1)**((i&mask).bit_count()) for i in range(6)] for mask in range(8)]
    assert exact([panel[i] for i in (0,1,2,4)])==4 and exact(panel)==6

def numbers():
    for u,want in [(F(1,512),24),(F(1,2**256),518)]:
        a=2*u/(1-u*u);c=2*u*u/(1-u**4)
        gap=((1+a*a)/(1-a*a)-(1+c*c)/(1-c*c))/512
        assert F(1,2**want)<gap<=F(1,2**(want-1))
    def laws():
        for x in product(range(2),repeat=6):
            M=[0]*4
            for (i,j),a in zip(combinations(range(4),2),x):
                M[i]|=a<<j;M[j]|=a<<i
            if rank(M)==4: yield M
    def b(M,u,v):
        return (reduce(xor,[z for i,z in enumerate(M) if u>>i&1],0)&v).bit_count()%2
    L=list(laws())
    assert len(L)==28
    cert=((2,3),(6,7),(9,11),(11,12))
    for t in subsets(cert):
        ok=[M for M in L if all(b(M,u,v) for u,v in t)]
        assert len(ok)>1 if len(t)<4 else ok==[[2,1,8,4]]
    print('Precision 24 / 518. Four positive receipts isolate one of 28 laws. All 15 proper subsets fail.')

def crossing():
    # 294 equally likely labels, four equally likely book cases at each.
    rows=[(i,j,1 if i<269 else -1 if i<286 else (-1)**(j//2))
          for i in range(294) for j in range(4)]
    d=F(sum(x for i,j,x in rows),len(rows))
    assert d==F(6,7)
    def read(which):
        T=defaultdict(list)
        for i,j,x in rows:T[i,which(j) if i>=286 else 0].append(x)
        u=1-sum(F(sum(z)**2,len(z)*len(rows)) for z in T.values())
        return len(T),u,64*u-3*(d*d+u)**2
    assert read(lambda j:0)==(294,F(4,147),0)
    assert read(lambda j:j%2)==(302,F(4,147),0)
    assert read(lambda j:j//2)==(302,0,-3*d**4)
    print('294-label crossing: low-bit and high-bit splits both add eight rows. Only low preserves crossing.')

if __name__=='__main__':
    gauge();census();lift();menu();erasures();numbers();area();crossing()
