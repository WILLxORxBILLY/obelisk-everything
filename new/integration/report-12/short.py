"""Interpolating primal certificates for short paths of arbitrary hub degree >=4."""
import math,json
from pathlib import Path
import numpy as np
from flint import arb,arb_mat,ctx
from fork import definite
ctx.prec=155
def matrix(m,t,row):
    l=m-1
    Q,J,d=row
    A=np.diag(d)
    for i in range(l):
        for j in range(i+1,l):
            A[i,j]=A[j,i]=t*t*(-Q[i,j]+((-1)**j*(J[i,j]+J[j,i]) if j==i+1 else 0))
    V=np.hstack([J,Q[:l,l:]*np.array([(-1)**i for i in range(m)])])
    H=np.block([[A,t*V],[t*V.T,Q]])
    val=[d[i]-Q[i,i] for i in range(l)]
    for i in range(m):
        ix=range(max(0,i-1),min(l,i+1))
        D=sum(A[j,k]+t*t*((-1)**i*(J[j,k]+J[k,j])+Q[j,k]) for j in ix for k in ix)
        u=(arb('.667' if m==10 else '.652')+len(ix)-1).sqrt()
        val.append(2*(1+t*t)*sum(Q[j,l+i] for j in ix)-u*(D+Q[l+i,l+i]))
    return arb_mat(H.tolist()),val
def run(m,width=4):
    raw=json.loads(Path(f'certificates/path{m}.json').read_text())
    l=m-1
    def vec(a):
        Q,J,d=[np.array(V,dtype=object) for V in a[2:]]
        assert np.array_equal(Q,Q.T)
        for i in range(l):
            for j in range(i+2,l):J[j,i]=-J[i,j]
        for i in range(m):
            for j in range(i+2,m,2):Q[l+i,l+j]=Q[l+j,l+i]=0
        return [[arb(int(v))/10**10 for v in M.flatten()] for M in [Q,J,d]]
    data=[vec(a) for a in raw]
    arrays=[arb_mat(list(k)) for k in zip(*data)]
    ts=[a[0] for a in raw]
    deg=width+1
    J=arb_mat([[math.comb(deg,j)*arb(i)**j*arb(deg-i)**(deg-j)/deg**deg for j in range(deg+1)] for i in range(deg+1)]).inv()
    count=0
    def segment(start,end,idx,depth=0):
        assert depth<=6,(m,start,end)
        nonlocal count
        blocks=[];values=[]
        for j in range(deg+1):
            p=(start*(deg-j)+end*j)/deg
            coeff=[arb(0)]*len(raw)
            for i in idx:
                a=arb(1)
                for k in idx:
                    if k!=i:a*=(p-ts[k])/(ts[i]-ts[k])
                coeff[i]=a
            u=arb_mat([coeff])
            row=[np.array((u*A).entries()).reshape(shape) for A,shape in zip(arrays,[(m+l,m+l),(l,l),(l,)])]
            H,v=matrix(m,p/1000,row)
            blocks.append(H);values.append(v)
        ok=all(z>0 for z in (J*arb_mat(values)).entries())
        if ok:
            for c in J.tolist():
                H=blocks[0]*c[0]
                for j in range(1,deg+1):H+=blocks[j]*c[j]
                if not definite(H):ok=False;break
        if not ok:
            segment(start,(start+end)/2,idx,depth+1)
            segment((start+end)/2,end,idx,depth+1)
            return
        count+=1
    assert ts[-1]>=289 and all(x<y for x,y in zip(ts,ts[1:]))
    for i in range(len(ts)-1):
        j=min(len(ts)-width,max(0,i+1-width//2))
        segment(arb(0 if i==0 else ts[i]),arb(ts[i+1]),range(j,j+width))
    print('Path',m,'through',ts[-1],'/1000;',count*(deg+1),'strict Bernstein matrices and edge tests')
if __name__=='__main__':
    run(10);run(15)
