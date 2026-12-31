"""All calls are scalar. A 'box' is a loop of separately charged scalar requests."""
from split import *
from acquire import grids
from source.codes import axis,batch
from math import prod

def ceil(n,d):return (n+d-1)//d

def cut(K,E):
    even=next((v for v in K if not dot(v,v)),0)
    if even:return even,even&-even
    for v in E:
        z=v^embed(K,coord(K,v))
        if z:return z,z&-z
    raise ValueError('no residual')

def syntax(K,u):
    return (total(K)==u and len(extend(K))==len(K)
        and all(not dot(a,b) for j,a in enumerate(K) for b in K[:j]))

def one(K,i,a):
    b=K[i]
    return K[:i]+[a,a^b]+K[i+1:]

def greedy(r,ask):
    E=axes(r);u=total(E);K=[u]
    if r<=3:return E
    while len(K)<r:
        z,x=cut(K,E)
        if z in K:b=z
        else:
            L=K
            while len(L)>1:
                j=len(L)//2
                L=L[:j] if ask(x,total(L[:j]),z) else L[j:]
            b=L[0]
        # Known rows include the membership signal, the separator and the diagonal.
        rows=K+[z,x];ans=[dot(x,c)*int(c==b) for c in K]+[1,dot(x,b)]
        if len(K)==1:a=x
        else:
            P=[];v=[]
            for y,m in zip(rows,ans):
                if len(extend(P,[y]))>len(P):P.append(y);v.append(m)
            L=extend(P,E)
            a=solve(E,L,v+[ask(x,b,y) for y in L[len(P):]])
        K=one(K,K.index(b),a)
        assert syntax(K,u)
    return sorted(K)

class Decoder:
    def __init__(self,r,T,ask,branch=2,unit=None,growth=1):
        self.r=r;self.T=T;self.ask=ask;self.branch=branch
        self.E=axes(r);self.u=total(self.E)
        self.unit=unit or r;self.growth=growth
        self.charges=[];self.logs=[];self.n=0
    def box(self,L,t,purpose):
        # strict threshold t. Repeated axis code, or the smaller direct repetition.
        V=[len(v) for v in L]
        cs=list(map(axis,V));h=prod(c.stop for c in cs)
        width=prod(c.N for c in cs)
        price=width*(2*ceil(t,h)-1)
        direct=prod(V)*(2*t-1)
        self.charges.append((purpose,self.n,t,min(price,direct)))
        self.n+=min(price,direct)
        if price<direct:
            return batch(L,self.ask,lambda a,_:a,price)
        from itertools import product
        return [int(sum(self.ask(*q) for i in range(2*t-1))>=t) for q in product(*L)]
    def product(self,x,y,t):return pack(self.box([[x],[y],self.E],t,'project'))
    def leaf(self,K,t):
        # A failed score can only be a damaged move, even on invalid input.
        z,x=cut(K,self.E)
        if z in K:b=z
        else:
            s=self.box([[x],K,[z]],t,'scores')
            if sum(s)%2==0:return None
            b=K[s.index(1)]
        a=self.product(x,b,t)
        j=K.index(b)
        if not dot(a,z) or dot(a,b)!=dot(x,b):return None
        for i,c in enumerate(K):
            if i!=j and dot(a,c):return (i,j,x)
        W=one(K,j,a)
        if not syntax(W,self.u):return None
        return W
    def lift(self,K,V,f,obs,t):
        i,j,x=obs
        if f[i]==f[j]:return None
        y=self.product(V[i],x,t)
        z=self.product(V[j],y,t)
        return (f[i],f[j],z)
    def inspect(self,K,V,f,t):
        # Collapse all untouched parents to a single outside symbol.
        J=[i for i in range(len(f)) if f.count(f[i])==1]
        I=[i for i in range(len(f)) if i not in J]
        Z=[V[i] for i in I]+([total(V[i] for i in J)] if J else [])
        d=self.r
        for X,Y in grids(Z):
            # Determine the intersection under the public placement of blocks.
            assert all(a for a in Z)
            # K is independent, so coordinates in the basis Z are unambiguous.
            E=extend(Z,self.E)
            reprs=[solve(self.E,E,[int(i==j) for j in range(d)]) for i in range(len(Z))]
            A=[coord(reprs,x) for x in X];B=[coord(reprs,y) for y in Y]
            data=self.box([X,Y,self.E],t,'grid')
            error=0
            for i,a in enumerate(A):
                for j,b in enumerate(B):
                    p=(i*len(B)+j)*d
                    error|=pack(data[p:p+d])^embed(Z,a&b)
            if not error:continue
            z=error&-error
            pairs=self.box([Z,Z,[z]],t,'locate')
            for i in range(len(Z)):
                for j in range(i+1,len(Z)):
                    if not pairs[i*len(Z)+j]:continue
                    if j==len(I):
                        h=self.box([[Z[i]],[V[k] for k in J],[z]],t,'outside')
                        if not any(h):return None
                        q=J[h.index(1)]
                    else:q=I[j]
                    return self.lift(K,V,f,(I[i],q,z),t)
            return None
        return V
    def attempt(self,K,l,t):
        if l==1:return self.leaf(K,t)
        V=K;f=list(range(len(K)))
        b=min(l,self.branch)
        for j in range(b):
            m=l//b+(j<l%b)
            W=self.node(V,m)
            if isinstance(W,tuple):return self.lift(K,V,f,W,t)
            # Recover ancestry from ordered split lengths returned by the child.
            f=[f[k] for k in self.map]
            V=W
        self.map=f
        return self.inspect(K,V,f,t)
    def threshold(self,l,root=False):
        if root:return self.T+1
        t=self.unit*l
        if self.growth>1:
            # Geometric excess every g binary levels (integer upper rounding).
            g=self.growth;h=((self.r-1)//l).bit_length()-1
            t=max(t,ceil((self.T+1)*l,(self.r-1)*(1<<(h//g))))
        return min(t,self.T+1)
    def node(self,K,l,root=False):
        t=self.threshold(l,root)
        while True:
            p=self.n
            a=self.attempt(K,l,t)
            if isinstance(a,tuple):
                i,j,x=a
                if (root or not (0<=i<len(K) and 0<=j<len(K) and i!=j)
                    or not self.box([[K[i]],[K[j]],[x]],t,'witness')[0]):a=None
            if isinstance(a,list) and l==1:
                j=next(i for i,v in enumerate(K) if v!=a[i])
                self.map=list(range(j))+[j]+list(range(j,len(K)))
            status='retry' if a is None else 'witness' if isinstance(a,tuple) else 'ok'
            self.logs.append([l,len(K),p,self.n,t,status])
            if a is not None:return a
    def run(self):
        if self.r<=3:return self.E
        return sorted(self.node([self.u],self.r-1,True))


def schedule(r,T):
    """Return (arity, growth interval) for the uniform theorem. 1 disables growth."""
    n=r-1
    if T+1<2*r*n:return min(n,max(2,r*n//(T+1))),1
    g=2
    while (T+1)**g<n*(r*n)**g:g+=1
    return 2,g

def acquire(r,T,ask):
    if r<=3:return axes(r)
    if not T:return greedy(r,ask)
    b,g=schedule(r,T)
    return Decoder(r,T,ask,b,growth=g).run()
