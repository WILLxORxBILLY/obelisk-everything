import sys; sys.path.insert(0,'.')
from chk_join1_model import *
m = Model(6, Rmax=6); m.build_green()
for g in [6,4,12]:
    arr,u,r,ok = lit_rest(m,g)
    me = m.measures(u)
    made = sum(m.tau*m.a[k]*m.gvals(r,arr)[k] for k in m.core)
    print(g, ok, {k:round(v,6) for k,v in me.items()}, 'stores',min(r),max(r),'made',made,'tauUc',m.tau*me['Uc'],'muU',m.mu*me['U'],'mu(U-Uc)',m.mu*(me['U']-me['Uc']))
t = Model(6, kind='trunk')
for g in [6,12]:
    arr,u,r,ok = lit_rest(t,g); me=t.measures(u); print('trunk',g,ok,me)
bare = sum(m.d[k]*m.a[k] for k in m.core)/sum(m.a[k] for k in m.core)
print('bare Mcore', bare)
# C4 tail
arr,u,r,ok = lit_rest(m,6)
n=6
def phi(i):
    ks=[m.idx[(i,j)] for j in range(n)]
    return sum(u[k] for k in ks)/sum(m.a[k] for k in ks)
for i in [6,8,11,16]: print('ratio',i+1,i, phi(i+1)/phi(i))
# decaying solution of recurrence: march inward from far using minimal solution (backward)
mu=m.mu
# backward recurrence (Miller): set phi_N=0, phi_{N-1}=1 for large N and recurse down
Nf=400; p={Nf:0.0, Nf-1:1.0}
for i in range(Nf-1, 4, -1):
    # (i+1)(p[i+1]-p[i]) - i(p[i]-p[i-1]) = mu(i+.5)p[i]  -> p[i-1]
    p[i-1] = (mu*(i+0.5)*p[i] - (i+1)*(p[i+1]-p[i]) + i*p[i])/i
for i in [6,8,11,16]: print('rec',i+1,i,p[i+1]/p[i])
print('declen', 1/math.acosh(1+mu/2))
