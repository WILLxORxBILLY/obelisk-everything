import sys; lst=sys.argv[1]; sys.argv=['x']; import relax; from relax import *
T=np.load(lst); print('margin',relax.run(T,verbose=False)); G=relax.ACT; D,lam,Ev,S,z,t=[G[k] for k in ('D','lam','Ev','S','z','t')]; i,j,E=G['P']; c=S.forms(z,D,i,j); ww=D['w'][i]*D['w'][j]; e1,e2,e3,L=E
h2=e1*e1-e2; h3=e1**3-2*e1*e2+e3; s21=e1*e2-e3; K=c['A']*h3+c['B']*s21+c['C']*e3+c['D']*h2+c['E']*e2+c['F']*(e1-ww)+c['G']+np.abs(c['R'])*D['nE'][i]*D['nE'][j]; ro=np.abs(np.stack([np.roots([1,-a,b,-c_,d]) for a,b,c_,d in zip(e1,e2,e3,G['E4'][i,j])],1)); s=ro.sum(0); d=np.maximum(dist(D,i,j,s[:,None],1)[:,0],0); sl=L-K-t*d; o=np.where(sl<1.5e-5)[0]; o=o[np.argsort(sl[o])]; seen={}; r=np.random.default_rng(0)
print('active',len(o)); ok_=0
sc=np.array([1,.5,.1])[:,None]
for a in o:
    k=(i[a],j[a],round(s[a],1),round(e1[a],1))
    if k in seen: continue
    seen[k]=1; n=1500; I=np.full(n,i[a]); J=np.full(n,j[a]); U=rnd(r,n); k=np.where(r.random(n)<.5)[0]; U[k]=rot(r,np.eye(4)[np.argsort(r.random((len(k),4)),1)].astype(complex),r.choice([.02,.2],len(k))); tg=np.array([e1[a],e2[a],e3[a]])[:,None]
    def ev(U): v=inv(lam,Ev,I,J,U); return (((np.stack([v['t'],v['E'],v['C']])-tg)/sc)**2).sum(0)
    f=ev(U); st=np.full(n,.3)
    for it in range(150):
        W=rot(r,U,st); g=ev(W); k=g<f; U[k]=W[k]; f[k]=g[k]; st=np.clip(np.where(k,st*1.4,st*.82),1e-5,.8)
    b=f.argmin(); 
    if f[b]**.5<4e-4: ok_+=1; continue
    v=inv(lam,Ev,I[:1],J[:1],U[b:b+1]); lo,hi=G['lo'][:,i[a],j[a]],G['hi'][:,i[a],j[a]]; rr=-np.sort(-ro[:,a]); print('pair',T[i[a]].round(3),T[j[a]].round(3),'S %.3f t %.3f'%(s[a],e1[a]),'sizes',rr.round(3),'r1r4/T1 %.3f r2r3/T1 %.3f'%(rr[0]*rr[3]/max(G['T1'][i[a],j[a]],1e-12),rr[1]*rr[2]/max(G['T1'][i[a],j[a]],1e-12)),'room to limits',np.r_[hi-tg[:,0],tg[:,0]-lo].round(4),'| NEAREST REAL miss %.1e'%f[b]**.5, 'e diff',(np.r_[v['t'],v['E'],v['C']]-tg[:,0]).round(4),flush=True)

print('reachable ones, not listed:',ok_)
