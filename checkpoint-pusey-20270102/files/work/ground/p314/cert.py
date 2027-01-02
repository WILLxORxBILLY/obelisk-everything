import sys, math, time; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q
from explore import line
def near(s,n0,F,T0,g):
    """as LineScan, but things take turns in groups of up to g, and only between groups is the count exact"""
    B,X,K,ix,A,h,lam,T=F; M0=len(s); c=np.bincount(s[:n0],minlength=256)[X].astype(np.int64); assert T0+int(c@A.astype(np.int64)@c)==M0; grid=[n0]
    while grid[-1]<M0: grid.append(min(M0,grid[-1]+max(1,grid[-1]//6000)))
    Cs=[c]
    for a,b in zip(grid,grid[1:]): c=c+np.bincount(s[a:b],minlength=256)[X]; Cs.append(c)
    G=np.array(grid,dtype=float); p=np.array(Cs).T/G; r2=math.sqrt(2); u=r2*np.append(np.diff(G),0)/G; size=G.copy(); En=Q.enough(K,h,lam); out=[]
    for j in range(14):
        d=np.sqrt(((p-1/K)**2).sum(0)); W=float((d+u).max()); out.append(round(W,4))
        if En and W*(1+1e-9)+En[3]*g/size.min()<=En[0]: return j,out
        H=np.array([2*(p[x]*p[y]).sum(0) for x,y in T]); S=H.sum(0); q=H/S; sg=A@p; sb=sg-sg.mean(0); row=(A@np.abs(p-1/K)).max(0); dF=(2*(lam/K+row)+math.sqrt(h)*u)*u; dS=(2*np.sqrt((sb*sb).sum(0))+lam*u)*u; Sl=S-dS
        if (Sl<=0).any(): return None,out
        u=((dF+np.sqrt((q*q).sum(0))*dS)/Sl+r2*(2*g*(size+g)+T0)/(Sl*size*size))*(1+1e-9)+1e-13; size=np.minimum(Sl*size*size,1e150); p=q
    return None,out
for nm,J,st,_ in Q.STARTS[1:]:
    t=time.time(); s,sg,made,F,Gr=line(J,st,12000); g=int(max(np.diff(sg))); print(nm,len(Gr),'group',g,'turns',sg[-1],'things',len(s),near(s,sg[-1],F,len(st),g),round(time.time()-t,1),flush=True)
