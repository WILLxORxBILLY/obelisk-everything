import sys, itertools, numpy as np
from multiprocessing import Pool
sys.argv=['x']; sys.path.insert(0,'/home/user/obelisk-everything/framework-20261223/checks'); sys.dont_write_bytecode=True
import LineScan as Q
ST=list(itertools.permutations((1,2,4,8,5)))
def cert(st):
    r=Q.line(('five',Q.J4,list(st),6000)); return r[-1],r[7][-1][0]
def curve(st):
    B,X,K,ix,A,h,lam,T=Q.frame(Q.J4,list(st)); s=list(st); n=0; Bi=(B==1)
    s=np.zeros(400000,dtype=np.int64); s[:5]=st; N=5
    while N<300000:
        w=s[n]; o=s[:n]; m=np.repeat(o[Bi[w][o]]^w,2); s[N:N+len(m)]=m; N+=len(m); n+=1
    at=np.array([13,40,85,300,1000,3653,10000,30000,100000,300000]); return np.array([[np.mean(s[:a]==x) for x in X] for a in at])
if __name__=='__main__':
    with Pool(4) as P:
        C=np.array(P.map(curve,ST)); print('spread over the 120 orders of the start, largest over the 15 meanings, at 13, 40, 85, 300, 1000, 3653, 10^4, 3 10^4, 10^5, 3 10^5 things:',np.round((C.max(0)-C.min(0)).max(1),4))
        o=P.map(cert,ST); print('orders for which a pass is near enough:',sum(x is not None for x,_ in o),'of',len(o),'; the pass:',sorted({str(x) for x,_ in o}))
