# from the found changed-count start on the 36-family, walk towards milder starts (less lopsided), keeping x0>=0 and the changed count
from lib import *
import pickle,sys,time
s=sys.argv[1]; T=float(sys.argv[2]); F=FAMS['quad36']; f,r,lab,l=pickle.load(open('best_quad36_%s.pkl'%s,'rb')); b=15; m=lab.max()+1
rng=np.random.default_rng(int(sys.argv[3]))
def look(l):
    A,x0,v=F.crit_from_dir(np.exp(l)[lab]); 
    if v.min()<=0: return None
    K=F.K(v); d=1/np.sqrt(np.sqrt((K**2).sum(1)))
    for _ in range(20): d=d/np.sqrt(np.sqrt(((d[:,None]*K*d[None,:])**2).sum(1)))
    e=np.linalg.eigvalsh(d[:,None]*K*d[None,:]); neg=int((e<0).sum())
    return neg,abs(e).min(),(x0/A).min(),A,x0,v
def cost(q): A=q[3]; return np.log(A.max()/np.sort(A)[-10])    # 10th largest amount (3 big ones are the triangle)
r=look(l); c=cost(r); step=.3; stall=0; t0=time.time(); c0=c
while time.time()-t0<T and step>1e-5:
    g=l+step*rng.normal(size=m)*(rng.random(m)<rng.choice([.2,.5,1])); 
    if rng.random()<.5: g=g+step*(l.max()-g)*rng.random()*.3
    q=look(g)
    if q and q[0]!=b and q[1]>1e-7 and q[2]>=0 and cost(q)<c: l,r,c=g,q,cost(q); stall=0; step*=1.3
    else:
        stall+=1
        if stall>60: step*=.6; stall=0
neg,eig,ratio,A,x0,v=r; print('cost',c0,'->',c,'neg',neg,'eig',eig,'min x0/A',ratio)
for o in range(m):
    I=np.where(lab==o)[0]; print(o,len(I),'A %.6g x0 %.6g v %.6g'%(A[I[0]]/A.max(),x0[I[0]]/x0.max(),v[I[0]]/v.max()))
pickle.dump((l,lab,r),open('mild_%s_%s.pkl'%(s,sys.argv[3]),'wb'))
