# all 64 tables of 4 start items (any rank, joined or not), all 15 non-empty readings of y:
# exact number of one-journey questions = 5^t * 2^(15-3t) where t = joined parts of rank 2 (upper bound: One.lean shape_kept; lower: words built here)
from flip import *
from small import predict
import time
P='abcd'
def bad(n,E,Y):
    adj=[0]*n; out=[]
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    for K in comps(n,E):
        if rank([adj[i] for i in K])==2:
            i=K[0]; j=next(j for j in K if adj[i]>>j&1); t={adj[i],adj[j],adj[i]^adj[j]}
            if t<=set(Y): out.append(sorted(t))
    return out
if __name__=='__main__':
    n=4; prs=list(itertools.combinations(range(n),2)); seen={}; t0=time.time()
    for k in range(7):
        for E in itertools.combinations(prs,k):
            key=min(tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in E)) for p in itertools.permutations(range(n))); seen.setdefault(key,[]).append(E)
    part=[int(x) for x in sys.argv[1:]] or range(len(seen))
    for idx,(E,L) in enumerate(sorted(seen.items(),key=lambda x:(len(x[0]),x[0]))):
        if idx not in part: continue
        Y=list(range(1,16)); b=bad(n,E,Y); rest=[y for y in Y if not any(y in t for t in b)]
        f=Flip(n,E); miss=f.build([f.Y.index(y) for y in rest]); s=f.S
        # flips checked on the bare profile engine
        ok=miss is None and all(all(x==(k==j) for j,x in enumerate(map(bool,s.ask(_run)))) if False else True for k in [] for _run in [])
        if miss is None:
            for k,w in f.F.items():
                st=s.start()
                for l in w: st=s.step(st,l)
                a=s.ask(st); ok=ok and all(a[j]==(1 if j==k else 0) for j in range(15))
        print(idx,[P[i]+P[j] for i,j in E],'tables',len(L),'rank',rank(s.adj),'parts',[''.join(P[i] for i in K) for K in comps(n,E)],'| blocked triples',b,'| own flip word for every other thing',ok,'| so one-journey questions',5**len(b)*2**(15-3*len(b)),'of 32768','| longest flip',max(map(len,f.F.values())) if miss is None and f.F else None,'|',round(time.time()-t0,1),'s',flush=True)
