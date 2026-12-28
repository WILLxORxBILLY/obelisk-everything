import sys, time; sys.path.insert(0,'.')
from chk_join1_model import *
kind=sys.argv[1]; gamma=float(sys.argv[2]); dt=float(sys.argv[3]); integ=sys.argv[4]
lo=float(sys.argv[5]); hi=float(sys.argv[6])
m = Model(6, kind=kind)
if kind!='trunk': m.build_green()
arr,ul,rl,ok = lit_rest(m,gamma); Ulit=sum(ul)
step = rk4 if integ=='rk4' else euler
def stop(m,u,sig,t):
    Uc=sum(u[k] for k in m.core)
    if Uc<1e-7: return 'silent'
    if abs(sum(u)-Ulit)<1e-3*Ulit and min(sig)>0.5*min(rl): return 'lit'
    return None
def outcome(E0):
    u=[E0*m.a[k] if m.iscore[k] else 0.0 for k in range(m.N)]
    sig=[1.0]*m.n
    res,u,sig,t=step(m,u,sig,dt,3000,stop)
    return res,t
# check bracket
for it in range(40):
    if hi-lo < 2e-4*hi: break
    mid=0.5*(lo+hi); res,t=outcome(mid)
    if res=='lit': hi=mid
    elif res=='silent': lo=mid
    else: print('undecided',mid,t); break
print(kind,gamma,integ,dt,'least start in',round(lo,5),round(hi,5),flush=True)
