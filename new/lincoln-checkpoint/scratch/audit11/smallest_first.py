# "smallest first": a run of single acts (each act once, by present items) whose milestones are exactly "all items of size at most n". And the noCopy law: order matters although an act only adds.
from collections import Counter
from lib import *
def B(u,v): return ((u&1)*(v>>1&1)+(u>>1&1)*(v&1)+(u>>2&1)*(v>>3&1)+(u>>3&1)*(v>>2&1))%2
def run(start,N):
    items=[(m,1) for m in start]; ends={}; present=len(items); cum=[len(items)]
    by={1:list(range(len(items)))}
    for n in range(2,N+1):
        new=[]
        for i in range(1,n):
            for p in by.get(i,[]):
                for q in by.get(n-i,[]):
                    if B(items[p][0],items[q][0]): assert p<len(items) and q<len(items); items.append((items[p][0]^items[q][0],n)); new.append(len(items)-1)
        by[n]=new; c=Counter(m for m,_ in items); s=len(items); cum.append(s); ends[n]={w:round(c[w]/s,3) for w in sorted(c)}
    return ends,cum
e,c=run([1,2],11); print('x,y smallest first, share after each size:',{n:e[n] for n in (6,7,8,9,10,11)})
e,c=run([1,1,1,2,3],8); print('x,x,x,y,x+y:',e[8],'limit',FAMS['full3'].solve([3,1,1])[2].round(3))
# four-meaning-plus families, long run by exact counts: cumulative shares settle, not equal
F=FAMS['edges5']; x0=[3,1,1,1,1,1,1,1,1,1]; P=[[(F.ix[F.S[w]^F.S[u]],u) for u in range(F.n) if F.adj[w,u]] for w in range(F.n)]
a=[None,x0]
for n in range(2,61): a.append([sum(a[i][u]*a[n-i][v] for u,v in P[w] for i in range(1,n)) for w in range(F.n)])
for n in (20,40,60): s=[sum(a[m][w] for m in range(1,n+1)) for w in range(F.n)]; print('family of 10, one meaning three times as often: all items of size <=',n,[round(t/sum(s),4) for t in s])
print('limit',F.solve(x0)[2].round(4))
