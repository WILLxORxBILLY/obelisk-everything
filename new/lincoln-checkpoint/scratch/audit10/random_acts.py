# real single acts: pick two present items at random; if other, add their sum. Shares after many acts.
import numpy as np, itertools, sys
rng=np.random.default_rng(int(sys.argv[1]))
def close(g,B):
    S=set(g)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
def chain(n):
    adj=[0]*n
    for i in range(n-1): adj[i]|=1<<i+1; adj[i+1]|=1<<i
    return lambda u,v: sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
for n,gens,start in ((2,[1,2],[50,1]),(4,[1,2,4,8],[40,1,1,1])):
    B=chain(n); S=close(gens,B); ix={s:i for i,s in enumerate(S)}; M=[[ix.get(a^b,-1) if B(a,b) else -1 for b in S] for a in S]; out=[]
    for rep in range(3):
        c=np.zeros(len(S)); 
        for g,k in zip(gens,start): c[ix[g]]=k
        row=[]
        for lim in (10**3,10**4,10**5,3*10**5):
            while c.sum()<lim:                                   # small batches of independent picks, at most 0.2% of what is present
                k=max(1,int(c.sum()*.002)); q=rng.choice(len(S),size=(k,2),p=c/c.sum())
                for a,b in q:
                    j=M[a][b]
                    if j>=0: c[j]+=1
            row.append(round(c.max()/max(c.min(),1),2))
        out.append(row)
    print(f'{len(S)} meanings, start {start}: largest share / smallest share at 1e3, 1e4, 1e5, 3e5 items:',out)
