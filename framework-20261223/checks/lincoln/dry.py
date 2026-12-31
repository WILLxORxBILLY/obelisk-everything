# One x and one y, rule OwnStep, one act left out for ever. All acts that can ever be done, with no cut in depth: things up to 3 deep are listed (92), and the run is let go on to things 4 deep and more; it stops by itself.
K={1:1,2:2}; D={1:0,2:0}; ALL=[[1,2]]
for d in range(1,4):
    T=[t for l in ALL for t in l]; new=[(u,v) for u in T for v in T if K[u]!=K[v] and max(D[u],D[v])==d-1]
    for t in new: K[t]=K[t[0]]^K[t[1]]; D[t]=d
    ALL.append(new)
less=lambda b:[t for l in ALL[:b] for t in l]
def run(out):
    done=set(); there=[1,2]; met={}
    def ok(u,v):
        a,b=D[v],D[u]
        assert a<=4 and b<=4
        return all((u,w) in done for w in less(a) if K[w]!=K[u]) and all((v,w) in done for w in less(b) if K[w]!=K[v])
    while True:
        new=[(u,v) for u in there for v in there if K[u]!=K[v] and (u,v)!=out and (u,v) not in done and ok(u,v)]
        if not new: return done
        for a in new: K[a]=K[a[0]]^K[a[1]]; D[a]=1+max(D[a[0]],D[a[1]]); done.add(a); there.append(a)
for out in [(2,1),(1,2),(1,(1,2)),(2,(2,1)),(1,(2,1)),((1,2),1),((2,1),2)]:
    r=run(out); print('left out',out,'acts till nothing more can be done',len(r),'deepest maker',max(D[a]-1 for a in r))
