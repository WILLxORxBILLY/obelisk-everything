# path of STARTS (all amounts > 0) from the changed-count start to the equal start; find where K(v) is singular; then two different starts with one v
from hp import *
import sys
f,r,lab,l=pickle.load(open('best_quad36_%s.pkl'%sys.argv[1],'rb')); m=lab.max()+1; rep=[int(np.where(lab==o)[0][0]) for o in range(m)]; size=np.bincount(lab)
x1=np.maximum(r[4],1e-13)      # float zeros lifted a little, still a start
def path(t): return np.exp((1-t)*np.log(x1/x1.max()))
def neg_at(t):
    z,A,v=F.solve(path(t)); K=F.K(v); d=1/np.sqrt(np.sqrt((K**2).sum(1)))
    for _ in range(40): d=d/np.sqrt(np.sqrt(((d[:,None]*K*d[None,:])**2).sum(1)))
    e=np.linalg.eigvalsh(d[:,None]*K*d[None,:]); return int((e<0).sum()),abs(e).min(),z,A,v
n0=neg_at(0.); print('t=0 negatives',n0[0],n0[1]); prev=0.
for t in np.linspace(0,1,41)[1:]:
    q=neg_at(t); 
    if q[0]==15: break
    prev=t
print('crossing between',prev,t); lo,hi=prev,t
for _ in range(45):
    mid=(lo+hi)/2; q=neg_at(mid)
    if q[0]==15: hi=mid
    else: lo=mid
q=neg_at(hi); x=path(hi); print('t*',hi,'smallest scaled eig',q[1],'x0 max/min',x.max()/x.min()); pickle.dump((lab,x,q),open('cross_%s.pkl'%sys.argv[1],'wb'))
for o in range(m): i=rep[o]; print(o,size[o],format(F.S[i],'06b'),'x0 %.6g A %.6g v %.6g'%(x[i],q[3][i],q[4][i]))
