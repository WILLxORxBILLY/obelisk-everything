# The random process (each ordered positive pair of present items equally likely next): exact single acts up to 20,000 items, then batches of 0.5% of the
# present items drawn from the exact next-act law (multinomial). Checks the theorem "shares settle at 1/|S| with probability one", and split reaches.
import numpy as np, itertools, sys
from start_kept import meanings, together
rng=np.random.default_rng(int(sys.argv[1]) if len(sys.argv)>1 else 0)
def quad(S,B): return S
def setup(n,E):
    S,B,cnt=meanings(n,E); S=[s for s in S if s]; ix={s:i for i,s in enumerate(S)}
    P=np.array([(ix[a],ix[b],ix[a^b]) for a in S for b in S if B(a,b)]); return S,B,cnt,P
def M(x,P,n): return np.bincount(P[:,2],weights=x[P[:,0]]*x[P[:,1]],minlength=n)
def run(x,P,n,top):
    x=x.astype(float); out=[]; nxt=1e4
    while x.sum()<top:
        m=M(x,P,n); p=m/m.sum(); N=x.sum(); k=1 if N<20000 else int(N*.005)
        if k==1: x[np.searchsorted(np.cumsum(p),rng.random()*(1-1e-15))]+=1
        else: x+=rng.multinomial(k,p)
        if x.sum()>=nxt: out.append(float(round(x.max()/max(x.min(),1),4))); nxt*=100
    return x,out
if __name__=='__main__':
    path=lambda n:[(i,i+1) for i in range(n-1)]
    cases=[('path 2',2,path(2)),('path 4 (10)',4,path(4)),('path 6 (21)',6,path(6)),('path 8 (36 edges on 9 marks)',8,path(8)),('K4 + tail',5,[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3),(3,4)]),('star-tree E6',6,path(5)+[(2,5)])]
    for name,n,E in cases:
        S,B,cnt,P=setup(n,E); N=len(S); assert together(S,B)
        for rep in range(3):
            x=np.array([cnt.get(s,0) for s in S],float); 
            if rep==2: x[np.argmax(x>0)]=60
            x,o=run(x,P,N,1e14)
            print(name,'| meanings',N,'| largest/smallest share at 1e4, 1e6, ..:',o)
    # split: two silent pairs, exactly equal starts; and pair beside a path of 4
    for name,n,E in (('two silent pairs, equal starts',4,[(0,1),(2,3)]),('a pair beside a path of four',6,[(0,1),(2,3),(3,4),(4,5)])):
        S,B,cnt,P=setup(n,E); N=len(S); comp=np.array([any(B(s,1<<0) or B(s,1<<1) for _ in (0,)) for s in S])
        part=np.array([0 if (B(s,S[0]) or s==S[0]) or any(B(s,t) and B(t,S[0]) for t in S) else 1 for s in S])
        for rep in range(5):
            x,o=run(np.array([cnt.get(s,0) for s in S],float),P,N,1e10)
            print(name,'| items in each part at 1e10:',[int(x[part==j].sum()) for j in (0,1)])
