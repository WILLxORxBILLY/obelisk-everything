import sys; sys.argv=[sys.argv[0]]+sys.argv[1:]; from gen5 import *
ks=list(map(float,sys.argv[2].split(','))); TL=float(sys.argv[3]); t0=time.time(); R={}
def typ():
    a=r.random()
    if a<.45: s1=r.uniform(1,2.1); s2=r.choice([s1,r.uniform(1,2.1)]); o=r.choice([0,0,r.normal()*.25]); e=np.array([1+s1+o,1-s1+o,1+s2-o,1-s2-o])   # two pairs, offset
    elif a<.7: x,y=np.sort(r.uniform(.8,3.3,2)); b=max(0,x+y-4)*r.random(); e=np.array([y,x,-b,0]); e[:2]+=(4-e.sum())/2
    else: x,y=np.sort(r.uniform(1.,3.6,2)); b=-np.sort(-r.uniform(0,1.5,2)); e=np.array([y,x,-b[0],-b[1]]); e[:2]+=(4-e.sum())/2
    e=np.sort(e); e[:2]=np.minimum(e[:2],0); e[2:]=np.maximum(e[2:],0); return e
while time.time()-t0<TL:
    k=ks[int(r.integers(len(ks)))]; V=3.2+28.8*k; m=int(r.choice([10,11,12,14,16,18])); nt=int(r.choice([1,1,2,3])); T=[typ() for _ in range(nt)]; E0=[T[int(r.integers(nt))] for _ in range(m)]
    a,b=search(E0,k); v=b[0]+k*b[1]-V; R.setdefault(k,[]).append((v,b[0],b[1],int((b[3]>1e-3).sum()),np.linalg.eigvalsh(b[2][np.argmax(b[3])]).round(2).tolist()))
for k in sorted(R): L=sorted(R[k]); vals=np.array([z[0] for z in L]); print('k %.3f runs %d best-words %+.5f causal %.4f size %.3f points %d %s | lowest distinct: %s'%(k,len(L),*L[0][:4],L[0][4],np.unique(vals.round(2))[:9]))
