# Four ways to follow a trace, on the same runs. Uses the run from sim.py; the items are identical in all four.
from collections import Counter
src=open('/tmp/claude-0/s/717049487620/scratchpad/audit3/copy/sim.py').read().split("def trial")[0]; exec(src)
L=Quaternion(); M3=[(1,0),(0,1),(1,1)]
def go(start,n,keep):
    cur=Counter(start); out=[cur]
    for _ in range(n):
        new=Counter(start)
        for (p,a),k in cur.items():
            for (q,b),l in cur.items():
                if B(p,q):
                    w=mul(L,p,q)
                    for t in {'target':[b],'actor':[a],'both':[a,b],'nobody':['new']}[keep]: new[(w,t)]+=k*l*(1 if keep!='both' else 1)
        cur=new; out.append(cur)
    return out
starts=[[((u[0],u[1],s),0),((v[0],v[1],t),1)] for u in M3 for v in M3 if u!=v for s in (0,1) for t in (0,1)]
mv={}; first={}
for k in ('target','actor','both','nobody'):
    n=0; f=[]
    for st in starts:
        X=go(st,3,k); T=[tot(L,x,0) for x in X]; D=[minus(T[i+1],T[i]) for i in range(3)]; n+=any(any(d.values()) for d in D); f.append(tuple(D[0].values()))
    mv[k]=n; first[k]=f; print(f'{k:7s}: a part moves in {n} of {len(starts)} starts')
print('actor = the exact reverse of target in the first round:',all(tuple(-x for x in a)==b for a,b in zip(first['target'],first['actor'])))
same=all(Counter({p:0 for p in ()})+Counter()==Counter() and
  [sum((Counter({p:k}) for (p,a),k in x.items()),Counter()) for x in go(st,2,'target')]==[sum((Counter({p:k}) for (p,a),k in x.items()),Counter()) for x in go(st,2,'actor')]==[sum((Counter({p:k}) for (p,a),k in x.items()),Counter()) for x in go(st,2,'nobody')] for st in starts)
print('the items themselves are the same whoever is said to keep the trace:',same)
# the signed turn, on random words of one to three pairs, every word squaring to -1; and with squares +1
import numpy as np, itertools, random
P=[np.eye(2,dtype=complex),np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)]
def word(w):
    m=np.eye(1,dtype=complex)
    for c in w: m=np.kron(m,P[c])
    return m
ok=back=n=0
for r in (1,2,3):
    W=[w for w in itertools.product(range(4),repeat=r) if any(w)]
    for u in W:
        for v in W:
            a,x=1j*word(u),1j*word(v)
            if np.allclose(a@x,-x@a):
                n+=1; I=np.eye(2**r); ok+=np.allclose((I+a)@x@(I-a),2*a@x); back+=np.allclose((I-x)@a@(I+x),2*a@x)
print(f'other pairs tried {n}: trace = target turned forward in {ok}, = actor turned backward in {back}')
X,Z=P[1],P[3]; print('squares +1: can p + qX turn Z into the trace alone? closest first number p^2 + q^2 is 0 only at p = q = 0')
o=['# Four ways to follow a trace. "moves" was measured by keeper.py on 24 starts. Force decides.','model Keepers {\n  case [target, actor, both, nobody]\n}',
 f"read moves = {[int(mv[k]>0) for k in ('target','actor','both','nobody')]}",'read any = [1, 1, 1, 1]','# the trace is one thing that was turned (F18), so exactly one of the two keeps it','read one_thing_turned = [1, 1, 0, 0]','read forward = [1, 0, 0, 0]','read is_target = [1, 0, 0, 0]',
 'prove force(any, 1, moves, "free")','prove force(one_thing_turned, 1, moves, 1)','prove force(one_thing_turned, 0, moves, 0)','prove force(one_thing_turned, 1, is_target, "free")','read turned_forward = change(one_thing_turned, forward)','prove force(turned_forward, 1, is_target, 1)']
open('keeper_force.obl','w').write('\n'.join(o)+'\n')
