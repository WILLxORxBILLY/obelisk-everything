"""Polynomial contact equations for the five-hub path. Indices start at zero."""
def incidence(k=5,r=3,parents=None,extra=()):
    if parents is None:parents=list(range(k-1))
    edges=[(a,b) for b,a in enumerate(parents,1)]
    color=[0]
    for a in parents:color.append(1-color[a])
    for i in range(k):
        n=r+extra.count(i)-sum(i in p for p in edges)
        if n<0:raise ValueError('not a degree-r template')
        for j in range(n):
            edges.append((i,len(color)))
            color.append(1-color[i])
    length=len(edges)
    def side(t):
        u=[];h=[]
        for v,c in enumerate(color):
            if c!=t:continue
            loc=[i for i,p in enumerate(edges) if v in p]
            for i in (loc[:-1] if v<k else loc):
                u.append([int(j==i)-int(v<k and j==loc[-1]) for j in range(length)])
                h.append(v)
        return list(map(list,zip(*u))),h
    return edges,side(0),side(1)
import os
kind=os.environ.get("OB_PATH","eleven")
if kind=="twelve":edges,(R,h),(T,g)=incidence(extra=(2,))
elif kind=="fork":edges,(R,h),(T,g)=incidence(parents=[0,0,0,1],extra=(0,))
elif kind=="star":edges,(R,h),(T,g)=incidence(parents=[0,0,0,0],extra=(0,))
else:edges,(R,h),(T,g)=incidence()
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
