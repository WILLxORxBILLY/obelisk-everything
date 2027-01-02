# the changed-count start of the 36-family, placed inside the full 63-family with tiny extra amounts on the 27 other meanings
from lib import *
import pickle
F=FAMS['quad36']; G=FAMS['full63']; 
for s in ('1_1','1_3','2_2','2_4'):
    l,lab,r=pickle.load(open('mild_%s.pkl'%s,'rb')); neg,eig,ratio,A,x0,v=r
    base=int((np.linalg.eigvalsh(G.K(np.ones(G.n)))<0).sum())
    for eps in (1e-3,1e-4,1e-5,1e-6,1e-8):
        x=np.full(G.n,eps*x0.max()); 
        for i,m in enumerate(F.S): x[G.ix[m]]=x0[i]
        z,A2,v2=G.solve(x); K=G.K(v2); d=1/np.sqrt(np.sqrt((K**2).sum(1)))
        for _ in range(40): d=d/np.sqrt(np.sqrt(((d[:,None]*K*d[None,:])**2).sum(1)))
        e=np.linalg.eigvalsh(d[:,None]*K*d[None,:]); print(s,'eps',eps,'negatives',int((e<0).sum()),'base',base,'smallest',abs(e).min(),'residual',abs(A2-z*x-G.M(A2)).max(),abs(2*G.K(A2)@v2-v2).max())
