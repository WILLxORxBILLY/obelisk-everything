import sys, math, time
sys.path.insert(0,'.')
from j1 import *
def branch(mod, Ps, g0=15.0):
    n=mod.n; out=[]; s=[Ps[0]/n]*n; g=g0
    for P in Ps:
        s=[si*P/sum(s) for si in s]
        s,g=solve_fixed_P(mod,P,s,g); out.append((P,g,s[:]))
    return out
def fold(mod, verbose=False):
    n=mod.n
    Ps=[n*10*0.8**k for k in range(40)]
    br=branch(mod,Ps)
    k=min(range(len(br)),key=lambda i:br[i][1])
    cache={}
    def G(lp):
        P=math.exp(lp)
        # nearest start
        j=min(range(len(br)),key=lambda i:abs(math.log(br[i][0])-lp))
        s,g=solve_fixed_P(mod,P,[x*P/sum(br[j][2]) for x in br[j][2]],br[j][1])
        return g
    a=math.log(br[k+1][0]); b=math.log(br[k-1][0])
    r=(math.sqrt(5)-1)/2
    c=b-r*(b-a); d=a+r*(b-a); fc=G(c); fd=G(d)
    while b-a>1e-6:
        if fc<fd: b,d,fd=d,c,fc; c=b-r*(b-a); fc=G(c)
        else: a,c,fc=c,d,fd; d=a+r*(b-a); fd=G(d)
    return min(fc,fd), math.exp((a+b)/2), br
if __name__=='__main__':
    n=int(sys.argv[1]); Rmax=float(sys.argv[2]); mu=float(sys.argv[3]); ts=sys.argv[4]=='1'; wd=float(sys.argv[5]); wa=float(sys.argv[6])
    t0=time.time(); mod=Model(n,Rmax,mu,ts,wd,wa)
    f,P,br=fold(mod)
    print('n',n,'Rmax',Rmax,'mu',mu,'true',ts,'w',wd,wa,'fold %.8f'%f,'P',P,'time',time.time()-t0)
