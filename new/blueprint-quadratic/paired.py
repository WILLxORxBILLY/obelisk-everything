"""Use both sides of every recovered projection column. Arbitrary public orthonormal chart."""
from algebra import independent, ortho, dot, mix, coords, axes, fold

def dual_solve(e,rows,bits):
    # The linear functionals are a basis but need not be orthogonal.
    s=len(e)
    a=[coords(e,r)|(b<<s) for r,b in zip(rows,bits,strict=True)]
    if len(a)!=s: raise ValueError('dimension')
    for i in range(s):
        j=next((t for t in range(i,s) if (a[t]>>i)&1),None)
        if j is None: raise ValueError('singular probe system')
        a[i],a[j]=a[j],a[i]
        for t in range(s):
            if t!=i and (a[t]>>i)&1: a[t]^=a[i]
    return mix(e,sum((v>>s)<<i for i,v in enumerate(a)))

class Column:
    def __init__(self,e,x,A,B,uniform):
        self.e=e; self.x=x; self.A=A; self.B=B
        known=A+B
        self.k=k=len(e)-len(known)
        comp=independent(known+e)[len(known):]
        if len(comp)!=k or k<=0: raise ValueError('known subspaces')
        mask=uniform(k)
        self.y=mix(comp,mask)
        self.readers=independent([self.y]+comp)[1:]
        assert len(self.readers)==k-1

    def checks(self,prefix,rng):
        for _ in range(6):
            a=mix(self.A,rng.getrandbits(len(self.A)))
            b=mix(self.B,rng.getrandbits(len(self.B)))
            z=mix(self.e,rng.getrandbits(len(self.e)))
            yield self.x,a^b,z,dot(a,z)
        for _ in range(6):
            pick=rng.getrandbits(len(prefix))
            yield self.x,self.y,mix(self.readers,pick),mix(prefix,pick)

    def advance(self,data,uniform,log=None):
        vals=[dot(self.y,a) for a in self.A]+[0]*len(self.B)+[dot(self.x,self.y)]+data
        a=dual_solve(self.e,self.A+self.B+[self.y]+self.readers,vals)
        b=self.y^a
        A=independent(self.A+[a]); B=independent(self.B+[b])
        if any(dot(l,r) for l in A for r in B) or len(A)+len(B)>len(self.e):
            raise ValueError('inconsistent column')
        if log is not None:
            log.append(dict(e=self.e,x=self.x,A=self.A,B=self.B,y=self.y,
                            readers=self.readers,bits=data,u=a,v=b,left=len(A),right=len(B)))
        if len(A)+len(B)==len(self.e):
            L,R=ortho(A),ortho(B)
            if fold(L)!=self.x or fold(R)!=(fold(self.e)^self.x):
                raise ValueError('selector')
            return L,R
        nxt=Column(self.e,self.x,A,B,uniform)
        if nxt.k==1: return nxt.advance([],uniform,log)
        return nxt

def start(e,x,uniform):
    return Column(e,x,[x],[fold(e)^x],uniform)

def paired(n,ask,rng,log=None):
    def uniform(k): return rng.randrange(1,1<<k)
    def rec(e):
        if len(e)<=3: return e
        x=mix(e,rng.randrange(1,(1<<len(e))-1))
        col=start(e,x,uniform)
        while isinstance(col,Column):
            col=col.advance([ask(col.x,col.y,z) for z in col.readers],uniform,log)
        l,r=col
        return rec(l)+rec(r)
    return sorted(rec(axes(n)))

