# single test used by the audit: J4 as worded ("two or more pairs, any joined start") vs start tables of rank 2 inside a bigger world.
from small import *
D={(i,j):0 for i in range(4) for j in range(4)}
# world = chain a-b-c-d, 16 things. Start = only a,b (joined). y ranges over all 16 things -> readings (a(y),b(y))
for S,nm in (((0,1),'a,b'),((0,1,2),'a,b,c')):
    n=len(S); E=[(i,j) for i in range(n) for j in range(i+1,n) if abs(S[i]-S[j])==1]
    adj=[2,5,10,4]; Bf=lambda u,v:sum(bin(adj[i]&v).count('1') for i in range(4) if u>>i&1)&1
    Y=sorted({sum(Bf(1<<S[i],y)<<i for i in range(n)) for y in range(16)}-{0})
    s=Sys(n,E,Y); m,f=s.bfs(); print('world of two pairs, joined start',nm,': different non-empty readings',len(Y),'| questions',m,'of',2**len(Y),'complete',f)
