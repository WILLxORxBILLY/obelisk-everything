"""Report 12 contact system instantiated on two three-arm trees at r=3."""
from fans import shape
from five import incidence
import os
kind=os.environ.get("OB_PATH","fourteen")
par=shape({"fourteen":"221","sixteen":"222"}[kind])
edges,(R,h),(T,g)=incidence(len(par)+1,3,par,(0,))
if len(h)>len(g):R,h,T,g=T,g,R,h
a,b,n=len(h),len(g),len(edges)
off=[(i,j) for i in range(a) for j in range(i+1,a) if h[i]!=h[j]]
diag=[(i,j) for i in range(b) for j in range(i,b) if g[i]==g[j]]
length=1+n-1+len(off)+len(diag)-1+a*b
def evaluate(x,lib,export=False):
    ar=lib.array
    l=ar([1,*x[1:n]])
    d=x[0]
    S=ar(R);U=ar(T)
    P=d*((S.T*l)@S)
    for j,(s,t) in enumerate(off):P[s,t]=P[t,s]=x[n+j]
    M=(S.T*l)@U
    B=ar([[d*0 for _ in range(b)] for _ in range(b)])
    for (s,t),z in zip(diag,[1,*x[n+len(off):-a*b]]):
        B[s,t]=B[t,s]=z
    W=ar(x[-a*b:]).reshape(a,b)
    C=W@B
    A=C@W.T
    if export:return P,M,B,W,C,A
    H=M.T@W-d*((U.T*l)@U)
    match=S@C@U.T
    budgets=S@A@S.T+U@B@U.T
    return ar([*(P@W-M).flatten(),*(H[i,j] for i,j in diag),*(A[i,j] for i,j in off),
               *(2*match[i,i]-d*budgets[i,i] for i in range(1,n))])
