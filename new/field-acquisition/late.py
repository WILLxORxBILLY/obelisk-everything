"""Late tests over a separate loaded space. Binary masks, addition by XOR.
Chart samples here are deterministic fixtures, not a certified universal atlas.
See LATE.md for the finite deterministic selection and its cost.
"""
from math import isqrt
from random import Random
from itertools import chain
from five import (Short, change, target, total, col, row, eye, dot, plus, unit_solve,
                  rank, basis_ker, add_independent, walk, masks)
from shared import Shared, price as previous
from grid import table, shape, batch, inverse, kill
from reachable import clear_edges
from zero import split, solve

def parameters(n,s=None):
    r=isqrt((min(n,2*s) if s else n)-1)+1
    h=(64*n*n).bit_length()
    c=3*r+h+5
    return r,h,c,c+2*r+7

def bill(k):
    """Minimize over resetting to the previous complete construction."""
    if k<1:raise ValueError('positive k required')
    base=previous(k)['observations']
    best=base
    stages=[]
    path=[]
    n=k
    r,h,c,res=parameters(n)
    l=batch(n)
    s=n-l
    if l and s>=parameters(n,s)[-1]:
        # First block including its sweep but excluding the final observation.
        p=previous(n)
        spent=2*n+4+6*l-p['five'][0]-2
        path.append([n,l,n,spent])
        while s>=parameters(n,s)[-1]:
            r,h,c,res=parameters(n,s)
            j=1+(s-res)//2
            cap=s+j+max(0,h-(n-2*l)) if len(path)==1 else s+j+h
            cap=min(cap,n)
            cost=5*j+cap+3
            path.append([s,j,cap,cost])
            spent+=cost
            s-=j
            full=spent+previous(s)['observations']
            if full<best:stages=path[:];best=full
    return dict(k=k,rank=2*k+1,previous=base,observations=best,
                small=2*best+2,wide=2*best+2+2*k,stages=stages,
                tail=k-sum(t[1] for t in stages))

def basis(L):
    return [L[i] for i in split(L)[0]]

def coords(A,x):
    # Coordinates on an ordered independent list (no ambient pivot tie).
    piv={}
    for i,r in enumerate(A):
        v=1<<i
        while r:
            j=r.bit_length()
            if j not in piv:
                piv[j]=(r,v)
                break
            a,b=piv[j]
            r^=a;v^=b
    v=0
    while x:
        a,b=piv[x.bit_length()]
        x^=a;v^=b
    return v

def chart_rows(A,S,a,internal,seed):
    """An entry of the sample table. Same index in all placements."""
    rng=Random(seed)
    n=len(A)
    if internal:
        T=[a]
        while len(T)<len(S):
            v=row(rng.getrandbits(len(S)),S)
            if rank(T+[v])>len(T):T.append(v)
        return T+add_independent(T,A,n-len(T))
    T=basis(S+[a])
    while len(T)<n:
        v=row(rng.getrandbits(n),A)
        if rank(T+[v])>len(T):T.append(v)
    return T

class Chart:
    """Only the test uses the lifts of the virtual rows."""
    def __init__(self,b,old,A,S,y,a,internal,seed):
        self.b,self.old,self.A,self.S,self.y,self.a=b,old,A,S,y,a
        self.internal=internal
        n=len(A)
        self.inside=rank(S+[a])==len(S)
        self.D=chart_rows(A,S,a,internal,seed)
        self.tail=add_independent([b]+A,old,len(old)-n-1)
        self.X=[b]+self.D+[y]+self.tail
        self.s=len(S)
        if internal:
            self.L,self.J=shape(self.s)
            self.T=table(self.s)
            self.start=1
        else:
            self.L,self.J=shape(self.s+1)
            self.start=self.s+int(not self.inside)
            axes=eye(self.s)
            self.T=[[axes[i*self.J+j] if i*self.J+j<self.s else 0
                     for j in range(self.J)] for i in range(self.L)]
        self.dim=self.L+self.J+(0 if internal else 2)
        assert n>=self.start+self.dim

    def project(self,d):
        return coords([self.b]+self.D,d)>>(self.start+1)&((1<<self.dim)-1)

    def lifts(self,W):
        """Linear systems producing d and g and the two extra anchor rows."""
        vec=[coords(self.D,x) for x in W]
        out=[]
        for j in range(self.dim):
            axes=list(range(self.start,self.start+self.dim))
            if self.internal:
                ts=self.T[j] if j<self.L else [r[j-self.L] for r in self.T]
                axes += [0]+[i for i in range(1+self.dim,self.s)
                             if any(t>>i&1 for t in ts)]
            elif self.inside:axes.append((coords(self.S,self.a)&-coords(self.S,self.a)).bit_length()-1)
            coeff=[sum(((x>>i)&1)<<l for l,x in enumerate(vec)) for i in axes]
            code=solve(coeff,[int(i==j+self.start) for i in axes])
            if code is None:return None
            out.append(row(code,W))
        return out

    def tests(self,lifts):
        L,J=self.L,self.J
        r=lifts[:L];g=lifts[L:L+J]
        yield from [('anchor',-1,u,self.a^v,0)
                    for u,v in enumerate([0] if self.internal else
                      [lifts[-1],lifts[-2],lifts[-1]^lifts[-2]])]
        for i,d in enumerate(r):
            yield 'base',i,0,d,0
            for j,h in enumerate(g):yield 'cell',i,j,d,h
            yield 'sum',i,J,d,total(g)
        d=self.b^self.a^total(r)
        yield 'base',L,0,d,0
        yield 'zero',L,0,d,0

    def branch(self,spec):
        mode,i,j,d,g=spec
        a,H=self.a,self.b^self.y
        C=H^a
        p=int(mode!='base')
        if self.internal:
            x=1^((2<<i) if 0<=i<self.L else 0)
            if mode=='cell':x^=self.T[i][j]
            if mode=='zero':x^=2<<self.L
            f=unit_solve(self.X,(x<<1)^(p<<(len(self.D)+1)))
        else:
            # Prescribe the loaded coordinates, then only the actual test rows.
            val=self.T[i][j] if mode=='cell' else 0
            if self.inside:
                bit=next(t for t in eye(self.s) if t&coords(self.S,a))
                if not dot(coords(self.S,a),val):val^=bit
            base=[self.b]+self.S
            bits=[0]+[int(bool(t&val)) for t in eye(self.s)]
            if not self.inside:base.append(a);bits.append(1)
            base.append(d);bits.append(1)
            if g:base.append(g);bits.append(int(mode=='cell'))
            extra=add_independent(base,self.A,len(self.A)+1-len(base))
            f=solve(base+extra+[self.y]+self.tail,bits+[0]*len(extra)+[p]+[0]*len(self.tail))
            assert f is not None
        R=(d^g if mode=='cell' else g)
        edges=([d,a^d,H] if mode=='base' else [d,d,C] if not g else [d,d^R,C^R])
        assert dot(a,f)==dot(d,f)==1 and not dot(R,f)
        assert walk(self.y^a,edges)[-1]==self.b
        return d,R,f,edges

    def choose(self,F,I):
        # Derive the common moves from the public chart only.
        Q=row(self.y,plus(I,eye(len(I))))
        b,a=self.b,self.a
        base=self.D[:self.s]
        q=coords([b]+base,Q)>>1
        assert q
        only=self.inside and q==coords(base,a)
        lam=code=0
        if not only:
            if self.internal:
                i,j=next((i,j) for i,T in enumerate(self.T)
                         for j,x in enumerate(T) if dot(q,x))
                lam=dot(q,1^(2<<i))
            else:
                mask=coords(base,a) if self.inside else 0
                bit=(mask&-mask)
                lam=dot(q,bit)
                i,j=next((i,j) for i,T in enumerate(self.T)
                         for j,x in enumerate(T) if dot(q,x^(bit if dot(mask,x) else 0)))
            code=(1<<i)|(1<<(self.L+j))
        if self.internal:
            w=unit_solve([b,self.y]+base,3+4*int(only)+(code<<3))
        else:
            val=0
            if only:val=coords(base,a)&-coords(base,a)
            w=unit_solve([b,self.y]+self.D,3+4*val+(code<<(self.start+2)))
        z=0
        if not lam:
            x=unit_solve([b,Q] if only else [b,Q,a],2)
            z=col(F,x)^x
        return col(F,w),z,w,Q

def merge(s,load):
    """Simultaneous clear and reload on the first load rows. Zero means finish."""
    b,D=s.b,s.clear
    Z=plus(s.frames[-1],eye(s.n))
    coeff=[col(Z,unit_solve([b]+D,1<<i)) for i in range(len(D)+1)]
    w=unit_solve([b]+D,1)
    K=basis_ker(s.old,s.n) if load else []
    assert len(K)==load and load<=len(D)
    old=len(s.ops)
    for i,d in enumerate(D):
        s.move(w^coeff[i+1]^(K[i] if i<load else 0),d)
        if not i:
            t=unit_solve([b,row(b,s.inverse)],1)
            s.move(t,b)
            s.move(t^coeff[0],b)
    s.move(w,total(D))
    assert [row(b,F) for F in s.frames[old+1:]]==walk(b,clear_edges(D,b))
    G=eye(s.n)
    for x,d in zip(K,D):G=change(G,x,d)
    assert s.frames[-1]==G

class Late(Shared):
    def reload(self,pool,count):
        # pool is the entire ordered ambient active list before the sweep.
        merge(self,count)
        self.S=self.clear[:count]
        self.A=self.S+add_independent(self.S,pool,len(pool)-count)
        self.clear=self.S[:]
        self.o=count
        self.start_old=self.old[:]
        self.image=basis_ker(self.old,self.n)

    def test_late(self,chart,spec):
        F,b=self.frames[-1],self.b
        P,z,w,Q=chart.choose(F,self.inverse)
        a,y=chart.a,chart.y
        H,C=b^y,b^y^a
        self.move(P,H)
        self.move(P^z,a)
        # No use of spec until the commitment is complete.
        mode=spec[0]
        d,R,f,edges=chart.branch(spec)
        U=dot(d,w)
        T=0
        if mode=='base':
            if U and dot(Q,f):T=a^d
            if chart.internal:
                N=target(F,b,self.old,y,d,f,H,T)
            else:
                N=change(F,col(F,f)^f,d)
                if T:
                    x=unit_solve([b,Q,a],2)
                    N=change(N,col(F,x)^x,T)
            self.direct(edges,N)
        else:
            B=change(F,z,a)
            if mode in ('anchor','zero'):
                N=target(B,b,self.old,y,d,f,C,0)
                G=self.frames[-1]
                J=change(G,col(G,f)^f,d)
                self.move(unit_solve([b,row(d,self.inverse)],1),d)
                self.direct([d],J)
                self.direct([C],N)
            else:
                X=dot(Q,f)^int(bool(z))
                if (U or dot(R,w))^(U*X):T=R
                N=target(B,b,self.old,y,d,f,C,T)
                self.direct(edges,N)
        assert self.frames[-1]==N
        assert [row(b,M) for M in self.frames[-3:]]==walk(y^a,edges)
        uses=[a,d]+([R] if R else [])
        self.advance(y,f,uses,chart.internal,y)

    def prior(self,y,d,f,z):
        F,b=self.frames[-1],self.b
        self.closed([b^y]*2)
        e=y^z
        N=target(F,b,self.old,y,d,f,e,0)
        t=col(F,f)^f
        w=unit_solve([b,d,row(e,inverse(change(F,t,d)))],1)
        self.move(w^t,d)
        self.move(w,d^e)
        self.direct([e],N)
        self.advance(y,f,[d],rank(self.S+[d])==len(self.S),e)

    def advance(self,y,f,uses,inner,newrow):
        A,S,b=self.A,self.S,self.b
        F=self.frames[-1]
        uses=[t^(b if coords([b]+A,t)&1 else 0) for t in uses]
        assert all(rank(self.start_old+[x])==len(self.start_old) for x in uses)
        new=basis(S+uses)[len(S):]
        if inner:assert not new
        else:assert new
        pivot=next(t for t in uses if dot(t,f))
        old=S[:self.o]+new
        left=add_independent([pivot],old,len(old)-1)
        T=left+S[self.o:]+([newrow] if inner else [])
        self.o=len(left)
        self.clear=self.S=[u^(pivot if dot(u,f) else 0) for u in T]
        pool=kill(A+[y],f)
        self.A=self.S+add_independent(self.S,pool,len(A)-len(self.S))
        self.old.append(y)
        assert len(self.A)==len(A) and rank(self.A+[b])==len(A)+1
        assert col(F,f)==f and row(b,F)==b
        Z=plus(F,eye(self.n))
        assert rank([b]+self.S+list(Z))==len(self.S)+1
        assert all(not row(x,Z) for x in self.start_old)
        images=[col(Z,x) for x in basis_ker([b],self.n)]
        assert rank(images+basis_ker(self.old,self.n))==rank(images)
        return len(new)

    def end(self):
        merge(self,0)
        labels=[row(self.b,F) for F in self.frames]
        return dict(n=self.n,sensor=self.b,masks=labels,blocks=self.ops,
                    turns=2*len(self.ops),reads=list(range(1,len(labels)-1)),
                    requests=labels[1:-1])

def intersect(A,S):
    return [row(x&((1<<len(A))-1),A) for x in split(A+S)[1]]

def pad(s,cap):
    """Extend the clear list with other pool rows in chronological order."""
    D=s.S[:s.o]
    for t in s.A:
        if len(D)==cap-(len(s.S)-s.o):break
        if rank(s.start_old+[t])==len(s.start_old) and rank(D+[t])>len(D):D.append(t)
    # Extra rows may be expressed using chronological y slots. Use the
    # old ambient intersection, not just its displayed basis rows.
    old=intersect(s.A,s.start_old)
    need=cap-len(D)-(len(s.S)-s.o)
    D+=add_independent(D,old,need)
    s.clear=D+s.S[s.o:]
    assert len(s.clear)==cap
