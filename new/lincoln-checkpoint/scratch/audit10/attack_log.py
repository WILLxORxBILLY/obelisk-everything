# share map in log space: starts with log-spread up to 1e6; worst(s) for every s each round; settling
import numpy as np, itertools
rng=np.random.default_rng(2)
def edges(d): return [(1<<i)|(1<<j) for i,j in itertools.combinations(range(d),2)],(lambda u,v:bin(u&v).count('1')&1)
def quad(k,sg):
    B=lambda u,v:(bin((u&((1<<k)-1))&(v>>k)).count('1')+bin((v&((1<<k)-1))&(u>>k)).count('1'))&1
    q=lambda u:(bin((u&((1<<k)-1))&(u>>k)).count('1')+(sg*((u&1)+(u>>k&1))))&1
    return [u for u in range(1,1<<2*k) if sg==2 or q(u)],B
F=[('edges 5',)+edges(5),('edges 8',)+edges(8),('edges 12',)+edges(12),('quad+ 6',)+quad(3,0),('quad- 6',)+quad(3,1),('full 6',)+quad(3,2),('one pair',)+quad(1,2)]
for name,S,B in (F if __name__=="__main__" else []):
    ix={s:i for i,s in enumerate(S)}; N=len(S); J=np.array([[ix[w^u] for u in S if B(u,w)] for w in S]); I=np.array([[ix[u] for u in S if B(u,w)] for w in S])
    # I[w] = the members other to w, J[w] = their turned images
    def step(l):
        a=l[I]+l[J]; m=a.max(1); r=m+np.log(np.exp(a-m[:,None]).sum(1)); return r-r.max()
    worst=lambda l: (l[I]-l[J]).max(1)        # for each s: max over w other to s of ln x(w)-ln x(w+s)
    mx=0; most=0; notset=0
    for rep in range(24):
        sp=[1,50,3e3,1e6][rep%4]; l=rng.random(N)*sp if rep%8<4 else rng.integers(0,3,N)*sp
        l=l-l.max(); W=worst(l); t=0
        while l.max()-l.min()>1e-9 and t<60000 and name!='one pair' or (name=='one pair' and t<50):
            l=step(l); V=worst(l); mx=max(mx,((V-W)/np.maximum(W,1)).max()); W=V; t+=1
        most=max(most,t); notset+=l.max()-l.min()>1e-9
    print(name,'members',N,'| largest relative growth of any ln worst(s) in a round: %.1e'%mx,'| starts not settled',notset,'of 24 | most rounds',most,flush=True)
