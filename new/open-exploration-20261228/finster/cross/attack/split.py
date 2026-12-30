"""Explicit all-spectra test, tensor Bernstein with recursive radial subdivision."""
import numpy as np
from math import comb
from flint import fmpz_mpoly_ctx
from pathlib import Path
ctx=fmpz_mpoly_ctx.get(['x','y','u'])
x,y,u=ctx.gens()
K=[124,124,123,121,118,111,98,74,61,44,30,22,20]

def mark(i,x):
    b=100*(1+x)
    a=7*(i*(1+x)+x)
    return b*b-2*a*b-a*a,b*b+2*a*b-a*a,b*b+a*a,K[6+i]+K[7+i]*x

def boxes(i,j):
    t,q,d,k=mark(i,x)
    s,p,e,h=mark(j,y)
    P=t*s*(1+u)
    Q=q*p*(1+u)
    D=2*d*e
    Y=D*u
    E=D*(1+u)
    # 310000 times penalty, margin 1/1000
    base=(1+x)*(1+y)*(43400*Y**2-248000*P**2-310*E**2)-k*h*(31*Y**2-10*E**2)
    def B(c):return [0,66650*(c**2-Q**2),133300*(c**2-2*Q**2)]
    r=np.zeros((9,6,6,3),dtype=object)
    for g,z in enumerate(B(Y+P)):
        for v,w in enumerate(B(Y-P)):
            for key,value in (base+(1+x)*(1+y)*(z+w)).to_dict().items():
                r[(3*g+v,)+tuple(key)]=int(value)
    return r

def divide(r,ax):
    n=r.shape[ax]-1
    m=np.array([[comb(n-i,j-i)*2**(n-j) if j>=i else 0 for i in range(n+1)] for j in range(n+1)],dtype=object)
    for a in (m,m[::-1,::-1]):
        yield np.moveaxis(np.tensordot(a,r,axes=(1,ax)),0,ax)

def prove(A,path=''):
    val=A.min(axis=(1,2,3))
    if max(val)>=0:
        yield path,int(val.argmax())
        return
    if len(path)>27:raise ValueError(path)
    ax=[3,3,1,2,3][len(path)%5]
    for c,B in enumerate(divide(A,ax)):
        yield from prove(B,path+str(c))

if __name__=='__main__':
    rows=['i,j,path,branch']
    for i in range(-6,6):
        for j in range(i,6):
            for p,b in prove(boxes(i,j)):
                rows.append(f'{i},{j},{p},{b}')
    Path(__file__).with_name('split.csv').write_text('\n'.join(rows)+'\n')
    print('PASS all spectra, rank threshold 31/10, margin 1/1000, cells',len(rows)-1)
