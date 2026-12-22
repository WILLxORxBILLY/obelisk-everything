import sys, math, time
sys.path.insert(0,'.')
from j1 import *
n=int(sys.argv[1]); Rmax=float(sys.argv[2]) if len(sys.argv)>2 else 6
t0=time.time(); mod=Model(n,Rmax); print('build',time.time()-t0, mod.N)
s=[1.0]*n; g=12
for P in [n*x for x in [10,3,1,0.3,0.1,0.03,0.01]]:
    s,g=solve_fixed_P(mod,P,[P/n]*n if P==n*10 else [si*P/sum(s) for si in s],g)
    m=measures(mod,s,g)
    print(P,g,m['U'],m['Uc'])
