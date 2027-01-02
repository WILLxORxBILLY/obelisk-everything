from start_kept import *
S,B,cnt=meanings(4,[(0,1),(1,2),(2,3)]); S=[s for s in S if s]; rep={}
name={}
import itertools
adj=[0b10,0b101,0b1010,0b100]
row=lambda c: sum((bin(adj[j]&c).count('1')&1)<<j for j in range(4))
for c in range(1,16): name[row(c)]=''.join('abcd'[i] for i in range(4) if c>>i&1)
x0=dict(zip(S,[1,1,0,2,0,1,1,0,0,0])); P={w:[(u,w^u) for u in S if B(u,w)] for w in S}
x=x0
for t in range(8):
    print('round',t,{name[w]:x[w] for w in S} if t<4 else '', 'worst across',name[S[0]],'=',worst(x,S[0],S,B) if min(x.values()) and t<4 else (float(worst(x,S[0],S,B)) if min(x.values()) else 'infinite'))
    x={w:x0[w]+sum(x[u]*x[v] for u,v in P[w]) for w in S}
