import sys, json
import chk_join3_model as M
# monkeypatch: add euler via heun branch replacement
def run_euler(h, theta=0.0, E0=50.0, n=6, Rmax=20, ts=(0.05,0.25,1,5)):
    L=M.build(n,Rmax); Ml,reach,omega=M.landing(L)
    rhs=M.make_rhs(L,Ml,reach,omega,4.0,1.0,0.75,0.0,theta)
    N=len(L['places']); u=[0.0]*N
    for x in L['core']: u[x]=E0*L['a'][x]
    sig=[0.0]*n; U0=sum(u); res={}
    ns=int(round(max(ts)*n*n/h)); tsm={int(round(t*n*n/h)):t for t in ts}
    prev=1.0; th=None
    for s in range(1,ns+1):
        du,ds=rhs(u,sig); u=[a+h*b for a,b in zip(u,du)]; sig=[a+h*b for a,b in zip(sig,ds)]
        uc=sum(u[x] for x in L['core'])/U0
        if th is None and uc<=0.5: th=((s-1)*h+h*(prev-0.5)/(prev-uc))/n**2
        prev=uc
        if s in tsm: res[tsm[s]]=round(uc,5)
    return th,res
for h in [float(x) for x in sys.argv[1:]]:
    print(h, run_euler(h))
