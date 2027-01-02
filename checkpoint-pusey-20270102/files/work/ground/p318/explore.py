import sys, math, random, time; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q
J,st=Q.J4,[1,2,4,8,5]; B,X,K,ix,A,h,lam,T=Q.frame(J,st); I=np.array([[ix.get(x^m,0) for m in X] for x in X]); start=np.array([1. if x in st else 0. for x in X])
def depths(jm):
    """P[j]: parts of the meanings among the things of depth j; ln[j]: log of their number"""
    al=start.copy(); new=start.copy(); L=0.; P=[new/new.sum()]; ln=[math.log(5)]
    for k in range(1,jm+1):
        old=al-new; f=lambda v:np.array([2*(v[x]*v[y]).sum() for x,y in T]); nw=f(al)-f(old); P.append(nw/nw.sum()); ln.append(math.log(nw.sum())+2*L); al=nw+(al*math.exp(-L) if L<300 else 0); new=nw; z=al.sum(); al=al/z; new=new/z; L=2*L+math.log(z)
    return P,ln
P,ln=depths(30)
def mean_past(ns,J0=8):
    """average number of distinct things of each depth and meaning behind a thing of depth n; both makers taken from depth n-1"""
    hit=[None]*(J0+1); out={}
    for k in range(1,max(ns)+1):
        q=P[min(k-1,30)]; w=np.array([[q[a]*q[I[y][a]]*A[y][a] for a in range(K)] for y in range(K)]); s=w.sum(1,keepdims=True); w=np.where(s>0,w/np.where(s>0,s,1),0)
        for j in range(min(k-1,J0)+1):
            H=np.diag([math.exp(-ln[j])/P[j][m] if P[j][m]>0 else 0. for m in range(K)]) if k-1==j else hit[j]
            H2=np.array([H[I[y]] for y in range(K)]); hit[j]=np.array([(w[y][:,None]*(H+H2[y]-H*H2[y])).sum(0) for y in range(K)])
        if k in ns:
            q=P[min(k,30)]; tot=np.zeros(K); lev=[]
            for j in range(k):
                n=math.exp(ln[j])*P[j]*(q[:,None]*hit[j]).sum(0) if j<=J0 else 2.**(k-j)*P[min(j,30)]; tot+=n; lev.append(float('%.3g'%n.sum()))
            out[k]=('%.3g'%tot.sum(),round(float(tot.min()/tot.sum()*15),3),round(float(tot.max()/tot.sum()*15),3),lev[:8])
    return out
for k,v in mean_past([1,2,3,4,6,8,10,14,20,30,50,100,200,400]).items(): print('depth',k,': things behind, on average',v[0],'; share of a meaning times 15, lowest',v[1],'highest',v[2],'; of depth 0, 1, 2, ...:',v[3])
# --- by size: how many start things went in, counted with repeats
def sizes(smax):
    W=np.zeros((smax+1,K)); W[1]=start; lg=np.zeros(smax+1); r=None
    # scaled so that the numbers stay near 1: W[s] holds count * rho^s
    rho=0.1; W[1]*=rho
    for s in range(2,smax+1):
        a=W[1:s]; b=W[s-1:0:-1]; W[s]=np.array([(a[:,x]*b[:,y]).sum()+(a[:,y]*b[:,x]).sum() for x,y in ()]) if False else np.array([2*sum(float(a[:,x]@b[:,y]) for x,y in zip(*T[m]))/1. for m in range(K)])/1.
    return W,rho
W,rho=sizes(600); tot=W.sum(1); g=tot[600]/tot[599]; print('by size: growth',round(g/rho,4)); 
for s in (1,2,3,4,5,10,50,51,200,599,600): print('   size',s,'share times 15',{x:round(float(W[s][i]/tot[s]*15),2) for i,x in enumerate(X)})
