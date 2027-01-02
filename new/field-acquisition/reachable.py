"""One protected input per disclosure, with triangular stored columns."""
from grid import (Grid,Compact,Small,batch,old_tests,kill,next_chart,signal,add_independent,
                  plus,outer,col,row,eye,dot,rank,unit_solve,total,basis_ker,basis,walk)

def bill(k):
    if k<1:raise ValueError('positive k required')
    m=k
    blocks=[]
    count=1
    while batch(m):
        l=batch(m)
        blocks.append([m,l])
        count+=2*m+4+6*l
        m-=l
    count+=sum(2*i+5 for i in range(1,m+1))
    return dict(k=k,r=2*k+1,wide=4*k+1,blocks=blocks,tail=m,
                observations=count,small=2*(count+1),large=2*(count+1+k))

class Single(Grid):
    def test(self,i,j):
        (d,g),(x,t)=self.pair(i,j)
        mode=('anchor' if i<0 else 'base' if not j else 'zero' if i==self.l
              else 'sum' if j>len(self.gs) else 'cell')
        f=x^t if mode=='cell' else x
        H=self.b^self.y^(d if mode!='base' else 0)
        L=self.a^d
        R=g^(d if mode=='cell' else 0)
        if mode=='base':edges=[d,H,H^L,H]
        elif mode=='anchor':edges=[d,d,g,g^H]
        elif mode=='zero':edges=[d,d,L,H]
        else:edges=[d,d^R,L,H^R]
        assert dot(d,f) and dot(self.a,f) and col([H,L,R],f)==0
        assert walk(self.y^self.a,edges)[-1]==self.b
        return mode,d,g,f,H,L,R,edges

def names(V,tests):
    # Disjoint three-dimensional subspaces off zero. Avoid two hyperplanes.
    used=set()
    for f in tests:
        K=kill(V,f)
        B=[0]
        for _ in range(3):
            avoid={x^z for x in used|{0} for z in B}
            a=next(t for i in range(1,len(avoid)+1) if (t:=row(i,K)) not in avoid)
            B+=[x^a for x in B]
        used.update(B[1:])
        yield B[1:]

def marker(d,V,A,old,y,b,p,mask):
    tests=old_tests(d,V,A,old,y,b)
    f=tests[p]
    K=kill(V,f)
    label=0
    if mask is not None:
        normal=unit_solve(V,mask)
        label=row(signal(len(K),col(K,normal)),K)
    return f,list(names(V,tests))[p],y^label

def clear_edges(A,b):
    return [A[0],b,b]+A[1:]+[total(A)]

def supplement(M,b,old,y,d,f,H,T):
    """T gives a requested old-row adjustment, H carries the new hidden slot."""
    n=len(M)
    Z=plus(M,eye(n))
    base=plus(M,outer(col(Z,f),d,n))
    K=basis_ker(old,n)
    K1=basis_ker(old+[y],n)
    domain=basis_ker([b],n)
    def image(P):
        Q=plus(P,eye(n))
        return basis([col(Q,x) for x in domain])
    if T:
        R=image(base)
        t=next(x for x in K if dot(y,x))
        if rank(R+K)>len(R) and rank(R+[t])==len(R):
            t^=next(x for x in K1 if rank(R+[x])>len(R))
        base=plus(base,outer(t,T,n))
    R=image(base)
    if rank(R+K1)>len(R):
        z=next(x for x in K1 if rank(R+[x])>len(R))
        base=plus(base,outer(z,H,n))
    final=image(base)
    assert rank(final+K1)==len(final) and rank(base)==n and col(base,f)==f
    return base

class Reach(Compact):
    def __init__(self,b,old,U,n):
        super().__init__(b,old,U,n)
        self.clear=U[:]
    def direct(self,D,N):
        P=plus(self.frames[-1],N)
        assert rank(D)==len(D)
        for i,d in enumerate(D):self.move(col(P,unit_solve(D,1<<i)),d)
        assert self.frames[-1]==N
    def play(self,y,j,p,signal_mask,pre=False,tag=0):
        b,A,W,old=self.b,self.A,self.W,self.old
        M=self.frames[-1]
        fork=Single(b,A,W,y,old)
        start=len(self.ops)
        if pre:
            self.closed([b^y]*2)
            d=W[j]
            f,options,e=marker(d,self.V,self.active,old,y,b,p,self.last)
            z=options[tag]
            assert rank(W+[z])==len(W)
            N=supplement(M,b,old,y,d,f,e,0)
            F0=plus(M,outer(col(M,f)^f,d,self.n))
            # Common pivot kills the marker rows in the two charts.
            from grid import inverse
            u=unit_solve([b,d,z,row(e,inverse(F0))],1)
            w=u^col(M,f)^f
            self.move(w,d)
            self.move(u,d^z)
            self.move(u,z^e)
            self.direct([e],N)
            mode='prior'
        else:
            w,v,q,hit,s=fork.select(M)
            self.move(col(M,w),b^y)
            self.move(col(self.frames[-1],v),fork.a)
            mode,d,g,f,H,L,R,edges=fork.test(j,p)
            U,V=dot(d,w),dot(d,v)
            qf=dot(q,col(A,f))
            beta=U*((1^V) if mode=='sum' else V)
            gamma=U*(qf^V) if mode=='cell' else 0
            T=(L if beta else 0)^(R if gamma else 0)
            N=supplement(M,b,old,y,d,f,H,T)
            if mode in ('cell','sum'):
                self.direct(edges,N)
            else:
                G=self.frames[-1]
                J=plus(G,outer(col(G,f)^f,d,self.n))
                if mode=='base':
                    self.direct([d],J)
                    self.triple([H,L],edges[1:],N)
                else:
                    w=unit_solve([b,row(d,self.inverse)],1)
                    self.move(w,d)
                    self.direct([d],J)
                    self.direct(edges[2:],N)
            assert [row(b,F) for F in self.frames[start+3:]]==walk(y^fork.a,edges)
        assert self.frames[-1]==N and len(self.ops)==start+6
        self.last=signal_mask
        self.V=kill(W,f)
        self.active=kill(A+[y],f)
        self.W,self.A=next_chart(self.V,self.active,signal_mask)
        pivot=next(t for t in W if dot(t,f))
        # Update only by old load rows. Keep y slots in chronological order.
        self.clear=[t^(pivot if dot(t,f) else 0) for t in
                    add_independent([pivot],self.clear,len(A)-1)]+[y^(pivot if dot(y,f) else 0)]
        self.old.append(y)
        assert rank(self.clear+self.A)==len(A)
        return mode
    def finish(self):
        b=self.b
        D=self.clear
        start=len(self.ops)
        Z=plus(self.frames[-1],eye(self.n))
        C=[col(Z,unit_solve([b]+D,1<<i)) for i in range(len(D)+1)]
        w=unit_solve([b]+D,1)
        for i,d in enumerate(D):
            self.move(w^C[i+1],d)
            if not i:
                t=unit_solve([b,row(b,self.inverse)],1)
                self.move(t,b)
                self.move(t^C[0],b)
        self.move(w,total(D))
        assert [row(b,F) for F in self.frames[start+1:]]==walk(b,clear_edges(D,b))
        self.A=[]
        return Small.finish(self)
