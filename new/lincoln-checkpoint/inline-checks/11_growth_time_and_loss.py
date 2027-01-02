# Ellis's round without n: time sum of 1/N_j and loss sum of (1/2)log(1+(e/N_j)^2), e = 2, for four ways the count N grows.
import numpy as np
e=2.0; K=10**6; j=np.arange(K)
for name,N in [('fixed N=100',np.full(K,100.)),('linear 100+10j',100+10.*j),('j log j',100+ (j+2)*np.log(j+2)),('geometric 100*1.01^j',100*1.01**np.minimum(j,5000))]:
  t=np.cumsum(1/N); l=np.cumsum(0.5*np.log1p((e/N)**2))
  print('%-22s time after 1e3,1e6 rounds: %.3g %.3g | log-loss: %.3g %.3g'%(name,t[999],t[-1],l[999],l[-1]))
# OUTPUT (as printed):
# fixed N=100            time after 1e3,1e6 rounds: 10 1e+04 | log-loss: 0.2 200
# linear 100+10j         time after 1e3,1e6 rounds: 0.467 1.16 | log-loss: 0.00208 0.0021
# j log j                time after 1e3,1e6 rounds: 0.784 1.48 | log-loss: 0.00486 0.00489
# geometric 100*1.01^j   time after 1e3,1e6 rounds: 1.01 1.01 | log-loss: 0.0101 0.0101
