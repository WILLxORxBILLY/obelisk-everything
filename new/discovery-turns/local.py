from bank import *
from roots import *
from itertools import combinations
import os
x=min(axes)
I=[g for g in L if x in g]
F=[g for g in L if x not in g]
inside=frozenset.union(*I)
outside=sorted(set(A)-inside)
rep=lambda v:min(v,v^x)
W=sorted({rep(v) for v in inside-{x}})
P={x:bytes(V)};todo=deque([x])
while todo:
    v=todo.popleft()
    for t in turns:
        if t[v] not in P:P[t[v]]=P[v].translate(t);todo.append(t[v])
assert set(P)==set(axes)
inv={v:bytes(map(p.index,V)) for v,p in P.items()}
generators={p.translate(t).translate(inv[t[v]]) for v,p in P.items() for t in turns}
assert all(g[x]==x for g in generators)
maps=sorted({bytes(rep(g[v]) for v in V) for g in generators})
def local(g,sel):
    valid=set()
    for s in combinations(g-{x},4-sel):
        if len(span(set(s)|({x} if sel else set())))==16:valid.add(bytes(sorted(map(rep,s))))
    return valid
def project(sel):
    rows=[]
    for g in I:
        plane=set(map(rep,g-{x}))
        r=[]
        for s in sorted(local(g,sel)):
            yes=sum(1<<(3*v+s.count(v)) for v in plane)
            no=sum(7<<(3*v) for v in plane)^yes
            r.append((yes,no))
        rows.append(r)
    print('patterns',Counter(map(len,rows)))
    states=set()
    def join(R,b):
        if not R:
            states.add(bytes(v for v in W for j in (1,2) if (b>>(3*v+j))&1 for _ in range(j)))
            return
        index=min(range(len(R)),key=lambda i:len(R[i]))
        for yes,no in R[index]:
            Q=[]
            for row in R:
                if row is R[index]:continue
                ok=[z for z in row if not z[0]&no]
                if not ok:break
                Q.append(ok)
            else:join(Q,b|yes)
    join(rows,0)
    print('all projections',len(states))
    while states:
        s=min(states)
        orb={s};todo=deque([s])
        while todo:
            u=todo.popleft()
            for t in maps:
                v=bytes(sorted(u.translate(t)))
                if v not in orb:orb.add(v);todo.append(v)
        assert orb<=states
        states-=orb
        yield s,len(orb)
if __name__=='__main__':
    for sel in [1,0]:
        for s,n in project(sel):
            print(sel,s.hex(),n,len(set(s)))
