"""Independent control computations for the terminal queries, audit rate, cuts and spectra."""
import json,math,itertools
from collections import defaultdict,Counter
from pathlib import Path
import numpy as np
import mpmath as mp
assert __debug__
from itertools import combinations,permutations
def parity(w):
    return sum(a>b for a,b in combinations(w,2))%2
def one_dispute(n):
    # Without loss of names the first candidate is 0..n-1.
    # Generate all histories up to each insertion count and close under slides.
    reached={():{0}}
    for k in range(n):
        todo=[]
        for w,tags in reached.items():
            for i in range(n):
                if i not in w:
                    for p in tags:todo.append((w+(i,), (p if i else 0)^(sum(x>i for x in w)%2)))
        reached=defaultdict(set)
        while todo:
            w,p=todo.pop()
            if p in reached[w]:continue
            reached[w].add(p)
            for i,x in enumerate(w):
                for y in (x-1,x+1):
                    if 0<=y<n and y not in w:todo.append((w[:i]+(y,)+w[i+1:],p))
    assert len(reached)==math.factorial(n)
    for i,j in combinations(range(n),2):
        order=list(range(n))
        if i==0:order.remove(j);order.insert(1,j)
        w=[order.index(k) for k in range(n)]
        v=w.copy();v[i],v[j]=v[j],v[i]
        assert reached[tuple(w)]=={parity(w)} and reached[tuple(v)]=={parity(v)}
    assert any(len(s)==2 for s in reached.values())
    print('reset countercontroller n, terminal transpositions tested, orderings with both reachable tags',n,n*(n-1)//2,sum(len(s)==2 for s in reached.values()))
for n in (4,6,8):one_dispute(n)
# Exhaustively classify raw record functions for n=4,6 by all directed orders and initial tags.
for n in (4,6):
    groups=Counter()
    for perm in permutations(range(n)):
        rev=sum((perm[i]>perm[j])<<k for k,(i,j) in enumerate(combinations(range(n),2)))
        for r in range(2**n):
            p=rev^sum((((r>>i)^(r>>j))&1)<<k for k,(i,j) in enumerate(combinations(range(n),2)))
            groups[p]+=1
    assert set(groups.values())=={2*n}
    print('even data, empty fixed n, tables, raw functions/table',n,len(groups),2*n)
for n in (4,6,8,10,32,126):
    q=(2*n-1).bit_length()
    y=[*range(n),(1<<q)-1]
    masks=[sum((((y[i]^y[i+1])>>j)&1)<<i for i in range(n)) for j in range(q)]
    assert all(s.bit_count()%2 for s in masks)
    rows=set()
    for j in range(n):
        for c in range(2):
            d=(1<<j)-1
            if c:d^=(1<<n)-1
            rows.add(tuple((d&s).bit_count()%2 for s in masks))
    assert len(rows)==2*n
    if n==8:print('J8 optimal odd subset masks, replies',masks,len(rows))
bank=json.loads(Path('data/bank.json').read_text())
G=bank['G'];panel=bank['panel']
def prices(root,s,mask,steps):
    # Determinize on color prefixes. Multiplicity counts distinct observable strings.
    level={frozenset([root]):1}
    answers=[]
    for _ in range(steps+1):
        answers.append(sum(v for a,v in level.items() if root in a))
        nxt=defaultdict(int)
        for a,c in level.items():
            children=defaultdict(set)
            for v in a:
                for t in G[v]+([v] if s else []):children[panel[t]&mask].add(t)
            for f in children.values():nxt[frozenset(f)]+=c
        level=nxt
    return answers
def census(s,depth):
    X=85
    rows={mask:prices(X,s,mask,depth) for mask in [0,1,3,7]}
    assert rows[7][2]==7+s and rows[3][2]==4
    u=[int(i==X) for i in range(256)]
    for i in range(depth+1):
        assert u[X]==rows[7][i]
        u=[s*u[j]+sum(u[k] for k in G[j]) for j in range(256)]
    print('clock, depth, prices for 0..3 wires',s,depth,[a[-1] for a in rows.values()])
    return list(rows.values())
mat=np.zeros((256,256),dtype=int)
for i,a in enumerate(G):mat[i,a]=1
assert np.array_equal(mat,mat.T)
half=[i for i in range(256) if i.bit_count()==4]
for s in (0,1):
    B=mat[np.ix_(half,half)]+s*np.eye(70,dtype=int)
    D=np.linalg.matrix_power(B,3)
    j=half.index(85)
    D[j,:]-=B[j,:];D[:,j]-=B[:,j]
    assert D.min()>=0
    L=1/np.sin(np.pi/18)-1
    bound=max(L+s-2*np.sin(np.pi/18),np.linalg.eigvalsh(D)[-1]**(1/3))
    print('clock, missing fork rate upper, full rate',s,round(bound,9),round(L+s,9))
    assert bound<L+s
mp.mp.dps=90
# Compare exact integer powers of actual movement matrix to separate mode sums.
e=[2*mp.cos(mp.pi*k/9) for k in range(1,9)]
val=[mp.fsum(v for i,v in enumerate(e) if x>>i&1) for x in range(256)]
C=np.eye(256,dtype=object)
for i in range(27):
    if i%2==0:
        Z=sum(C.diagonal())
        assert abs(mp.fsum(t**i for t in val)-Z)<mp.mpf('1e-56')
        if i in [2,8,26]:print('HIT raw length, Z',i,Z)
    T=C*0
    for j,a in enumerate(G):
        for k in a:T[j]+=C[k]
    C=T
def sea(n):
    f=np.sqrt(2/(n+1))*np.sin(np.pi*np.outer(np.arange(1,n+1),np.arange(1,n//2+1))/(n+1))
    return f@f.T
def soft(n):
    m=n//8
    w=np.clip(2*m-np.arange(1,n+1),0,m)
    P=sea(n);Q=np.roll(P,(n//2,n//2),axis=(0,1))
    def var(p):
        f=w/m
        return float(.5*np.sum(p**2*(f[None,:]-f[:,None])**2))
    v1,v2=var(P),var(Q)
    assert v1<8
    if n==8:assert abs(v1-.25)<1e-12 and abs(v2-.25)<1e-12
    else:assert v2>v1+1e-6
    if n<=64:
        # Finite laws of the integer statistic via Fourier inversion of the generating determinant.
        length=int(sum(w))+1
        a=w>0
        def dist(p):
            b=p[np.ix_(a,a)]
            z=np.exp(2j*np.pi*np.outer(np.arange(length),w[a])/length)
            v=np.linalg.det(np.eye(len(b))+b[None,:,:]*(z[:,None,:]-1))
            law=(np.fft.fft(v).real/length)
            assert min(law)>-1e-11 and abs(sum(law)-1)<1e-11
            assert abs(law@(((np.arange(length)-(length-1)/2)/m)**2)-var(p))<1e-10
            if n<=16:
                raw=np.zeros(length)
                for c in combinations(range(n),n//2):
                    raw[sum(w[list(c)])]+=np.linalg.det(p[np.ix_(c,c)])
                assert max(abs(raw-law))<1e-11
            if n==8:assert max(abs(law-.5))<1e-12
            return law.tolist()
        return [n,v1,v2,dist(P),dist(Q)]
    return [n,v1,v2]
values=[soft(n) for n in (8,16,24,32,48,64,128,256,512,1024)]
print('n=1024 variances',*[round(x,7) for x in values[-1][1:]])
def ratio(n,alpha):
    L=1/np.sin(np.pi/(2*n+2))-1
    gap=2*np.sin(np.pi/(2*n+2))
    e=2*np.sin(np.pi*(2*np.arange(n//2)+1)/(2*n+2))
    d=np.array([0.])
    for t in np.repeat(e,2):d=np.r_[d,d+t]
    d=d[d<L]
    v=(1-d/L)
    vals=[]
    for a in alpha:
        m=round(a*n*n)
        w=v**(2*m)
        r=L*np.sqrt((w@(v*v))/w.sum())
        vals.append([m/n**2,(L-r)/gap])
    return vals
data=dict(prices=[census(s,18) for s in [0,1]],cuts=values,ratio={n:ratio(n,np.arange(1,36)/100) for n in [8,12,16]})
def rounded(a):
    if isinstance(a,list):return [rounded(x) for x in a]
    if isinstance(a,dict):return {k:rounded(v) for k,v in a.items()}
    if isinstance(a,float):return 0 if abs(a)<5e-12 else round(float(a),11)
    return a
Path(__import__('sys').argv[1]).write_text(json.dumps(rounded(data),sort_keys=True,separators=(',',':'))+'\n')
print('PASS')
