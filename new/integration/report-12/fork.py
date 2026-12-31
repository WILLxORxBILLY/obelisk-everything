"""Uniform rejection of the three-arm tree (1,1,11). Exact Bernstein basis, interval matrix checks."""
import math,json
from pathlib import Path
from flint import arb,arb_mat,ctx
import numpy as np
ctx.prec=156
def shape(name):
    if name=='fork14':return [0,0,0]+list(range(3,13))
    if name=='dualshort':return [0,1,2,3,4,5,0,0]
    if name=='dualside':return [0,1,2,0,4,5,0]
    d=int(name[4:])
    return list(range(d))+[0,0,d,d]
def pencil(t,x,name,mid):
    par=shape(name)
    m=len(par)+1
    side=[1]
    for a in par:side.append(-side[a])
    edges=[(a,b) if side[a]>0 else (b,a) for b,a in enumerate(par,1)]
    l=m-1;n=2*l+m
    x=iter(x)
    K=[[arb(0) for j in range(n)] for i in range(n)]
    def prod(v,w,a):
        for i,c in v:
            for j,d in w:
                r=a*c*d
                K[i][j]+=r;K[j][i]+=r
    F=[[(i,1)] for i in range(l)]
    Z=[[(i+l,1)] for i in range(l)]
    W=[[(i+2*l,1)] for i in range(m)]
    V=[[F[i]+[(i+l,t*s)] for i in range(l)] for s in (1,-1)]
    for i in range(l):
        a=next(x)/2
        prod(Z[i],Z[i],a);prod(F[i],F[i],-a)
    for i in range(m):
        L=[e for e,p in enumerate(edges) if i in p]
        u0=len(L)-1+arb(".636")
        u=(u0+arb(".11")*t*mid)/(u0+arb(".11")*mid**2).sqrt()
        if name=="dualshort":u=(len(L)-1+arb(".652")).sqrt()
        s=sum([V[int(side[i]<0)][j] for j in L],[])
        z=sum([Z[j] for j in L],[])
        b=next(x)
        prod(s,s,u*b/2);prod(W[i],W[i],u*b/2)
        prod(z,W[i],side[i]*(1+t*t)*b)
    for i in range(l):
        for j in range(i):
            for p in range(2):
                if edges[i][p]!=edges[j][p]:prod(V[p][i],V[p][j],next(x))
    for i in range(m):
        for j in range(i):
            if side[i]==side[j]:prod(W[i],W[j],next(x))
    for i in range(m):
        p=int(side[i]==1)
        for j in range(l):
            if edges[j][p]!=i:prod(W[i],V[p][j],t*next(x))
    assert next(x,None) is None
    return arb_mat(K)
def definite(H):
    # Invertibility of the congruence follows from strict positive definiteness of its output.
    A=np.array([[float(x) for x in row] for row in H.tolist()])
    if np.linalg.eigvalsh(A)[0]<=0:return False
    Z=arb_mat(np.linalg.eigh(A)[1].tolist())
    M=(Z.transpose()*H*Z).tolist()
    return all(2*row[i]>sum(abs(x) for x in row) for i,row in enumerate(M))
def check(name):
    X=np.array([[arb(y)/10**10 for y in row] for row in json.loads(Path('certificates/'+name+'.json').read_text())])
    # u is replaced by its affine tangent, a global lower bound since u(t)=sqrt(c+.11 t^2).
    step=288//(len(X)-1)
    assert step*(len(X)-1)==288 and len(X)>=6
    degree=8
    J=arb_mat([[math.comb(degree,j)*arb(i)**j*arb(degree-i)**(degree-j)/degree**degree for j in range(degree+1)] for i in range(degree+1)]).inv()
    done=0
    def segment(start,end,idx,depth=0):
        nonlocal done
        assert depth<10
        tmid=(start+end)/2000
        samples=[];weights=[]
        for j in range(degree+1):
            p=(start*(degree-j)+end*j)/degree
            v=arb(0)
            for i in idx:
                a=arb(1)
                for k in idx:
                    if k!=i:a*=(p-1-step*k)/(step*(i-k))
                v=v+X[i]*a
            weights.append(list(v[:2*len(shape(name))+1]))
            samples.append(pencil(p/1000,v,name,mid=tmid))
        assert all(t>0 for t in (J*arb_mat(weights)).entries())
        for coeff in J.tolist():
            H=samples[0]*coeff[0]
            for j in range(1,degree+1):H+=samples[j]*coeff[j]
            if not definite(H):
                segment(start,(start+end)/2,idx,depth+1)
                segment((start+end)/2,end,idx,depth+1)
                return
        done+=1
    for i in range(len(X)-1):
        s=max(0,min(len(X)-6,i-2))
        segment(arb(0 if i==0 else 1+step*i),arb(1+step*(i+1)),range(s,s+6))
    print(name,'interval 0 to 289/1000,',done,'segments,',9*done,'strict Bernstein matrices of order',3*len(shape(name))+1)
if __name__=='__main__':
    for name in ['dual'+str(i) for i in range(1,10)]+['dualside','dualshort','fork14']:
        check(name)
