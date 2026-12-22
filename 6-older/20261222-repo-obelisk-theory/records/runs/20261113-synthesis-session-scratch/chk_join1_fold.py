import sys; sys.path.insert(0,'.')
from chk_join1_model import *
m=Model(6); m.build_green()
arr=None
for g in [3.80,3.78,3.77,3.76,3.758,3.756,3.7553,3.7551,3.75500]:
    arr,u,r,ok=lit_rest(m,g,arr); me=m.measures(u); print(g,ok,round(me['U'],6),round(me['Uc'],6))
# unstable branch: Newton from small guess
for g in [3.76,3.8,4.0,6.0]:
    m.gamma=g
    best=None
    for s in [0.02,0.05,0.1,0.2,0.3,0.5]:
        a0=[s*x for x in top_arr(m,g)]
        a2,u2,r2,ok2=m.newton(a0)
        if ok2 and sum(u2)>1e-8: print('other branch?',g,s,round(sum(u2),6),round(sum(u2[k] for k in m.core),6))
