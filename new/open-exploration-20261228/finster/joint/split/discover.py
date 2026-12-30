"""Find rational dual witnesses. SciPy results serve only to propose candidates for replay.py."""
import math
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
from fractions import Fraction as F

def cap(A): return min(.575*(A-1),2.45+.125*A)

def search(a,b,lo=0,hi=1,n=80):
    left,right=float(a),float(b)
    c=6+4*n
    C=[0,0,0,0,0,-1]+[0]*(4*n)
    data=[];ii=[];jj=[];bb=[]
    def row(co,rhs=0):
        for j,v in co:
            ii.append(len(bb));jj.append(j);data.append(v)
        bb.append(rhs)
    xmin=0
    xmax=math.ceil(math.sqrt(2*(right+1-float(lo)*cap(right)))*10000)/10000
    for A,j in [(left,3),(right,4)]:
        for ss in (lo,hi):
            s=cap(A)*float(ss)
            row([(0,-.4*(A+1-s)),(1,-.6*s),(2,-.448*s),(j,-1),(5,1)],-.94)
        U=cap(A)*float(hi)
        for i in range(n):
            l=xmax*i/n;u=xmax*(i+1)/n
            for x,y in [(l,l*l),((l+u)/2,l*u),(u,u*u)]:
                for w,d in [(0,0),(U,0),(U,U)]:
                    B=2*w-1.415*d;H=1+2*x+y
                    fs=[.14*H,.36*H-.22*A+.36*B,.57*(1+y)+.86*x-.43*A+B/2,1+y-.86*A+2*w]
                    row([(0,y),(1,w),(2,d),(j,1),(5,1)]+[(6+i*4+k,-f) for k,f in enumerate(fs)])
    eq=coo_matrix((np.ones(4*n),(np.arange(4*n)//4,np.arange(4*n)+6)),(n,c))
    L=linprog(C,coo_matrix((data,(ii,jj)),(len(bb),c)),np.array(bb),eq,np.ones(n),bounds=[(-5,5),(-5,5),(-5,0),(-20,20),(-20,20),(-1,1)]+[(0,1)]*(4*n))
    if not L.success or -L.fun<.000001:return None
    D=10**8
    coeff=np.rint(L.x[:5]*D).astype(int).tolist()
    mix=np.rint(np.maximum(L.x[6:],0)*D).astype(int).reshape(n,4)
    for v in mix:v[np.argmax(v)]+=D-sum(v)
    return [D,coeff,round(xmax*10000),mix.tolist(),round(-L.fun,7)]

if __name__=='__main__':
    import json
    def solve(a,b,lo,hi,depth=0):
        result=search(a,b,lo,hi,48)
        if not result and depth>3:
            result=search(a,b,lo,hi,128)
        if result:
            print('OK',float(a),float(b),float(lo),float(hi),result[-1],flush=True)
            return [str(a),str(b),str(lo),str(hi),result[:-1]]
        print('split',float(a),float(b),float(lo),float(hi),flush=True)
        assert depth<12
        if depth%3==2:
            m=(lo+hi)/2
            return ['s',str(m),solve(a,b,lo,m,depth+1),solve(a,b,m,hi,depth+1)]
        m=(a+b)/2
        return ['A',str(m),solve(a,m,lo,hi,depth+1),solve(m,b,lo,hi,depth+1)]
    m=F(121,18)
    obj=["A",str(m),solve(F(7,5),m,F(0),F(1)),solve(m,F(18),F(0),F(1))]
    open('joint.json','w').write(json.dumps(obj,separators=(',',':'))+'\n')
