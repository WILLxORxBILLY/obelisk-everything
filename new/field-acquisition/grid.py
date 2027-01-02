"""Grid tests, compulsory clean paths and exact schedule counts."""
from math import isqrt
from interleave import (Small, Fork, eye, row, col, plus, outer, rank, dot,
    add_independent, unit_solve, solve, basis, total, inverse, mul,
    walk, signal, basis_ker, kill, refresh)

def shape(m):
    j=isqrt(m-2)+1
    return (m-2)//j+1,j

def batch(m):
    return max(0,1+(m-sum(shape(m))-4)//2) if m>=10 else 0

def bill(k):
    assert k>=1
    m=k
    blocks=[]
    count=1
    while batch(m):
        l=batch(m)
        blocks.append([m,l])
        count+=3*m+14*l
        m-=l
    count+=sum(3*i+4 for i in range(1,m+1))
    return dict(k=k,r=2*k+1,wide=4*k+1,blocks=blocks,tail=m,
                observations=count,small=2*(count+1),large=2*(count+1+k))

def table(m):
    l,j=shape(m)
    G=[1<<(l+i+1) for i in range(j)]
    T=[G[:] for _ in range(l)]
    # First row provides the g units. Match the remaining non-a axes
    # to spare slots outside the one forbidden row of each r.
    free=[(i,h) for i in range(1,l) for h in range(j)]
    for x in range(1,m):
        if 1<<x in G:continue
        # r1 has no forbidden place, so put r2,...,rL first.
        axis=(x%l)+1 if x<=l else x
        i,h=next(cell for cell in free if cell[0]+1!=axis)
        free.remove((i,h))
        T[i][h]^=1<<axis
    assert rank(sum(T,[]))==m-1
    return T

class Grid(Fork):
    def __init__(self,b,A,W,y,old):
        self.b,self.A,self.W,self.y=b,A,W,y
        self.m=m=len(A)
        self.l,l2=shape(m)
        assert len(W)>=self.l+l2+4 and A[:len(W)]==W
        self.a=W[0]
        R=W[1:self.l+1]
        self.ds=R+[b^self.a^total(R)]
        self.gs=W[self.l+1:self.l+l2+1]
        self.star,*self.anchors=W[self.l+l2+1:self.l+l2+4]
        self.chart=[b]+A+[y]+add_independent([b]+A,old,len(old)-1-m)
        self.T=table(m)
    def indices(self):
        yield -1,0
        for i in range(self.l):
            for h in range(len(self.gs)+2):yield i,h
        yield self.l,0
        yield self.l,1
    def pair(self,i,h):
        # h=0 base, h=1..j grid, h=j+1 checksum. Last row uses two base variants.
        d=self.a if i<0 else self.ds[i]
        x=1^((2<<i) if 0<=i<self.l else 0)
        g=self.star
        t=1<<self.A.index(g)
        p,z=int(i<0),0
        if h:
            lead=1<<(self.l+1)
            if i==self.l:
                x^=lead
                p=1
            elif h>len(self.gs):
                g=total(self.gs)
                t,p,z=lead,1,1
            else:
                g=self.gs[h-1]
                t,z=self.T[i][h-1],1
        X=[self.lift(x,p),self.lift(t,z)]
        assert [col([d,g,self.a,self.y,self.b],v) for v in X]==[5+8*p,2+8*z]
        return [d,g],X
    def edges(self,i,h):
        (d,g),X=self.pair(i,h)
        c=self.y^self.a
        z=(d if dot(c,X[0]) else 0)^(g if dot(c,X[1]) else 0)
        if not z:return [d,g,d^g]
        a=g if z==d else d
        return [a,z,a]
    def select(self,M):
        Q=row(self.y,plus(inverse(M),eye(len(M))))
        q=sum(dot(Q,self.lift(1<<i,0))<<i for i in range(self.m))
        assert q
        hit=None
        s=0
        if q>>(self.l+1)&1:hit=self.l
        elif q!=1:
            hit,s=next((i,1<<h) for i,T in enumerate(self.T)
                       for h,t in enumerate(T) if dot(q,t))
        zero=self.gs+[self.star]+self.anchors
        w=unit_solve([self.b,self.y]+self.ds+zero,3+(0 if hit is None else 4<<hit))
        value=0 if hit is None else dot(Q,self.pair(hit,0)[1][0])
        v=unit_solve([self.y,self.a]+self.ds+zero,
                     1+(0 if hit is None else value*(4<<hit))+(s<<(2+len(self.ds))))
        return w,v,q,hit,s

def routes(b,W,T,f,c,anchors,tag=None):
    D=[b]+kill(T,f)
    h=kill(anchors,f)[0]
    if tag is not None:
        return [tag[0],tag[1],tag[1],h]+D+D[::-1]+[h],h,D
    e=c^b
    B=add_independent([e],D,len(D)-1)
    return [h]+B+[e]+B[::-1]+[h]*(1+2*(4-len(D))),h,B

def next_chart(V,active,mask):
    a=row(signal(len(V),mask),V)
    H=[row(i,V) for i in basis_ker([mask],len(V))]
    W=[a]+add_independent([a],H,len(H)-1)
    return W,W+add_independent(W,active,len(active)-len(W))

def old_tests(d,V,A,old,y,b):
    # The list depends on public rows before the next hyperplane is decoded.
    chart=[b]+A+[y]+add_independent([b]+A,old,len(old)-1-len(A))
    j=next(i for i in range(len(A)) if dot(d,unit_solve(chart,2<<i)))
    f=unit_solve(chart,2<<j)
    def adjust(x):return x^(f if dot(d,x) else 0)
    return [f^(adjust(unit_solve(chart,2<<i))) for i in range(len(A))]

def codes(V,tests):
    used=set()
    out=[]
    for f in tests:
        K=kill(V,f)
        a=next(row(i,K) for i in range(1,len(used)+2) if row(i,K) not in used)
        b=next(x for i in range(1,2*len(used)+3) if (x:=row(i,K))!=a
               and x not in used and x^a not in used)
        out.append((a,b,a^b))
        used.update(out[-1])
    return out

def old_route(d,V,A,old,y,b,p,mask):
    tests=old_tests(d,V,A,old,y,b)
    f=tests[p]
    K=kill(V,f)
    if mask is None:return f,(codes(V,tests)[p][0],K[0])
    normal=unit_solve(V,mask)
    z=next(x for x in codes(V,tests)[p] if not dot(x,normal))
    e=row(signal(len(K),col(K,normal)),K)
    return f,(z,e)

class Compact(Small):
    def __init__(self,b,old,U,n):
        super().__init__(b,old,U,n)
        self.V=self.active=U
        self.last=None
    def triple(self,D,edges,J):
        # First direction is free modulo ker(D F^-1). Last two are forced.
        F=self.frames[-1]
        H=plus(F,J)
        d,g,r=edges
        x=unit_solve([g,r],1)
        z=unit_solve([g,r],2)
        Hx,Hz=col(H,x),col(H,z)
        R=mul(D,self.inverse)
        for t in range(4):
            v=unit_solve([self.b]+list(R),1+2*t)
            if dot(row(d,self.inverse),v):continue
            w=Hx^(v if dot(d,x) else 0)
            K=plus(F,outer(v,d,self.n))
            if dot(row(g,inverse(K)),w):continue
            self.move(v,d)
            self.move(w,g)
            self.move(Hz^(v if dot(d,z) else 0),r)
            assert self.frames[-1]==J
            return
        raise AssertionError('missing quotient path')
    def meet(self,B,G,e=0,core=()):
        # Traverse a common column replacement from both endpoints.
        F=self.frames[-1]
        D=B+([e] if e else list(core))
        assert row(self.b,F)^row(self.b,G)==e
        back=[]
        for i,d in enumerate(B):
            x=unit_solve(D+[row(self.b,F)],1<<i)
            u=row(d,self.inverse)
            v=row(d,inverse(G))
            t=unit_solve([self.b,u,v],7)
            z=col(G,x)^t
            back.append((z,d))
            G=plus(G,outer(z,d,self.n))
            self.move(col(self.frames[-1],x)^t,d)
        if e:self.move(col(plus(self.frames[-1],G),unit_solve([e],1)),e)
        if core:self.triple(core,core+[total(core)],G)
        assert self.frames[-1]==G
        for v,d in reversed(back):self.move(v,d)
    def play(self,y,j,p,choice,signal_mask,pre=False):
        b,A,W,old=self.b,self.A,self.W,self.old
        M=self.frames[-1]
        fork=Grid(b,A,W,y,old)
        start=len(self.ops)
        if pre:
            self.closed([b^y]*2)
            d=W[j]
            f,tag=old_route(d,self.V,self.active,old,y,b,p,self.last)
            z=col(M,f)^f
            w=unit_solve([b,d],1)
            self.move(w,d)
            self.move(w^z,d)
            self.closed([tag[0]]*2)
            self.closed([tag[1]]*2)
            T=[d,y]
            anchors=add_independent([d],W,2)
            c=b
        else:
            w,v,*_=fork.select(M)
            self.move(col(M,w),b^y)
            self.move(col(self.frames[-1],v),fork.a)
            D,X=fork.pair(j,p)
            d,g=D
            G=J=self.frames[-1]
            for x,r in zip(X,D):J=plus(J,outer(col(G,x)^x,r,self.n))
            self.triple(D,fork.edges(j,p),J)
            c=row(b,J)
            f=X[choice]
            tag=None
            anchors=fork.anchors
            T=basis([fork.a,d^(b if j==fork.l else 0),g])+[y]
        N,_=refresh(M,b,A,W,y,old,f,T)
        edges,h,B=routes(b,W,T,f,c,anchors,tag)
        t=unit_solve([b,h],1)
        self.move(t,h)
        self.meet(B,plus(N,outer(t,h,self.n)),c^b)
        self.move(t,h)
        assert self.frames[-1]==N
        self.closed([h]*(start+14-len(self.ops)))
        assert len(self.ops)==start+14
        assert [row(b,F) for F in self.frames[start+6:]]==walk(row(b,self.frames[start+5]),edges)
        V=kill(W,f)
        self.last=signal_mask
        self.V=V
        self.active=kill(A+[y],f)
        self.W,self.A=next_chart(V,self.active,signal_mask)
        self.old.append(y)
        assert col(N,f)==f and rank(self.A+list(plus(N,eye(self.n))))==len(A)
    def finish(self):
        self.meet(self.active[:-2],eye(self.n),core=self.active[-2:])
        self.A=[]
        return super().finish()
