"""Synthetic installed turn model. Test fixture owns residents. Capture only a scalar."""
from acquire import *
def J(x): # adjacent exchange
    even=((1<<(2*((x.bit_length()+1)//2)))-1)//3
    return ((x&even)<<1)|((x>>1)&even)
def change(f,u):return [v^u*dot(v,u) for v in f]
def draw(r,rng):
    f=axes(r)
    for _ in range(4*r):
        u=rng.getrandbits(r);f=change(f,u^dot(u,u))
    return sorted(f)
class Rig:
    def __init__(self,f,last=None):
        self.first=f;self.last=f if last is None else last
        self.r=len(f);assert self.r%2==0
        self.n=0
    def raw(self,x,y,z):
        self.n+=1
        out=0
        for v,w in zip(self.first,self.last):
            u=y^v*dot(J(v),y)
            u^=x*dot(J(x),u)
            u^=w*dot(J(w),u)
            out^=u^y
        return dot(z,out) # physical reader J(z)
    def pair(self,p,z):
        t=(1<<self.r)-1
        y=J(p)^t*dot(t,p)
        return self.raw(t,y,z)^self.raw(0,y,z)^dot(z,t*dot(t,y)^p)
    def scalar(self,p,q,z):
        x=J(p);y=J(q)
        return self.raw(x,y,z)^dot(z,x*dot(x,y)^p*dot(p,y))

class Faults:
    def __init__(self,style,rng):
        self.style=style;self.rng=rng;self.log=[]
    def __call__(self,seq,stop):
        old=seq[:];n=len(seq)
        if self.style=='burst':
            k=stop-1
            a=self.rng.randrange(n-k+1)
            for i in range(a,a+k):seq[i]^=1
        elif self.style=='bsc':
            for i in range(n):
                if self.rng.random()<.01:seq[i]^=1
        elif self.style=='erase':seq=[0]*n
        self.log.append([n,stop,sum(x!=y for x,y in zip(seq,old))])
        return seq
