"""Public arithmetic, route theorem and checks. Integers represent low-bit-first F2 words."""
from itertools import combinations, product, permutations
from functools import reduce
from operator import xor

def X(xs):
    return reduce(xor,xs,0)

def dot(a,b):
    return (a&b).bit_count()%2

def basis(xs):
    out={}
    for a in xs:
        while a:
            k=a.bit_length()
            if k not in out:
                out[k]=a
                break
            a^=out[k]
    return list(out.values())

def null(rows,n):
    """Basis of the binary kernel, solving pivot columns low to high."""
    piv={a.bit_length()-1:a for a in basis(rows)}
    for k in range(n):
        if k not in piv:
            x=1<<k
            for i,a in sorted(piv.items()):
                x^=dot(a,x)<<i
            yield x

def isotropic(A):
    """Symplectic elimination for the alternating restriction of dot."""
    left=A[:]
    out=[]
    rad=[]
    while left:
        a=left.pop()
        out.append(a)
        b=next((b for b in left if dot(a,b)),None)
        if b is None:
            rad.append(a)
        else:
            left.remove(b)
            left=[v^(a*dot(v,b))^(b*dot(v,a)) for v in left]
    return out,rad

def panel(rows,x):
    """Optimal all-frame construction in g=I coordinates, B=L."""
    n=len(rows)
    u=(1<<n)-1
    E=list(null([b^(1<<i) for i,b in enumerate(rows)],n))
    I,R=isotropic(E)
    h,s=len(E),len(I)
    assert h+len(R)==2*s
    if u==x:
        k=u&-u
        Ev=basis([d^u if d&k else d for d in E])
        Iv=basis([d^u if d&k else d for d in I])
        K=Ev if h-1>=s else Iv+[k]
    elif h>=max(2,s+1):
        K=E
    elif s==0:
        K=[u,1]
    else:
        odd=next(d for d in null(I,n) if dot(d,u))
        K=I+[odd]
    assert len(K)==(max(h-1,s) if x==u else max(2,h,s+1))
    assert len(basis(K+[x]))==len(K)+1
    tests=list(null([X(b for i,b in enumerate(rows) if d>>i&1) for d in K],n))
    assert len(tests)+len(K)==n
    return dict(tests=tests,h=h,s=s,E=E,I=I,K=K,rad=R)

fixtures=[
    ([36,20,11,4,2,1],[19,53]),
    ([22,41,73,134,97,146,148,104],[206,188,250])
]

class Board:
    def __init__(self,rows,chosen):
        self.rows=rows
        self.n=n=len(rows)
        self.indices=list(range(n))
        self.pairs=list(combinations(self.indices,2))
        self.E=[1<<i for i in self.indices]
        self.U=[14,13,11,7]+self.E[4:]
        self.u=sum(self.E)
        self.size=1<<n
        assert all(not dot(d,b) for d,b in zip(self.E,rows))
        assert all(dot(self.E[i],rows[j])==dot(self.E[j],rows[i]) for i,j in self.pairs)
        self.images=[X(b for i,b in enumerate(rows) if a>>i&1) for a in range(self.size)]
        self.inverse={v:i for i,v in enumerate(self.images)}
        assert len(self.inverse)==self.size
        self.x=self.inverse[self.u]
        self.plan=panel(rows,self.x)
        self.chosen=chosen
        self.tests=self.plan['tests']
        self.launches=self.tests+self.chosen
    def L(self,a):
        return self.images[a]
    def B(self,a,b):
        return dot(self.L(a),b)
    def T(self,a,b):
        return b ^ (self.B(a,b)*a)
    def correction(self,a,y):
        return (self.B(self.L(a),y)*a)^(self.B(a,y)*self.L(a))
    def echo(self,F,p,a,y):
        return X(y ^ self.T(F[j] if j>=0 else 0,self.T(a,self.T(F[i],y)))
                 for i,j in enumerate(p))
    def signatures(self,F,tests):
        def row(v):
            return sum(self.B(v,y)<<t for t,y in enumerate(tests))
        return row(self.x),list(map(row,F))
    def obstruction(self,F,tests):
        c,s=self.signatures(F,tests)
        if not c:
            return [-1]*self.n
        for i,j in self.pairs:
            if s[i]==s[j] and not (s[i] and self.B(F[i],F[j])):
                p=self.indices[:]
                p[i],p[j]=j,i
                return p
    def expected(self,y):
        return self.correction(self.x,y)^self.L(y)
    def check(self,F):
        gram=[sum(self.B(v,w)<<j for j,w in enumerate(F)) for v in F]
        assert all(dot(u,v)==(i==j) for i,u in enumerate(F) for j,v in enumerate(F))
        assert all(X(v*self.B(v,y) for v in F)==self.L(y) for y in range(self.size))
        assert all(self.B(v,self.x) for v in F)
        out=dict(contacts=sum(g.bit_count() for g in gram)//2,gram=gram)
        for title,tests in [('fixed',self.tests),('pair',self.chosen)]:
            c,s=self.signatures(F,tests)
            assert not self.obstruction(F,tests)
            local=[[sum((y ^ self.T(w,self.T(self.x,self.T(v,y))))<<(j*self.n)
                        for j,y in enumerate(tests)) for w in F] for v in F]
            target=sum(self.expected(y)<<(j*self.n) for j,y in enumerate(tests))
            kept=[]
            count=0
            for p in permutations(self.indices):
                count+=1
                if X(local[i][k] for i,k in enumerate(p))==target:
                    kept.append(list(p))
            assert kept==[self.indices]
            out[title]=dict(c=c,q=s,echo=[self.expected(y) for y in tests],permutations=count,
                            passes=len(kept))
        return out
    def check_all_frames(self):
        odds=[x for x in range(self.size) if x.bit_count()%2]
        def rec(F,cands):
            if len(F)==self.n:
                yield F
                return
            for j,v in enumerate(cands):
                yield from rec(F+[v],[w for w in cands[j+1:] if not dot(v,w)])
        total=bad=0
        for F in rec([],odds):
            total+=1
            assert self.obstruction(F,self.tests) is None
            bad+=self.obstruction(F,self.chosen) is not None
        assert total=={6:32,8:4608}.get(self.n,total),total
        def spaces(k):
            # Unique reduced-echelon matrices with highest-bit pivots.
            for piv in combinations(self.indices,k):
                occupied=sum(1<<i for i in piv)
                rows=[[w for w in range(1<<i,2<<i) if w&occupied==1<<i] for i in piv]
                for mat in product(*rows):
                    D=[0]
                    for w in mat:
                        D+=[w^a for a in D]
                    yield set(D)
        badpairs=[(v^w,v,self.B(v,w)) for v,w in combinations(odds,2)
                  if (v^w)!=self.u and not dot(v,w)]
        count=0
        for D in spaces(len(self.plan['K'])+1):
            count+=1
            assert self.x in D or any(a in D and (not h or v in D) for a,v,h in badpairs)
        return dict(frames=total,unsafePair=bad,largerKernels=count)
