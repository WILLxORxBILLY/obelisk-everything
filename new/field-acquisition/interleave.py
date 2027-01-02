"""Compressed full-penalty blocks. Physical rows and columns are binary masks."""
from temporal import (eye,rank,row,col,dot,solve,total,plus,outer,inverse,mul,
    split,add_independent,basis_ker,interpolate,loop,plan)
from flags import basis

def batch(m):return max(0,1+(m-m//2-7)//2) if m>=13 else 0

def bill(k):
    assert k>=1
    m=k
    blocks=[]
    count=0
    while m>=13:
        l=batch(m)
        blocks.append([m,l])
        count+=5*m+1+40*l
        m-=l
    count+=sum(3*i+4 for i in range(1,m+1))
    return dict(k=k,r=2*k+1,wide=4*k+1,blocks=blocks,tail=m,
                observations=count+1,small=2*(count+2),large=2*(count+2+k))

def kill(A,f):
    return [row(i,A) for i in basis_ker([col(A,f)],len(A))]

def signal(d,x):
    """Nonzero dual mask -> unique nonzero orthogonal label."""
    assert d>=2 and 0<x<1<<d
    y=0
    if d%2:y=(0,2,1,4,3,5,7,6)[x&7]
    for j in range(3*(d%2),d,2):
        y|=((x>>j)&1)<<(j+1)|((x>>(j+1))&1)<<j
    assert y and not dot(x,y)
    return y

def unit_solve(A,t):
    x=solve(A,[(t>>j)&1 for j in range(len(A))])
    assert x is not None
    return x

def walk(a,edges):
    out=[]
    for x in edges:
        assert x
        a^=x
        assert a
        out.append(a)
    return out

def marker(W,tests):
    """One distinct orthogonal signal per alternative, by greedy first fit."""
    seen=set()
    out=[]
    for f in tests:
        K=kill(W,f)
        v=next(row(i,K) for i in range(1,len(tests)+1) if row(i,K) not in seen)
        seen.add(v)
        out.append(v)
    return out

class Fork:
    def __init__(self,b,A,W,y,old):
        """A is the ordered active basis extending W. old includes b.
        The complement is chosen by row indices, identically for all placements.
        """
        self.b,self.A,self.W,self.y=b,A,W,y
        self.m=m=len(A)
        self.l=l=m//2
        assert m>=13 and len(W)>=l+7 and A[:len(W)]==W
        self.a=a=W[0]
        self.r=W[1:l+1]
        self.ds=self.r+[b^a^total(self.r)]
        self.aux=W[l+1:l+4]
        self.special=W[l+4]
        self.anchors=W[l+5:l+7]
        self.chart=[b]+A+[y]+add_independent([b]+A,old,len(old)-1-m)
        assert rank(self.chart)==len(old)+1
        # Assign the m-1 unit differences other than a to pairs of slots.
        # In pair j avoid r_j. A cyclic shift by one avoids the forbidden index.
        self.pairs=[]
        for j in range(l+1):
            slots=[1+(2*j+i+1)%(m-1) for i in range(2)] if j<l else []
            assert j==l or j+1 not in slots
            g=next(v for v in self.aux if A.index(v) not in slots)
            self.pairs.append((g,[1<<i for i in slots] if slots else [0,0]))
        assert rank([v for _,pair in self.pairs for v in pair])==m-1

    def lift(self,x,p):
        return unit_solve(self.chart,(x<<1)|(p<<(self.m+1)))

    def pair(self,j,p):
        """j=-1 is the extra test on a. Return physical test rows and columns."""
        if j<0:
            assert p==1
            d,g=self.a,self.special
            X=[self.lift(1,1),self.lift(1<<self.A.index(g),0)]
        else:
            d=self.ds[j]
            g,(r,s)=self.pairs[j]
            x=1|((1<<(j+1)) if j<self.l else 0)
            X=[self.lift(x^(r*p),p),self.lift((1<<self.A.index(g))^(s*p),0)]
        assert [col([d,g,self.a,self.y,self.b],v) for v in X]==[5+8*p,2]
        return [d,g],X

    def pre(self,j):
        h=1<<j
        X=[self.lift(h^(0 if i==j else 1<<i),0) for i in range(self.m)]
        return X,marker(self.W,X)

    def select(self,M):
        """Choose both right directions before learning the test."""
        a,b,y=self.a,self.b,self.y
        Q=row(y,plus(inverse(M),eye(len(M))))
        q=sum(dot(Q,self.lift(1<<i,0))<<i for i in range(self.m))
        assert q
        hit=None
        s=0
        if q!=1:
            hit,s=next((j,t) for j,(_,pair) in enumerate(self.pairs) for t in (0,1)
                       if dot(q,pair[0]^(t*pair[1])))
        # First direction. b and the d rows span b,a,r.
        zero=self.aux+[self.special]+self.anchors
        w=unit_solve([b,y]+self.ds+zero,3+(0 if hit is None else 4<<hit))
        value=0
        if hit is not None:
            _,X=self.pair(hit,0)
            value=dot(Q,X[0]^(s*X[1]))
        v=solve([y,a]+self.ds+zero,[1,0]+[int(j==hit)*value for j in range(self.l+1)]
                +[s,s,s,0,0,0])
        assert v is not None
        return w,v,q,hit,s

    def edges(self,j,p):
        (d,g),X=self.pair(j,p)
        # The first four edges display d,g, then parity padding and two passes.
        edges=[d,d,g,g]+([d,d,d] if not p else [d,g,d^g])
        edges+= [d,d,g,g,g,g,d,d]
        c=self.y^self.a
        assert total(edges)==(0 if p else d)
        return edges+[c^self.b^total(edges)]

def refresh(M,b,A,W,y,old,f,T):
    """Retain the old frame off T and cover all remaining hidden columns."""
    n=len(M)
    oldT=T[:-1]
    rem=add_independent(oldT,A,len(A)-len(oldT))
    pivot=next(x for x in oldT if dot(x,f))
    rem=[x^(pivot if dot(x,f) else 0) for x in rem]
    C=oldT+rem
    newrows=kill(T,f)
    assert len(newrows)==len(oldT)
    # Expand Z on oldT and the complementary rows. Drop oldT.
    Z=plus(M,eye(n))
    H=[col(Z,unit_solve(C,1<<i)) for i in range(len(oldT),len(C))]
    known=basis(H)
    new=[]
    for h in basis_ker(old+[y],n):
        if rank(known+[h])>len(known):new.append(h);known.append(h)
    assert len(new)<=len(newrows)
    N=eye(n)
    for v,d in list(zip(H,rem))+list(zip(new,newrows)):N=plus(N,outer(v,d,n))
    assert rank(N)==n and col(N,f)==f
    return N,[b]+newrows

def repair_edges(b,W,f,T,anchors,tag):
    h=kill(anchors,f)[0]
    rows=[b]+kill(T,f)
    edges=[tag,tag,h]+[d for d in rows+rows[::-1] for _ in range(2)]+[h]
    edges+=[h]*(20-len(edges))
    assert len(edges)==20
    return edges,h,rows

class Small:
    """Run a block, retaining actual clean frames and all accepted labels."""
    def __init__(self,b,old,U,n):
        self.old=old[:]
        self.b=b
        self.n=n
        self.A=self.W=U[:]
        self.K=basis_ker(old,n)
        assert len(self.K)==len(U) and rank([b]+U)==len(U)+1
        self.frames=[eye(n)]
        self.ops=[]
        self.inverse=eye(n)
        w=solve([b]+U,[1]+[0]*len(U))
        for d,z in zip(U,self.K):self.move(w^z,d)
        self.move(w,total(U))
    def move(self,v,d):
        F=self.frames[-1]
        u=row(d,self.inverse)
        assert d and dot(self.b,v) and not dot(u,v)
        self.frames.append(plus(F,outer(v,d,self.n)))
        self.ops.append([(u,v)])
        self.inverse=plus(self.inverse,outer(col(self.inverse,v),u,self.n))
    def closed(self,L,other=()):
        w=solve([self.b]+[row(d,self.inverse) for d in list(L)+list(other)],
                [1]+[0]*(len(L)+len(other)))
        assert total(L)==0 and w is not None
        for d in L:self.move(w,d)
    def sweep(self,D,G):
        A=interpolate(self.frames[-1],G,self.b,D)
        for d,J in zip(D+D[::-1],A[1:]):
            v=col(plus(self.frames[-1],J),solve([d],[1]))
            w=solve([self.b,row(d,self.inverse)],[1,0])
            self.move(w,d)
            self.move(w^v,d)
            assert self.frames[-1]==J
    def play(self,y,j,p,choice,signal_mask,pre=False):
        """Branch indices specify public batches. The signal mask names a hyperplane."""
        b,A,W,old=self.b,self.A,self.W,self.old
        M=self.frames[-1]
        fork=Fork(b,A,W,y,old)
        a=fork.a
        begin=len(self.ops)
        if pre:
            self.closed([b^y]*2)
            tests,tags=fork.pre(j)
            f=tests[p]
            d=W[j]
            self.closed([d]*12)
            z=col(M,f)^f
            w=solve([b,d],[1,0])
            self.move(w,d)
            self.move(w^z,d)
            self.closed([tags[p]]*2)
            T=[d,y]
            anchors=add_independent([d],W,2)
            tag=tags[p]
            data={}
        else:
            w,v,q,idx,s=fork.select(M)
            self.move(col(M,w),b^y)
            self.move(col(self.frames[-1],v),a)
            # Only now use the public pair.
            G=self.frames[-1]
            (d,g),X=fork.pair(j,p)
            T=basis([a,d^(b if j==fork.l else 0),g])+[y]
            anchors=fork.anchors
            self.closed([d,d,g,g])
            if p:self.closed([d,g,d^g])
            else:
                self.closed([d,d])
                t=solve([b,row(d,self.inverse)],[1,0])
                self.move(t,d)
            J=G
            for x,r in zip(X,[d,g]):J=plus(J,outer(col(G,x)^x,r,self.n))
            assert rank(J)==self.n and all(col(J,x)==x for x in X)
            self.sweep([d,g],J)
            edge=row(b,J)^b
            t=solve([b,row(edge,self.inverse)]+anchors,[1,0,0,0])
            self.move(t,edge)
            assert all(col(self.frames[-1],x)==x for x in X)
            assert [row(b,F) for F in self.frames[begin+3:]]==walk(y^a,fork.edges(j,p))
            # Only now select the surviving test column.
            f=X[choice]
            tag=marker(W,X)[choice]
            data=dict(q=q,hit=idx,selector=s)
        assert len(self.ops)==begin+18
        N,D=refresh(M,b,A,W,y,old,f,T)
        edges,h,rows=repair_edges(b,W,f,T,anchors,tag)
        assert D==rows and row(h,self.frames[-1])==row(h,N)==h
        self.closed([tag,tag])
        t=solve([b,h],[1,0])
        self.move(t,h)
        self.sweep(D,plus(N,outer(t,h,self.n)))
        self.move(t,h)
        self.closed([h]*(20-4-4*len(D)))
        assert self.frames[-1]==N
        assert [row(b,F) for F in self.frames[begin+19:]]==walk(b,edges)
        V=kill(W,f)
        label=row(signal(len(V),signal_mask),V)
        self.closed([label,label])
        newW=[row(i,V) for i in basis_ker([signal_mask],len(V))]
        active=kill(A+[y],f)
        self.A=newW+add_independent(newW,active,len(A)-len(newW))
        self.W=newW
        self.old.append(y)
        assert len(self.ops)==begin+40 and col(N,f)==f
        Z=plus(N,eye(self.n))
        assert rank(self.A+list(Z))==len(self.A)
        im=[col(Z,e) for e in eye(self.n)]
        assert rank(im+basis_ker(self.old,self.n))==rank(im)
        return dict(y=y,j=j,p=p,choice=choice,mask=signal_mask,pre=pre,**data)
    def finish(self):
        self.sweep(self.A,eye(self.n))
        assert self.frames[-1]==eye(self.n)
        masks=[row(self.b,F) for F in self.frames]
        return dict(n=self.n,sensor=self.b,masks=masks,blocks=self.ops,
                    turns=2*len(self.ops),reads=list(range(1,len(masks))),requests=masks[1:])
