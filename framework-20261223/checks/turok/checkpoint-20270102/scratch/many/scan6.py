from six import *
import sys
print('level  D   e        most negative/largest   states')
for n,m in ((2,24),(3,60)):
    for D in (4,):
        C=configs(D,n,np.random.default_rng(3),m)
        for e in (0.,-.5,-.1,-.01,-.001,.001,.01,.1,.5,1.):
            ev=spectrum(table(n,C,F(e))); mx=ev[-1]; print('  %d   %2d  %+.3f   %+.1e   negative %d   states %d'%(n,D,e,ev[0]/mx,(ev<-1e-10*mx).sum(),(abs(ev)>1e-10*mx).sum()))
