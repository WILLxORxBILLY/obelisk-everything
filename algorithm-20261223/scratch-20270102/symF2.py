import itertools,sys
exec(open('symF.py').read().split("G2=[[0,1]")[0])
G2=[[0,1],[1,0]]; G3=[[0,0,1],[0,0,0],[1,0,0]]
Ps=list(itertools.product((0,1),repeat=7))
def table(G,k,cond):
    N=1<<k; T=list(itertools.product(range(N),repeat=3))
    cur=[P for P in Ps if cond(P)]
    kill={t:frozenset(P for P in cur if J(P,G,k,*t)!=0) for t in T}
    return cur,kill
for name,G,k,cond in [("k2 p1q1",G2,2,lambda P:P[5] and P[6]),("k3 p0q0",G3,3,lambda P:P[3] and P[4]),("k3 p1q1",G3,3,lambda P:P[5] and P[6])]:
    cur,kill=table(G,k,cond)
    surv=[P for P in cur if all(P not in s for s in kill.values())]
    print(name,"survivors",surv,flush=True)
    left=set(cur)-set(surv); chosen=[]
    while left:
        t=max(kill,key=lambda t:len(kill[t]&left)); chosen.append(t); left-=kill[t]
    print("  triples",chosen,flush=True)
