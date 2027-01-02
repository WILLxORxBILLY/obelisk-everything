"""Does the closed string have any slack?  Levels 1 (graviton) and 2, dimension 4.  Same method as for the open string, plus a control that should survive."""
import changes as C, numpy as np, time
from closed import *
from scipy.optimize import minimize
C.ND=C.nodes(nr=12,nt=28,NR=20,NT=36); t0=time.time()
def good(D,n,m,rng):
    out=[]; u={k:np.ones((len(C.ND['rest'] if k=='rest' else C.ND['disc']),1,1)) for k in ('rest','zero','one','inf')}
    while len(out)<m:
        L,e=configs(D,n,40,rng); J=C.Jint(u,L,n)[:,0,0]; E=np.array([plane(l[0],l[1],n+1) for l in L]); r=(abs(J-E)/abs(E).max(axis=(1,2),keepdims=True)).max(axis=(1,2)); out+=[l for l,x in zip(L,r) if x<1e-6]
    return out[:m],e
rng=np.random.default_rng(4); B=[]; sizes=[]; names=[k[0] for k in C.KINDS]; info=[]
for n,m in ((1,16),(2,40)):
    L,e=good(4,n,m,rng); K0,ch=C.tables(n,L,e); K0,d=norm(K0); K0=(K0+K0.T)/2; w,V=np.linalg.eigh(K0); sg=np.sign(w[np.argmax(abs(w))]); w=sg*w; N=V[:,abs(w)<1e-9*abs(w).max()]
    im=max(abs(ch[k].imag).max()/abs(ch[k].real).max() for k in names); sy=max(abs(ch[k]-ch[k].T).max()/abs(ch[k]).max() for k in names)
    print('level %d: string states %d, missing directions %d, negative %d ; changes real to %.0e, mirror-symmetric to %.0e'%(n,m-N.shape[1],N.shape[1],(w<-1e-9*w.max()).sum(),im,sy))
    B.append(np.array([N.T@(sg*ch[k].real/np.outer(d,d))@N for k in names])); B[-1]=(B[-1]+B[-1].transpose(0,2,1))/2; sizes.append(N.shape[1]); info.append((K0*sg,{k:sg*ch[k].real/np.outer(d,d) for k in names}))
sc=np.array([max(np.linalg.norm(b[k],2) for b in B) for k in range(len(names))]); B=[b/sc[:,None,None] for b in B]
for k,nm in enumerate(names): print('  %-8s level 1: %+.1e .. %+.1e   level 2: %+.1e .. %+.1e'%(nm,*[f(np.linalg.eigvalsh(b[k])) for b in B for f in (min,max)]))
G=np.array([[sum((x[i]*x[j]).sum() for x in B) for j in range(len(names))] for i in range(len(names))]); gw,gv=np.linalg.eigh(G); print('independent changes:',(gw>1e-9*gw[-1]).sum(),'of',len(names),np.round(gw/gw[-1],12))
ind=gv[:,gw>1e-9*gw[-1]]; ind=ind/np.sqrt(gw[gw>1e-9*gw[-1]])
def cert(B,ind,lab,steps=30000):
    M=[[np.tensordot(ind[:,j],x,1) for x in B] for j in range(ind.shape[1])]; Q,_=np.linalg.qr(np.array([np.concatenate([x.ravel() for x in q]) for q in M]).T); sz=[x.shape[1] for x in B]; v=np.concatenate([np.eye(n).ravel() for n in sz])
    for it in range(steps):
        v=v-Q@(Q.T@v); o=[];p=0;lo=9
        for n in sz: A=v[p:p+n*n].reshape(n,n); w,U=np.linalg.eigh((A+A.T)/2); lo=min(lo,w[0]); o.append(((U*np.maximum(w,3e-3))@U.T).ravel()); p+=n*n
        if lo>1.5e-3: break
        v=np.concatenate(o)
    print('%s: certificate %s (smallest weight %.1e after %d steps, bias %.0e)'%(lab,'FOUND -> no small mixture survives' if lo>1e-3 else 'not found',lo,it,abs(Q.T@v).max())); return M
M=cert(B,ind,'both levels'); cert([B[0]],np.eye(len(names))[:,:0] if False else (lambda g:(g[1][:,g[0]>1e-9*g[0][-1]]))(np.linalg.eigh(np.einsum('iab,jab->ij',B[0],B[0]))),'graviton level alone')
cert([B[1]],(lambda g:(g[1][:,g[0]>1e-9*g[0][-1]]))(np.linalg.eigh(np.einsum('iab,jab->ij',B[1],B[1]))),'level 2 alone')
def Z(l):
    A=[sum(l[k]*M[k][b] for k in range(len(l))) for b in range(len(B))]; E=[np.linalg.eigh(a) for a in A]; mx=max(w.max() for w,_ in E); z=sum(np.exp(w-mx).sum() for w,_ in E); r=[(U*(np.exp(w-mx)/z))@U.T for w,U in E]
    return mx+np.log(z),np.array([sum((r[i]*M[k][i]).sum() for i in range(len(B))) for k in range(len(l))])
r=minimize(Z,np.zeros(len(M)),jac=True,method='BFGS',options=dict(maxiter=5000,gtol=1e-9)); n_=sum(sizes); print('maximum-entropy unbiased law: %.3f bits of at most %.3f, bias left %.0e, multipliers %.0e'%(r.fun/np.log(2),np.log2(n_),abs(r.jac).max(),np.linalg.norm(r.x)))
print('finite changes, F = 1 + e*phi, states / negative:')
for lv,(K,ch) in enumerate(info,1):
    for nm in ('phi',):
        print('  level %d:'%lv,'  '.join('e=%+g: %d/%d'%(x,(abs(w)>1e-7*w.max()).sum(),(w<-1e-7*w.max()).sum()) for x in (-1,-.01,0,.01,1) for w in [np.linalg.eigvalsh((lambda A:(A+A.T)/2)(K+x*ch[nm]))]))
print('time %.0f s'%(time.time()-t0))
