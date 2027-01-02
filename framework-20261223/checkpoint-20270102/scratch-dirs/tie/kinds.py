# The kinds of tie.py are told apart by one thing: on each loop, how many arrows go one way round less how many go the other. And the three rows of step 262.
import itertools
def nets():
    yield 'ring of three',3,[(0,1),(1,2),(2,0)]
    for n in (4,5,6): yield 'ring of %d'%n,n,[(i,(i+1)%n) for i in range(n)]
    yield 'four, all touching',4,list(itertools.combinations(range(4),2))
    yield 'two rings of four',6,[(0,1),(1,2),(3,4),(4,5),(0,3),(1,4),(2,5)]
    # all nets that hang together on five parts
    P=list(itertools.combinations(range(5),2))
    for r in range(4,8):
        for E in itertools.combinations(P,r):
            c={0}
            for _ in E:
                for a,b in E:
                    if a in c or b in c: c|={a,b}
            if len(c)==5: yield None,5,list(E)
def loops(n,E):
    adj={}
    for i,(a,b) in enumerate(E): adj.setdefault(a,[]).append((b,i,1)); adj.setdefault(b,[]).append((a,i,-1))
    out=[]
    def go(s,v,seen,path):
        for w,i,d in adj[v]:
            if w==s and len(path)>1 and i!=path[0][0]: out.append(path+[(i,d)])
            elif w>s and w not in seen: go(s,w,seen|{w},path+[(i,d)])
    for s in range(n): go(s,s,{s},[])
    return out
bad=tot=0
for name,n,E in nets():
    L=loops(n,E)
    turn=lambda o: tuple(sum(d*(1-2*o[i]) for i,d in l) for l in L)
    inc=[[i for i,e in enumerate(E) if p in e] for p in range(n)]
    good=[o for o in itertools.product((0,1),repeat=len(E)) if all(abs(t)<len(l) for t,l in zip(turn(o),L))]
    seen={}; k=0
    for o in good:
        if o in seen: continue
        k+=1; seen[o]=k; Q=[o]
        while Q:
            q=Q.pop()
            for p in range(n):
                if all((E[i][0]==p)==(q[i]==0) for i in inc[p]):
                    r=tuple(1-x if i in inc[p] else x for i,x in enumerate(q))
                    if r not in seen: seen[r]=k; Q.append(r)
    by={}
    for o in good: by.setdefault(turn(o),set()).add(seen[o])
    tot+=1; bad+=not(len(by)==k and all(len(v)==1 for v in by.values()))
    if name: print(name,'kinds',k,'told apart by the loops',len(by)==k)
print('nets tried',tot,'where the loops do not tell the kinds',bad)
rank={o:tuple(0 if o.index(a)<o.index(b) else 1 for a,b in [(0,1),(1,2),(2,0)]) for o in itertools.permutations(range(3))}
k={}
for o,x in rank.items(): k.setdefault(sum(1-2*b for b in x),[]).append(o)
print('three rows that all touch, orders by kind',list(k.values()))
