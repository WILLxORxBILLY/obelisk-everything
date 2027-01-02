"""Five-edge returns with a single exposed direction. Masks are binary."""
from math import comb
from itertools import combinations,chain
from reachable import (Single,Reach,eye,row,col,dot,total,outer,plus,kill,unit_solve,
                       basis_ker,rank,walk,add_independent,basis)
from grid import inverse,next_chart

def masks(n,t):
    for i in range(1,t+1):
        for s in combinations(range(n),i):yield sum(1<<x for x in s)

def volume(v):return sum(comb(v,i) for i in range(4))

def fits(v,m,initial):
    return (comb(m+1,2)*(1 if initial else volume(v))-1).bit_length()<=v-4

def encode(v,msg,s):
    # Multiplication by s on blocks of 4 to 7 bits with fixed moduli.
    out=i=0
    while i<v-4:
        n=v-4-i
        if n>=8:n=4
        modulus=(1<<n)^(5 if n==5 else 3)
        u=(msg>>i)&((1<<n)-1)
        for j in range(4):
            if s>>j&1:out^=u<<i
            u<<=1
            if u>>n:u^=modulus
        i+=n
    return out

def tag_word(v,msg,s):
    assert 0<s<16 and msg<1<<(v-4)
    return s|(encode(v,msg,s)<<4)

def untag(v,tag):
    s=tag&15
    assert s
    B=[encode(v,1<<i,s) for i in range(v-4)]
    return unit_solve([col(B,e) for e in eye(v-4)],tag>>4)

def name(d,V,A,old,y,b,mask,p,tag):
    chart=[b]+A+[y]+add_independent([b]+A,old,len(old)-len(A)-1)
    f=unit_solve(chart,p<<1)
    index=next(i for i,x in enumerate(masks(len(A),2)) if x==p)
    v=len(V)
    if mask is not None:
        delta=unit_solve([col(V,e) for e in eye(max(V+[d]).bit_length())],d)
        flip=next(i for i,x in enumerate(chain([0],masks(v,3))) if x==delta^mask)
        index=index*volume(v)+flip
    z=tag_word(v,index,tag)
    assert untag(v,z)==index
    return f,y^row(z,V)

def change(F,v,d):return plus(F,outer(v,d,len(F)))

def target(F,b,old,y,d,f,H,T):
    """F may already include the common shear. T is an old row killed by f."""
    n=len(F)
    Z=plus(F,eye(n))
    X=basis_ker([b],n)
    K=basis_ker(old+[y],n)
    def image(G):
        D=plus(G,eye(n))
        return basis([col(D,x) for x in X])
    G=change(F,col(Z,f),d)
    if T:
        L=image(F)
        R=image(G)
        Y=row(y,inverse(F))
        z=next(x for x in L if dot(Y,x))
        if len(R)<len(L) and rank(R+[z])==len(R):
            a=next(x for x in L if rank(R+[x])>len(R))
            z=a if dot(Y,a) else a^z
        G=change(G,z,T)
    R=image(G)
    extra=next((x for x in K if rank(R+[x])>len(R)),0)
    N=change(G,extra,H)
    L=image(N)
    assert rank(L+K)==len(L) and rank(N)==n and col(N,f)==f
    return N

class Fused(Single):
    def test(self,i,j):
        mode,d,g,f,H,L,R,_=super().test(i,j)
        C=self.b^self.y^self.a
        if mode=='base':edges=[d,L,H]
        elif mode in ('zero','anchor'):edges=[d,d,C]
        else:edges=[d,d^R,C^R]
        assert walk(self.y^self.a,edges)[-1]==self.b
        return mode,d,g,f,H,L,R,edges
    def choose(self,F):
        b,y,a=self.b,self.y,self.a
        Q=row(y,plus(inverse(F),eye(len(F))))
        q=sum(dot(Q,self.lift(1<<i,0))<<i for i in range(self.m))
        assert q
        i=j=None
        lam=0
        if q!=1:
            i,j=next((i,j) for i,T in enumerate(self.T)
                     for j,t in enumerate(T) if dot(q,t))
            lam=dot(Q,self.pair(i,0)[1][0])
        w=unit_solve([b,y]+self.ds+self.gs,
                     3 if i is None else 3+(4<<i)+(4<<(len(self.ds)+j)))
        z=0
        if not lam:
            x=unit_solve([b,Q] if q==1 else [b,Q,a],2)
            z=col(F,x)^x
        return w,z,q

class Short(Reach):
    def play(self,y,j,p,signal_mask,pre=False,tag=0,short=True):
        if not short:return super().play(y,j,p,signal_mask,pre,tag)
        b,A,W,old=self.b,self.A,self.W,self.old
        M=self.frames[-1]
        start=len(self.ops)
        if pre:
            self.closed([b^y]*2)
            d=row(j,self.V)
            f,e=name(d,self.V,self.active,old,y,b,self.last,p,tag)
            assert rank(W+[d,e^y])==len(W) and dot(d,f) and not dot(e,f)
            N=target(M,b,old,y,d,f,e,0)
            z=col(M,f)^f
            w=unit_solve([b,d,row(e,inverse(change(M,z,d)))],1)
            self.move(w^z,d)
            self.move(w,d^e)
            self.direct([e],N)
            mode='prior'
        else:
            fork=Fused(b,A,W,y,old)
            w,z,q=fork.choose(M)
            Acol=col(M,w)
            self.move(Acol,b^y)
            self.move(Acol^z,fork.a)
            # No continuation label was used above.
            mode,d,g,f,H,L,R,edges=fork.test(j,p)
            U=dot(d,w)
            if mode=='base':
                N=target(M,b,old,y,d,f,H,L if U and dot(q,col(A,f)) else 0)
                self.direct(edges,N)
            else:
                B=change(M,z,fork.a)
                C=b^y^fork.a
                if mode in ('anchor','zero'):
                    N=target(B,b,old,y,d,f,C,0)
                    J=change(self.frames[-1],col(self.frames[-1],f)^f,d)
                    self.move(unit_solve([b,row(d,self.inverse)],1),d)
                    self.direct([d],J)
                    self.direct([C],N)
                else:
                    X=dot(q,col(A,f))^int(bool(z))
                    beta=(U or dot(R,w))^(U*X)
                    N=target(B,b,old,y,d,f,C,R if beta else 0)
                    self.direct(edges,N)
            assert [row(b,F) for F in self.frames[start+3:]]==walk(y^fork.a,edges)
        assert self.frames[-1]==N and len(self.ops)==start+5
        self.last=signal_mask
        self.V=kill(W,f)
        self.active=kill(A+[y],f)
        self.W,self.A=next_chart(self.V,self.active,signal_mask)
        pivot=next(t for t in W if dot(t,f))
        self.clear=[t^(pivot if dot(t,f) else 0) for t in
                    add_independent([pivot],self.clear,len(A)-1)]+[y^(pivot if dot(y,f) else 0)]
        self.old.append(y)
        return mode
