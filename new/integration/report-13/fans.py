"""Checks for all degrees. Data in units of 10^-11. See Chapter 02."""
import math,json
from pathlib import Path
from flint import arb,arb_mat,ctx
import numpy as np
ctx.prec=156
def shape(name):
    par=[]
    for a in name:
        par.extend([0]+list(range(len(par)+1,len(par)+int(a))))
    return par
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
        u0=len(L)-1-int(i==0)+arb(".9015")
        u=(u0+arb(".034")*t*mid)/(u0+arb(".034")*mid**2).sqrt()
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
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'report-12'))
from fork import definite

def primal(t,row,name,start,end):
    par=shape(name)
    l=len(par);m=l+1
    sides=[1]
    for i in par:sides.append(-sides[i])
    adjacent=[(i,j) for j,i in enumerate(par,1)]
    Q,J,d=[np.array(a,dtype=object) for a in row]
    A=np.diag(d)
    for i in range(l):
        for j in range(i+1,l):
            mult=sum(sides[h] for h in adjacent[i] if h in adjacent[j])
            if mult==0:J[j,i]=-J[i,j]
            A[i,j]=A[j,i]=t*t*(-Q[i,j]+mult*(J[i,j]+J[j,i]))
    for i in range(m):
        for j in range(i):
            if sides[i]==sides[j]:Q[l+i,l+j]=Q[l+j,l+i]=0
    V=np.hstack([J,Q[:l,l:]*np.array(sides)])
    H=np.block([[A,t*V],[t*V.T,Q]])
    val=[d[i]-Q[i,i] for i in range(l)]
    for i in range(m):
        ix=[j for j in range(l) if i in adjacent[j]]
        D=sum(A[j,k]+t*t*(sides[i]*(J[j,k]+J[k,j])+Q[j,k]) for j in ix for k in ix)
        f=len(ix)-1-int(i==0)
        if name=='22':
            z=lambda u:(arb('.9015')+f+arb('.034')*u*u).sqrt()
            u=(z(start)*(end-t)+z(end)*(t-start))/(end-start)
        else:u=(arb('.88' if name=='221' else '.831')+f).sqrt()
        val.append(2*(1+t*t)*sum(Q[j,l+i] for j in ix)-u*(D+Q[l+i,l+i]))
    return arb_mat(H.tolist()),val

def check(name):
    par=shape(name)
    l=len(par);m=l+1
    raw=json.loads(Path('certificates/fan'+name+'.json').read_text())
    assert len(raw)==35
    dual=name=='211'
    shapes=[np.shape(a) for a in raw[0]]
    for row in raw:
        assert [np.shape(a) for a in row]==shapes
        if not dual:assert np.array_equal(np.array(row[0]).T,row[0])
    X=[arb_mat([[arb(int(x))/10**11 for x in np.array(a).flatten()] for a in col]) for col in zip(*raw)]
    # Lagrange interpolation at four consecutive data knots.
    degree=6
    B=arb_mat([[math.comb(degree,j)*arb(i)**j*arb(degree-i)**(degree-j)/degree**degree for j in range(degree+1)] for i in range(degree+1)]).inv()
    for i in range(34):
        start=arb(0 if i==0 else 1+10*i);end=arb(11+10*i)
        s=max(0,min(31,i-1));idx=range(s,s+4)
        tests=[];mats=[]
        for j in range(degree+1):
            p=(start*(degree-j)+end*j)/degree
            weights=[arb(0)]*35
            for a in idx:
                v=arb(1)
                for b in idx:
                    if a!=b:v*=(p-1-10*b)/(10*(a-b))
                weights[a]=v
            row=[np.array((arb_mat([weights])*x).entries()).reshape(k) for x,k in zip(X,shapes)]
            if dual:
                H=pencil(p/1000,row[0],name,(start+end)/2000)
                val=list(row[0][:l+m])
            else:H,val=primal(p/1000,row,name,start/1000,end/1000)
            tests.append(val);mats.append(H)
        assert all(z>0 for z in (B*arb_mat(tests)).entries())
        for c in B.tolist():
            H=mats[0]*c[0]
            for j in range(1,degree+1):H+=mats[j]*c[j]
            assert definite(H),(name,i)
    print(name,'dual' if dual else 'primal','238 strict Bernstein matrices of order',3*m-2,'on [0,341/1000]')

if __name__=='__main__':
    for name in ['22','211','221','222']:check(name)
