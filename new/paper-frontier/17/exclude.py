from palettes import *
from functools import cache
def exclude(r,rows):
 global R,N,Z
 R=rows
 N=4*(r-12)
 Z=[(-1,-1)]+[(i,j) for i in range(r) for j in range(i+1)]
 m=sum(1<<k for k,(i,j) in enumerate(Z)if j>=12)
 from vectors import upper
 P=upper((v & ~m)|((v&m)<<len(Z))for v in R)
 R=[v for i,v in P.items()if i<len(Z)]+[(v>>len(Z))^(v&~(-1<<len(Z)))for i,v in P.items()if i>=len(Z)]
 R=[list(bits(v))for v in R]
 cases=list(tries())
 assert len(cases)==124
 for ell in range(16):
    if dot(ell&3,ell>>2):continue
    hist=collections.Counter()
    for j,p in enumerate(cases):
        heights=[]
        assert reduce(p,ell,heights) is None,(ell,j)
        hist[max(heights,default=-1)+1]+=1
    print("refinement",ell,"case counts by split depth",dict(sorted(hist.items())),flush=True)
def reduce(p,ell,heights):
 U=[(v>>k)&1 for A in (BB,HH)for a,b in C(A[1:],2)for v in [p[a^b]]for k in range(4)]
 V=U+[1<<(i+1)for i in range(N)]
 def rec(V,n,depth=0):
    @cache
    def mul(a,b):
        z=0
        for i in bits(a):
            for j in bits(b):
                l,h=sorted([i,j])
                z^=1<<(h if l==0 or l==h else n+((h-2)*(h-1)//2)+l)
        return z
    @cache
    def val(k):
        if k==0:return 1
        i,j=Z[k];i*=4;j*=4
        if i==j:return mul(V[i],V[i+2])^mul(V[i+1],V[i+3])^parity(V[i+t]for t in bits(ell))
        return parity(mul(V[i+t],V[j+(t^2)])for t in range(4))
    w={}
    for l in R:
        t=parity(val(i)for i in l)
        while t and (j:=t.bit_length()-1)in w:t^=w[j]
        if t==1:return
        if t:w[j]=t
    A,d=gaussian([v for j,v in w.items()if j<=n],n)
    Y=[parity(A[i]for i in bits(v))for v in V]
    if d<n:return rec(Y,d,depth)
    if not n:return V
    ww=sorted(w.values())
    P=[(j,i) for i in range(1,n+1)for j in range(1,i)]
    def score(i):
        M=sum(1<<(n+j+1)for j,e in enumerate(P)if i in e)
        g=[(t&~M)for t in ww]
        a=gaussian2(g+[1<<i])
        b=gaussian2([v^parity(1<<(P[j-n-1][0]^P[j-n-1][1]^i)for j in bits(t&M))for v,t in zip(g,ww)]+[1+(1<<i)])
        return min(a,b),max(a,b),i
    def gaussian2(G):
        w={}
        for t in G:
            while t and (j:=t.bit_length()-1)in w:t^=w[j]
            if t==1:return n
            if t:w[j]=t
        return sum(j<=n for j in w)
    h,g,i=max(score(i)for i in range(1,n+1))
    heights.append(depth)
    V=[v^(((v>>i)^(v>>1))&1)*((1<<i)^2)for v in V]
    for a in (0,1):
        u=rec([(v>>1&~1)^((v^(a*(v>>1)))&1)for v in V],d-1,depth+1)
        if u:return u
 return rec(V,N)
