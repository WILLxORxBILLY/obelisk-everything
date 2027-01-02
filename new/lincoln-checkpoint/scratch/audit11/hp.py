# 50-digit check of the changed count on the 36-family, and of a truly singular start: two different starts with the same shares of very large items
from lib import *
import pickle,mpmath as mp,time
mp.mp.dps=50; F=FAMS['quad36']; n=F.n; tri=[[(F.ix[F.S[w]^F.S[u]],u) for u in range(n) if F.adj[w,u]] for w in range(n)]
def Kmul(y,z): return [mp.fsum(y[a]*z[u] for a,u in tri[w]) for w in range(n)]
def Kmat(y):
    M=mp.zeros(n,n)
    for w in range(n):
        for a,u in tri[w]: M[w,u]=y[a]
    return M
def crit(A):
    E,Q=mp.eigsy(2*Kmat(A)); lam=E[n-1]; A=[a/lam for a in A]; v=[abs(Q[i,n-1]) for i in range(n)]; s=mp.fsum(v); v=[x/s for x in v]
    M=Kmul(A,A); return A,[a-m for a,m in zip(A,M)],v
def info(A):
    A,x0,v=crit(A); E,Q=mp.eigsy(Kmat(v)); ev=[E[i] for i in range(n)]; neg=sum(1 for e in ev if e<0); j=min(range(n),key=lambda i:abs(ev[i])); return A,x0,v,neg,ev[j],[Q[i,j] for i in range(n)]
if __name__=='__main__':
    for s in ('1','2'):
        t=time.time(); f,r,lab,l=pickle.load(open('best_quad36_%s.pkl'%s,'rb')); A=[mp.mpf(float(a)) for a in r[3]]
        A,x0,v,neg,e,k=info(A); print('start',s,'| negatives',neg,'(equal start: 15) | smallest eigenvalue',mp.nstr(e,8),'| min x0/A',mp.nstr(min(x/a for x,a in zip(x0,A)),8),'| check 2K(A)v-v',mp.nstr(max(abs(2*a-b) for a,b in zip(Kmul(A,v),v)),3),round(time.time()-t,1),'s')
