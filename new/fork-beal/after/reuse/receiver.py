"""Zero-error equality under an enforced binary product-channel budget.
Fields appear only in panel design. Every query remains three binary masks."""
import sys,json
from pathlib import Path
from itertools import product
from functools import lru_cache
sys.path.insert(0,str(Path(__file__).resolve().parent))
from acquire import units, dot, total, recover, frame, oracle, random_frame, Rows
import random

def rank(A):
    s=Rows()
    for a in A:s.add(a)
    return len(s.p)

class Field:
    """Search for a binary modulus in which X traverses every nonzero element."""
    def __init__(self,b):
        self.b=b
        q=self.q=1<<b
        for p in range(q+1,2*q,2):
            seen={};x=1
            while x not in seen:
                seen[x]=len(seen)
                x=x*2^(p if x*2>=q else 0)
            if len(seen)==q-1:
                self.log=seen
                self.exp=list(seen)
                return
        raise ValueError
    def power(self,i):return self.exp[i%(self.q-1)]
    def mul(self,a,b):
        return self.power(self.log[a]+self.log[b]) if a and b else 0

@lru_cache(None)
def tiny(b,k):
    """Greedy hit all nonzero binary b-square matrices of rank <= k."""
    if k>=b or 8*k>=b+1:
        # Coordinate fallback still <= 8kb here.
        return list(product(units(b),repeat=2))
    # Large theoretical clock. The fixed-k upper bound is polynomial.
    pool=set()
    for p in product(range(1,1<<b),repeat=2*k):
        a=total(sum(p[2*i+1]<<(b*j) for j in range(b) if p[2*i]>>j&1)
                for i in range(k))
        if a:pool.add(a)
    # Include sums of fewer than k terms explicitly.
    for j in range(1,k):
        for p in product(range(1,1<<b),repeat=2*j):
            a=total(sum(p[2*i+1]<<(b*h) for h in range(b) if p[2*i]>>h&1)
                    for i in range(j))
            if a:pool.add(a)
    tests=[]
    while pool:
        for u,v in product(range(1,1<<b),repeat=2):
            w=sum(v<<(b*i) for i in range(b) if u>>i&1)
            keep={a for a in pool if not dot(a,w)}
            if 4*len(keep)<=3*len(pool):
                tests.append((u,v));pool=keep;break
        else:raise AssertionError
    return tests

def folded(m,n,k,fast=False):
    """Any promised rank <= k nonzero matrix hits one binary pair."""
    if not k:return
    b=(m+n+1).bit_length()
    F=Field(b)
    h=(m+b-1)//b; w=(n+b-1)//b
    # alpha^i beta_i and (alpha gamma^s)^j beta_l^(2^t)
    local=list(product(units(b),repeat=2)) if fast else tiny(b,k)
    def expand(a,d,t):
        out=[0]*b
        x=1
        for i in range(d):
            if i and i%b==0:x=F.mul(x,a)
            v=F.mul(x,F.power((i%b)*(1<<t)))
            for j in range(b):out[j]|=((v>>j)&1)<<i
        return out
    for t in range(min(k,b)):
        for s in range(min(k,h,w)):
            for a in range(h+w-1):
                left=expand(a,m,0)
                right=expand(F.mul(a,F.power(s)),n,t)
                for u,v in local:
                    x=total(l for i,l in enumerate(left) if u>>i&1)
                    y=total(l for i,l in enumerate(right) if v>>i&1)
                    if x and y:yield x,y

def tile(m,n,k):
    """Small-size option. Leave a scalar identity matrix per full square."""
    if not k:return
    p=k+1
    for a in range(0,m,p):
        for b in range(0,n,p):
            full=a+p<=m and b+p<=n
            for i in range(a,min(a+p,m)):
                for j in range(b,min(b+p,n)):
                    if not full or i-a!=j-b:yield 1<<i,1<<j
            if full:
                for h in range(p-1):yield 3<<(a+h),3<<(b+h)

@lru_cache(None)
def panel(m,n,k,style):
    if not k:return []
    b=(m+n+1).bit_length()
    h=(m+b-1)//b;w=(n+b-1)//b
    if style=='fold' or k*k*(h+w-1)*min(8*k*b,b*b)<m*n:
        return list(sorted(set(folded(m,n,k))))
    return list(tile(m,n,k))

def check(F,get,k,tied=False,style='auto'):
    """F candidate. Query exact C(x,y,z), binary output. No access to factors."""
    n=len(F);counts=[0,0,0]
    if not frame(F):return False,counts
    def probe(x,y,z,slot,answer,j):
        counts[j]+=1
        t=get(y,x,z) if slot else get(x,y,z)
        return t==answer
    def full(x,V,A,slot):
        for i,a in enumerate(V):
            for j,b in enumerate(V):
                if tied and j<i:continue
                if not probe(x,a,b,slot,int(i==j and i<len(A)),0):return False
        return True
    slots=range(1 if tied else 2)
    for s in slots:
        if not full(total(F),F,F,s):return False,counts
    def walk(V):
        if len(V)==1:return probe(V[0],V[0],V[0],0,1,2)
        A=V[:len(V)//2];B=V[len(A):]
        for s in slots:
            if not full(total(A),V,A,s):return False
            for i,j in panel(len(A),len(B),k if tied else 2*k,style):
                left=total(x for e,x in zip(units(len(A)),A) if e&i)
                right=total(x for e,x in zip(units(len(B)),B) if e&j)
                for x in V:
                    if not probe(x,left,right,s,0,1):return False
                    if not tied and not probe(x,right,left,s,0,1):return False
        return walk(A) and walk(B)
    return walk(F),counts

def receive(r,ask,k,tied=False,style='auto'):
    if r<1 or k<0:raise ValueError('positive rank and nonnegative excess required')
    count=0
    def call(x,y,z):
        nonlocal count
        count+=1
        try:t=ask(x,y,z)
        except ValueError as err:raise RuntimeError("request failed") from err
        if t not in (0,1):raise RuntimeError('a required reading is missing')
        return t
    try:F,steps=recover(r,call)
    except ValueError:return None,[count,0,0,0]
    q=count
    ok,cost=check(F,call,k,tied,style)
    assert sum(cost)==count-q
    return F if ok else None,[q,*cost]

def source(triples):
    return lambda x,y,z:sum(dot(x,a)*dot(y,b)*dot(z,c) for a,b,c in triples)%2

def null_panel(m,n,H):
    E=Rows()
    for x,y in H:E.add(sum(y<<(n*i) for i in range(m) if x>>i&1))
    generators=[E.solve(u) for u in units(m*n) if u not in E.p]
    return generators

def main():
    rng=random.Random(0x27_64)
    records=[];lines=[]
    for r in range(2,10):
        for tied in (True,False):
            for j in range(3):
                F=random_frame(r,rng)
                ts=[(v,v,v) for v in F]
                if j and tied:ts+=[ts[0]]*2
                if j and not tied:ts+=[tuple(rng.randrange(1,1<<r) for _ in range(3))]*2
                got,c=receive(r,source(ts),len(ts)-r,tied)
                assert got==sorted(F)
                if j==1:lines.append([r,tied,c])
    # Invalid but stable and fully known width. Also include the positive bank.
    raw=json.load(open(Path(__file__).with_name('tester')/'audit.json'))
    for token in ('eight','positive'):
        H=raw[token]['factors']
        assert rank(H)==6 and all(dot(v,v) for v in H)
        g=source([(v,v,v) for v in H])
        assert all(g(63,a,b)==dot(a,b) for a,b in product(units(6),repeat=2))
        out,c=receive(6,g,2,True)
        assert out is None
        records.append([token,c])
    # Single independent extra channels, all choices on 3 axes.
    totalcase=0
    # First-leg factorization by a nonorthogonal independent projection.
    for r in (3,6,9):
        ts=[(3,1,1),(2,1,1)]+[(v,v,v) for v in units(r)[1:]]
        assert receive(r,source(ts),1)[0]==units(r)
        # The other two cyclic orientations have the same cancellations.
        for shift in (1,2):
            assert receive(r,source([t[shift:]+t[:shift] for t in ts]),1)[0]==units(r)
    for a,b,c in product(range(1,8),repeat=3):
        E=units(3)
        get=source([(x,x,x) for x in E]+[(a,b,c)])
        assert receive(3,get,1)[0] is None
        totalcase+=1
    # A declared zero excess is inadmissible if the source is unrestricted.
    from acquire import calibrated,defect
    for r in range(6,15):
        # A claimed tied square map; search in the scalar-only linear nullspace.
        # Independent and tied closures are separate. Avoid exponential search.
        steps=[]
        def real(x,y,z):
            steps.append((x,y,z))
            return dot(x&y,z)
        assert receive(r,real,0,True)[0]==units(r)
        from math import comb
        full=Rows()
        for x,y,z in steps:full.add(defect(r,x,y,z))
        if len(full.p)<comb(r-1,3):
            w=full.solve(next(i for i in units(comb(r-1,3)) if i not in full.p))
            new=calibrated(r,w)
            assert receive(r,new,0,True)[0]==units(r)
            assert any(new(i,j,k)!=dot(i&j,k) for i,j,k in product(units(r),repeat=3))
            fake=[r,len(steps),len(full.p),w]
            break
    else:raise AssertionError
    print('Authentic, cancellations, rank-six refusals',records,'independent negatives',totalcase)
    print('False cap: rank, scalar requests, row rank, missed mask',fake)
    tinycases=[]
    for m,n,k in ((3,3,2),(4,4,1),(5,4,2),(6,6,2)):
        for method in ('tile','fold'):
            H=sorted(set((tile if method=='tile' else folded)(m,n,k)))
            G=null_panel(m,n,H)
            assert len(G)<=12
            spectra=Counter()
            for w in range(1,1<<len(G)):
                mask=total(v for i,v in enumerate(G) if w>>i&1)
                t=rank([(mask>>(i*n))&((1<<n)-1) for i in range(m)])
                assert t>k
                spectra[t]+=1
            tinycases.append([m,n,k,method,len(H),len(G),spectra])
    print('All invisible matrices',tinycases)
    # Actual folds with multiple blocks on both sides, unknown low-rank factors.
    sizes=[]
    for d in (16,32,64,128,256):
        k=2
        pairs=set(folded(d,d,k,True))
        sizes.append([d,len(pairs),d*d])
        for t in range(1,k+1):
            for _ in range(8):
                A=[rng.getrandbits(d) for _ in range(t)]
                B=[rng.getrandbits(d) for _ in range(t)]
                assert rank(A)==rank(B)==t
                assert any(sum(dot(a,x)*dot(b,y) for a,b in zip(A,B))%2 for x,y in pairs)
    print('Fast folded panel vs whole cut',sizes)
    result=dict(tests=tinycases,sizes=sizes,learn=lines,bad=records,fake=fake,independent=totalcase)
    path=Path(__file__).with_suffix('.json')
    s=json.dumps(result,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('PASS binary structural compiler and independent projection controls')
if __name__=='__main__':
    from collections import Counter
    main()
