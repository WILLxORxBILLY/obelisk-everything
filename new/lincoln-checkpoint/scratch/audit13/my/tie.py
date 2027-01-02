# One act at a time, items = derivations (a pair acts at most once), D7's fixed tie-break = least pair first (.obl's order), no "every pair acts", no rounds. Does it ever stop?
import itertools
def run(M,steps,key):
    M=[r[:] for r in M]; done=set(); news=set(map(tuple,M)); k=0
    for s in range(steps):
        n=len(M); av=[(i,j) for i in range(n) for j in range(i+1,n) if M[i][j] and (i,j) not in done]
        if not av: return s
        i,j=min(av,key=key); done.add((i,j)); r=[a^b for a,b in zip(M[i],M[j])]
        M=[row+[r[q]] for q,row in enumerate(M)]+[r+[0]]
    return None
c=stop=0
for n in range(2,5):
    E=list(itertools.combinations(range(n),2))
    for m in range(1,1<<len(E)):
        M=[[0]*n for _ in range(n)]
        for q,(i,j) in enumerate(E):
            if m>>q&1: M[i][j]=M[j][i]=1
        for key in (lambda p:p, lambda p:(p[1],p[0])): c+=1; stop+=run(M,40,key) is not None
print('runs',c,'that stopped within 40 single acts',stop)
