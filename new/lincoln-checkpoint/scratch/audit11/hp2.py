from hp import *
import sys
f,r,lab,l=pickle.load(open('best_quad36_%s.pkl'%sys.argv[1],'rb')); A1=[mp.mpf(float(a)) for a in r[3]]
rng=np.random.default_rng(int(sys.argv[2])); F_=F
# find, in floats, a nearby direction with 15 negatives and x0>0
def fl(l2):
    A,x0,v=F.crit_from_dir(np.exp(l2)[lab]); K=F.K(v); e=np.linalg.eigvalsh(K); return int((e<0).sum()),(x0/A).min()
l=np.array(l); m=len(l); ok=None
for _ in range(20000):
    g=l+rng.choice([.02,.05,.1,.3,.6])*rng.normal(size=m)*(rng.random(m)<.4); q=fl(g)
    if q[0]==15 and q[1]>1e-7: ok=g; break
print('found neighbour',ok is not None)
A0=[mp.mpf(float(a)) for a in np.exp(ok)[lab]]; A1=[mp.mpf(float(a)) for a in np.exp(l)[lab]]
lo,hi=mp.mpf(0),mp.mpf(1)
path=lambda t:[mp.exp((1-t)*mp.log(a)+t*mp.log(b)) for a,b in zip(A0,A1)]
for _ in range(130):
    mid=(lo+hi)/2
    if _<40 or _%1==0:
        A,x0,v,neg,e,k=info(path(mid))
    if neg==15: lo=mid
    else: hi=mid
    if hi-lo<mp.mpf(10)**-36: break
A,x0,v,neg,e,k=info(path(lo)); print('singular start: |smallest eigenvalue of K(v)|',mp.nstr(abs(e),3),'min x0/A',mp.nstr(min(x/a for x,a in zip(x0,A)),6),'k.v',mp.nstr(mp.fsum(a*b for a,b in zip(k,v)),3))
# move along the silent direction k: A+tk has the same v. Choose the largest t with x0>=0
def start(t): B=[a+t*b for a,b in zip(A,k)]; M=Kmul(B,B); return B,[a-m for a,m in zip(B,M)]
t=mp.mpf(1)
while True:
    B,y=start(t); C,y2=start(-t)
    if min(B)>0 and min(y)>0 and min(C)>0 and min(y2)>0: break
    t/=2
res=max(abs(2*a-b) for a,b in zip(Kmul(B,v),v)); res2=max(abs(2*a-b) for a,b in zip(Kmul(C,v),v))
nrm=lambda y:[a/mp.fsum(y) for a in y]
a1,a2=nrm(y),nrm(y2); print('t',mp.nstr(t,5),'both starts > 0; both have the same v: residuals',mp.nstr(res,3),mp.nstr(res2,3)); print('largest ratio between the two starts\' shares',mp.nstr(max(max(p/q,q/p) for p,q in zip(a1,a2)),10),'| largest difference of shares',mp.nstr(max(abs(p-q) for p,q in zip(a1,a2)),5))
pickle.dump((A,x0,v,k,t,y,y2),open('sing_%s.pkl'%sys.argv[1],'wb'))
for o in range(m):
    i=int(np.where(lab==o)[0][0]); print('orbit',o,'size',int((lab==o).sum()),'e.g.',format(F.S[i],'06b'),'start one',mp.nstr(a1[i],8),'start two',mp.nstr(a2[i],8),'v',mp.nstr(v[i],8))
