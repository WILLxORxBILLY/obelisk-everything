"""other counts that can be read off a thing. F(i,j): the count of [u, v] from those of its makers"""
import sys, math; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q, BehindScan as H
nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1])
def classes(F,top):
    """logs of the numbers of things by count and meaning"""
    L=np.full((top+1,K),-np.inf); L[1]=np.where(start>0,0.,-np.inf); prs=[[] for _ in range(top+1)]
    for i in range(1,top+1):
        for j in range(1,top+1):
            n=F(i,j)
            if n<=top: assert n>max(i,j); prs[n].append((i,j))
    for n in range(2,top+1):
        if not prs[n]: continue
        a=np.array(prs[n]); M=L[a[:,0]].max(1)+L[a[:,1]].max(1); ok=np.isfinite(M)
        if not ok.any(): continue
        a=a[ok]; big=M[ok].max(); acc=np.zeros(K)
        for m in range(K):
            x,y=T[m]; z=np.concatenate([L[a[:,0]][:,x]+L[a[:,1]][:,y],L[a[:,0]][:,y]+L[a[:,1]][:,x]],1)-big; acc[m]=np.exp(np.clip(z,-700,50)).sum()
        L[n]=np.where(acc>0,np.log(np.maximum(acc,1e-300))+big,-np.inf)
    return L,prs
def past(L,prs,n):
    """expected number of places held by things of each count and meaning in a thing of count n, from above; then each thing once"""
    top=np.exp(L[n]-L[n].max()); v=np.zeros((n+1,K)); v[n]=top/top.sum(); bal=0.; 
    for c in range(n,1,-1):
        if v[c].sum()<1e-12 or not prs[c]: continue
        a=np.array(prs[c]); Li=L[a[:,0]]; Lj=L[a[:,1]]
        for m in range(K):
            if v[c][m]<1e-12: continue
            z=np.where(A[m]>0,Li+Lj[:,I[m]],-np.inf)-L[c][m]; p=np.exp(np.clip(z,-700,1)); p=np.where(np.isfinite(z),p,0.); w=v[c][m]*p
            np.add.at(v,a[:,0],w); 
            for q in range(K):
                if A[m][q]: np.add.at(v[:,I[m][q]],a[:,1],w[:,q])
            if c==n: bal+=float((w.sum(1)*np.minimum(a[:,0],a[:,1])/np.maximum(a[:,0],a[:,1])).sum())
    t=np.zeros(K)
    for c in range(1,n+1):
        for m in range(K):
            if np.isfinite(L[c][m]) and v[c][m]>0: N=L[c][m]; r=v[c][m]; t[m]+= r if N>30+math.log(r) else math.exp(N)*(1-math.exp(-r/math.exp(N)))
    return t,bal,v.sum()
for name,F,ns in (('depth: max + 1',lambda i,j:max(i,j)+1,(5,8,12,20,40)),('max + min/4 + 1',lambda i,j:max(i,j)+min(i,j)//4+1,(10,20,40,80)),('max + min/2 + 1',lambda i,j:max(i,j)+min(i,j)//2+1,(10,20,40,80)),('max + 3 min/4 + 1',lambda i,j:max(i,j)+3*min(i,j)//4+1,(10,20,40,80,120)),('size: max + min',lambda i,j:i+j,(10,20,40,80,120)),('max + 2 min',lambda i,j:max(i,j)+2*min(i,j),(10,20,40,80,120))):
    L,prs=classes(F,max(ns)); o=[]
    for n in ns:
        if not np.isfinite(L[n]).any(): continue
        t,b,places=past(L,prs,n); o.append((n,'log10 of the class %.1f'%(L[n].max()/math.log(10)),'places %.3g'%places,'smaller maker over larger',round(b,2),'lowest, highest share',round(float(t.min()/t.sum()*K),3),round(float(t.max()/t.sum()*K),3)))
    print(name); [print('    ',*x) for x in o]
