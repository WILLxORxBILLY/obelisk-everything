# every order in which each start thing acts once: how many different motions, up to a change of names by acts? Told by the full list of traces of powers, and by the period.
import sys,itertools,random; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p458')
import numpy as np
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/p458/byitself.py').read(); exec(src[:src.index("W={")])
def sig(w,order):
    d=w[0].shape[0]; U=np.eye(d,dtype=complex)
    for i in order: U=(np.eye(d)+w[i])@U
    U=U/np.sqrt(2)**len(order); P=U.copy(); t=[]; per=None
    for k in range(1,400):
        if k<13: t.append(complex(round(P.trace().real,6)+0,round(P.trace().imag,6)+0))
        if per is None and abs(P-P[0,0]*np.eye(d)).max()<1e-9: per=k
        P=P@U
        if per and k>13: break
    return tuple(t),per
Ws={'row of 4':tree([(i,i+1) for i in range(3)],4),'star of 3':tree([(0,1),(0,2),(0,3)],4),'E6':tree([(0,1),(0,2),(2,3),(0,4),(4,5)],6),'E7':tree([(0,1),(0,2),(2,3),(0,4),(4,5),(5,6)],7),'E8':tree([(0,1),(0,2),(2,3),(0,4),(4,5),(5,6),(6,7)],8),'E10':tree([(0,1),(0,2),(2,3),(0,4),(4,5),(5,6),(6,7),(7,8),(8,9)],10),'ring of 3':[[1,2],[0,2],[0,1]],'ring of 4':[[1,3],[0,2],[1,3],[0,2]],'ring of 5':[[1,4],[0,2],[1,3],[2,4],[3,0]],'five each other':[[j for j in range(5) if j!=i] for i in range(5)]}
R=random.Random(1)
for nm,adj in Ws.items():
    w=start(adj); n=len(w); O=list(itertools.permutations(range(n))) if n<=6 else [R.sample(range(n),n) for _ in range(150)]
    S={}; [S.setdefault(sig(w,o),0) for o in O]; print(nm,': orders tried',len(O),'; different motions',len(S),'; beats until it comes back',sorted({s[1] for s in S},key=lambda v:v or 0))
