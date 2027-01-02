from random_long import *
import random_long as R
R.rng=np.random.default_rng(1)
S,B,cnt,P=setup(6,[(i,i+1) for i in range(5)]); N=len(S)
x=np.array([cnt.get(s,0) for s in S],float); a=np.argmax(x>0); x[a]=60
start=[s for s in S if cnt.get(s,0)]
for top in (1e4,1e6,1e7,1e8,1e9):
    x,o=run(x,P,N,top); p=M(x,P,N); p/=p.sum()
    small=[i for i in range(N) if x[i]<100]
    print('%.0e'%top,'big',[int(v) for v in sorted(x[x>=100])],'small',{S[i]:(int(x[i]),float('%.2e'%(p[i]*x.sum()))) for i in small})
print('start rows',start)
