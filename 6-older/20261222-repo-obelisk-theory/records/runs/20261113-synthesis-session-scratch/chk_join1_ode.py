import sys, time; sys.path.insert(0,'.')
from chk_join1_model import *
nn=int(sys.argv[1]); gamma=float(sys.argv[2]); T=float(sys.argv[3]); dt=float(sys.argv[4])
m=Model(nn); m.build_green()
arr,ul,rl,ok=lit_rest(m,gamma); print('newton',ok,m.measures(ul),flush=True)
m.gamma=gamma
u=[gamma*m.a[k] for k in range(m.N)]; sig=[1.0]*m.n
tt=0
while tt<T:
    _,u,sig,t=rk4(m,u,sig,dt,50.0); tt+=50
    me=m.measures(u); print('t',tt,'U',round(me['U'],7),'Uc',round(me['Uc'],7),flush=True)
    if abs(me['U']-sum(ul))<1e-9: break
print('final',m.measures(u),'sig',min(sig),max(sig))
