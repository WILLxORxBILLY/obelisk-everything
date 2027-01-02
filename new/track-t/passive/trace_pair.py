"""Two independent implementations of TRACE (4) on its collision fixture."""
from functools import lru_cache, reduce
from operator import xor
from layers import apply, center
from transfer import path, div, divide, inverse, times, rem, mul, solve
from pathlib import Path
import json

here=Path(__file__).resolve().parent
def paired(p,n):
    h=n//p
    M=path(n//2)
    g=path(h//2)
    P=div(M,g)
    Z=mul(path(p//2),path(p//2))<<1
    H=div(g,path(h//p//2))
    size=H.bit_length()-1
    root=path(n//2-1)
    Q=inverse(root,P)
    def tr(f):
        # Sum F(x)/sqrt(x) on each Z-fiber.
        # Tr(1)=1 and all powers of exponent 1 to p-1 have trace zero.
        a=times(f,Q,P)
        z=0
        j=0
        while a:
            a,b=divide(a,Z)
            z|=(b%2)<<j
            j+=1
        return rem(z,H)
    J=center(n)
    f=times(root,times(g,inverse(g,P),M),M)
    R=times(Z,inverse(2,P),P)
    A,B=[],[]
    for j in range(size):
        k=times(f,R,P)
        # lift the weighted test too with zero values on lower layers
        k=times(k,times(g,inverse(g,P),M),M)
        assert tr(f)==tr(k)==1<<j
        A.append(tr(apply(J,f)))
        B.append(tr(apply(J,k)))
        f=times(f,Z,M)
    return A,B

# Primitive 81st root. ord_81(2)=54 so Phi_81 is irreducible.
mod=(1<<54)|(1<<27)|1
def prod(*xs):
    return reduce(lambda x,y:times(x,y,mod),xs,1)
@lru_cache(None)
def inv(z):
    assert z
    return inverse(z,mod)
def C(k):
    return rem(1<<(k%81),mod)^rem(1<<(-k%81),mod)
def val(poly,x):
    z=0
    for b in bin(poly)[2:]:
        z=prod(z,x)^int(b)
    return z

def symbol(A,B):
    nodes=[j for j in range(1,14) if j%3]
    for i in nodes:
        X=C(3*i)
        for b,mat in ((1,B),(2,A)):
            row=[]
            for j in nodes:
                Y=C(3*j)
                k=j*pow(i,-1,81)%81
                z=0
                if b==2:
                    # Order-three pole 1 has only one distinct inverse pair.
                    r=next(t for t in range(-26,27,2) if (t-2*k)%27==0)
                    for j0 in (i,i+27,i+54):
                        z^=prod(C(j0*r),inv(C(j0*27)),inv(C(j0)^1))
                for h in [9,27]:
                    D=81//h
                    r=next(t for t in range(1-D,D,2) if (t-2*k)%D==0)
                    T=reduce(xor,(C(i*u) for u in [r+b,r-b] if u%3==0),0)
                    T=prod(T,inv(C(i*D)))
                    for v in range(1,h//6+1):
                        if v%3==0:continue
                        u=C(v*(243//h))
                        z^=prod(T,Y,u,u if b==1 else 1,inv(X^u),inv(Y^u))
                row.append(z)
            powers=[1]*len(nodes)
            for col in mat:
                assert reduce(xor,map(prod,row,powers),0)==val(col,X),(i,b,col)
                powers=[prod(x,C(3*j)) for x,j in zip(powers,nodes)]

def fixture():
    A,B=paired(3,81)
    symbol(A,B)
    # matrices above act on tests, so transpose when finding weights
    def dual(M):
        return [(1<<i)^sum(((v>>i)&1)<<j for j,v in enumerate(M))
                for i in range(len(M))]
    a,b=dual(A),dual(B)
    w,=solve(a)
    assert not solve(b)
    assert apply(a,w)==0 and apply(b,w)
    data=dict(n=81,unweighted=A,weighted=B,weight=w,second=apply(b,w))
    print(data)
    (here/'trace_pair_data.json').write_text(json.dumps(data,indent=2)+'\n')
    # first three directions independent under a, fourth is the collision
    basis=[1,2,4,w]
    assert not solve([apply(a,v) for v in basis[:3]])
    cases=[apply(basis,i) for i in range(16)]
    def line(name,values):
        return 'read '+name+' = '+json.dumps(values)
    src=['model PairedTrace { case ['+','.join('u'+str(i) for i in range(16))+'] }',
         line('identity',list(range(16))),line('ordinary',[apply(a,x) for x in cases]),
         line('weighted',[apply(b,x) for x in cases]),
         'refute covers([ordinary],identity)','refute covers([ordinary],weighted)',
         'prove covers([weighted],identity)','prove covers([ordinary,weighted],identity)']
    (here/'trace_pair.obl').write_text('\n'.join(src)+'\n')
if __name__=='__main__':
    fixture()
