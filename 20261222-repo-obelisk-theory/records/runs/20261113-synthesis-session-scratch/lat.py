from fractions import Fraction as F
import math
def pD(i): return F(2*(i+1),2*i+1)
def qD(i): return F(2*(i+1),2*i+3)
def places(n,imax):
    return [(i,j) for i in range(imax) for j in range(n) if j<=i]
def coneA(x): return F(1,2) if x[0]==x[1] else F(1)
def rates(n,imax,wlink=None,wplace=None):
    P=set(places(n,imax)); K={}
    for (i,j) in P:
        out={}
        if (i+1,j) in P: out[(i+1,j)]=pD(i)*(wlink(i) if wlink else 1)
        if (i-1,j) in P: out[(i-1,j)]=qD(i-1)*(wlink(i-1) if wlink else 1)
        if (i,j+1) in P: out[(i,j+1)]=F(1)
        if (i,j-1) in P: out[(i,j-1)]=F(1)
        for y in out:
            out[y]=out[y]/coneA((i,j))*(wplace((i,j)) if wplace else 1)
        K[(i,j)]=out
    return K
def d(x,n): return F(x[0]-x[1],n)
def count(x,n): return coneA(x)*(x[0]+F(1,2))/n**3
