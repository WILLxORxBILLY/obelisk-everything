import sys,json; sys.path.insert(0,'.')
from dyn import *
n=12; mod=Model(n,6); mf='model_n12.txt'; export(mod,mf)
st=json.load(open('state_n12_g12_P0.04813.json')); u=st['u']; s=st['s']
S=[0.0]*n
for x in mod.core:
    for k,w in mod.land[x]: S[k]+=w*u[x]
arr=[S[k]/mod.omega[k] for k in range(n)]
sg=[mod.kappa*a/(mod.lam+mod.kappa*a) for a in arr]
sent=[sg[k]*arr[k]*mod.omega[k]/mod.reach[k] for k in range(n)]
print('sent vs s',max(abs(a-b) for a,b in zip(sent,s)), s[:3], sent[:3])
print('sg',sg[:4])
for dm in [0.05,0.01,0.002]:
  tr=run(mf,u,sg,12,0.2,dm,0.02,'c'); print(dm,[ '%.4g'%r[2] for r in tr])
du=[-mod.mu*v for v in u]
for (x,y,r1,r2) in mod.links:
    f=r1*u[x]-r2*u[y]; du[x]-=f; du[y]+=f
b=mod.bvec(sent)
for c,x in enumerate(mod.core): du[x]+=mod.tau*(mod.a[x]*12*b[c]/(1+b[c])-u[x])
print('max |du|',max(abs(v) for v in du),'max u',max(u))
