import sys,json,glob; sys.path.insert(0,'.')
from dyn import *
n=int(sys.argv[1]); fn=sys.argv[2]; mod=Model(n,6); mf='model_n%d.txt'%n; export(mod,mf)
st=json.load(open(fn)); u=st['u']
S=[0.0]*n
for x in mod.core:
    for k,w in mod.land[x]: S[k]+=w*u[x]
arr=[S[k]/mod.omega[k] for k in range(n)]
sg=[mod.kappa*a/(mod.lam+mod.kappa*a) for a in arr]
for fac,sfac in [(1.0,1.0),(1.03,1.0),(0.97,1.0),(1.03,1.03),(0.97,0.97)]:
    tr=run(mf,[fac*v for v in u],[sfac*v for v in sg],12,10,0.05,0.5,'nd%d'%n)
    print('u x',fac,'stores x',sfac,' '.join('t=%g:Uc=%.5g'%(r[0],r[2]) for r in tr[::2]))
