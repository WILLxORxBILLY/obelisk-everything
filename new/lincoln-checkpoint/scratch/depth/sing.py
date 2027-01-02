# my own code: the 36-meaning family, one very unequal whole-number start. Critical point by Newton at 50 digits; signs of K(v).
import pickle, numpy as np, mpmath as mp, sys
mp.mp.dps=50
D='/tmp/claude-0/s/717049487620/scratchpad/audit11/'; sys.path.insert(0,D)
from lib import FAMS                                        # only for the auditor's order of the 36 members
S=[int(s) for s in FAMS['quad36'].S]; n=len(S); ix={s:i for i,s in enumerate(S)}; adj=FAMS['quad36'].adj
f,r,_,l=pickle.load(open(D+'best_quad36_1.pkl','rb')); x1=np.maximum(r[4],1e-13); x1=x1/x1.max()
# rebuild otherness myself from "u other to w iff u+w is again a member and the pair is counted", and test its rules
A=[[int(adj[i,j]) for j in range(n)] for i in range(n)]
ok=all(A[i][j]==A[j][i] for i in range(n) for j in range(n)) and all((S[i]^S[j]) in ix for i in range(n) for j in range(n) if A[i][j])
add=all((A[i][j]^A[i][k])==A[i][ix[S[j]^S[k]]] for i in range(n) for j in range(n) for k in range(n) if A[j][k])
print('rules of the family hold (symmetric, closed, adds up):',ok,add,'| members',n)
W=[[(j,ix[S[i]^S[j]]) for j in range(n) if A[i][j]] for i in range(n)]
def Kn(y): M=np.zeros((n,n)); [M.__setitem__((i,j),y[k]) for i in range(n) for j,k in W[i]]; return M
def Kmp(y):
    M=mp.zeros(n,n)
    for i in range(n):
        for j,k in W[i]: M[i,j]=y[k]
    return M
def crit_float(x):
    def sol(z):
        a=np.zeros(n)
        for _ in range(300):
            K=Kn(a)
            if np.linalg.eigvalsh(2*K)[-1]>=1-1e-13: return None
            d=np.linalg.solve(np.eye(n)-2*K,z*x+K@a-a); a=a+d
            if abs(d).max()<1e-15: return a
        return a
    lo,hi=0,1/x.max()
    for _ in range(50):
        m=(lo+hi)/2
        if sol(m) is None: hi=m
        else: lo=m
    a=sol(lo); e,V=np.linalg.eigh(2*Kn(a)); v=abs(V[:,-1]); return lo,a,v/v.sum()
def refine(x,st):
    z,a,v=st; X=[mp.mpf(int(t)) for t in x]; X=[t/max(X) for t in X]; z=mp.mpf(z); a=[mp.mpf(t) for t in a]; v=[mp.mpf(t) for t in v]
    for it in range(14):
        Ka,Kv=Kmp(a),Kmp(v); av,vv=mp.matrix(a),mp.matrix(v); F1=Ka*av; F2=Ka*vv; J=mp.zeros(2*n+1,2*n+1); R=mp.zeros(2*n+1,1)
        for i in range(n):
            R[i]=-(a[i]-z*X[i]-F1[i]); R[n+i]=-(2*F2[i]-v[i]); J[i,2*n]=-X[i]; J[2*n,n+i]=1
            for j in range(n): J[i,j]=(i==j)-2*Ka[i,j]; J[n+i,j]=2*Kv[i,j]; J[n+i,n+j]=2*Ka[i,j]-(i==j)
        R[2*n]=1-sum(v); d=mp.lu_solve(J,R); a=[a[i]+d[i] for i in range(n)]; v=[v[i]+d[n+i] for i in range(n)]; z+=d[2*n]
        if max(abs(d[i]) for i in range(2*n+1))<mp.mpf(10)**-42: break
    return z,a,v,it
t=float(sys.argv[1]); xi=[max(1,int(round(float(u)**(1-t)*10**9))) for u in x1] if t<1 else [1]*n
z,a,v,it=refine(xi,crit_float(np.array(xi,float)/max(xi)))
E,_=mp.eigsy(2*Kmp(a)); top=max(E[i] for i in range(n)); G,_=mp.eigsy(Kmp(v)); ev=sorted(G[i] for i in range(n))
print('start: largest',max(xi),'smallest',min(xi),'| steps',it,'| all A>0',min(a)>0,'all v>0',min(v)>0,'| top of 2K(A)-1:',mp.nstr(top-1,3),'| negatives of K(v):',sum(e<0 for e in ev),'| closest to 0:',mp.nstr(min(ev,key=abs),5))
