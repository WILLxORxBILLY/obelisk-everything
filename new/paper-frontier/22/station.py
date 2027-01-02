"""A rank-optimal rigid triangle schedule and the remaining algebra."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base import *
sys.path.insert(0,str(root.parent/'19'))
import schedule
os.chdir(root)
def station():
 s=json.load(open('../19/loops.json'))[0]
 seeds=json.load(open("seeds.json"));T0=s['tree']
 z=schedule.run(0,T0,seeds,52)
 G={52:[52]}
 for _ in T0:
    for i in T0:
        x,y=E[i]
        if x in G:G.setdefault(y,G[x]+[y])
        if y in G:G.setdefault(x,G[y]+[x])
 W=[G[x]+G[y][::-1] for x,y in (E[i]for i in seeds)]
 assert list(map(len,W))==[4]*61+[5] and W[-1]==s['walks'][-1]
 A=[tuple(sorted(x^y for x,y in zip(p,p[1:])))for p in W[:-1]]
 assert all((a,52)in X for a in A)
 strong={a for a in triangles if len(g[a])>=47}
 assert rank(Z[a][t] for a,t in X if a in strong)==sum(a in strong for a in A)==18
 assert rank([Z[a][52] for a in A]+[parity(V[I[edge(x,y)]]for x,y in zip(W[-1],W[-1][1:]))])==62
 d=[sum(b in g[a]for b in A) for a in A]
 def candidates():
    for i,j in C(range(61),2):
        a,b=A[i],A[j]
        if a in strong and b in strong&g[a]:
            left=[(1 if u not in g[a]else 2)*(1 if u not in g[b]else 2)for u in A if u not in (a,b)]
            yield (sum(16//x-int(x==1) for x in left)+16,i,j)
 n,i,j=min(candidates())
 print('indices, anchors',i,j,W[i],W[j],A[i],A[j])
 print('menu degrees',collections.Counter(len(g[a])for a in A))
 print('link counts',collections.Counter(int(a in g[A[i]])+int(a in g[A[j]])for k,a in enumerate(A)if k not in (i,j)))
 print('free entries at most',n)
 lengths=[int(k in seeds)for k in range(len(E))]
 for k in sorted(range(len(E)),key=lambda k:z['depth'][k]):
    if z['depth'][k]>0:lengths[k]=sum(lengths[r]for r,u in F[z['recipe'][k]] if r!=k)
 print('longest seed expansion',max(lengths))
 return z,A,W,i,j
if __name__=='__main__':station()
