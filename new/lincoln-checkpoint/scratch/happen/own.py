# One x and one y. The rule "each thing meets the less deep before the deeper" (OwnStep): u may act with v when u has met, as the first of the two, every other that can be and is less deep than v, and v every other less deep than u.
# More acts never forbid an act, so the acts that can ever be done are one set. One act is left out for ever: does it run dry?
import sys
def kind(t): return t if isinstance(t,int) else K[t]
K={}; D={1:0,2:0}
def k(t): return K.get(t,t)
levels=[[1,2]]
def grow():
    T=[t for l in levels for t in l]; d=len(levels); new=[]
    for u in T:
        for v in T:
            if k(u)!=k(v) and max(D[u],D[v])==d-1:
                t=(u,v); K[t]=k(u)^k(v); D[t]=d; new.append(t)
    levels.append(new)
for _ in range(3): grow()
print('things that can be, by depth',[len(l) for l in levels])
def run(out,cap):
    done=set(); there={1,2}; can=[t for l in levels[:cap+1] for t in l]
    while True:
        new=[(u,v) for u in there for v in there if k(u)!=k(v) and (u,v) not in done and (u,v)!=out and (u,v) in D and D[(u,v)]<=cap
             and all((u,w) in done for w in can if D[w]<D[v] and k(w)!=k(u)) and all((v,w) in done for w in can if D[w]<D[u] and k(w)!=k(v))]
        if not new: return done
        for a in new: done.add(a); there.add(a)
for out in [None,(2,1),(1,2),(1,(1,2)),((2,1),2)]:
    r=run(out,3); print('left out',out,'| acts done, by depth of what they make',[sum(D[a]==d for a in r) for d in (1,2,3)])
