import random
# triangular net, six ways and standing; any act at a place that keeps number and sum of ways, drawn by chance; also 0,0 <-> a,-a . no limit on how many at a place
W=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(0,0)]; q=lambda a,b:a[0]*b[0]+a[1]*b[1]+(a[0]*b[1]+a[1]*b[0])/2; add=lambda a,b:(a[0]+b[0],a[1]+b[1]); rng=random.Random(3)
def act(vs):
    vs=list(vs)
    for _ in range(4):
        if len(vs)<2: break
        i,j=rng.sample(range(len(vs)),2); s=add(vs[i],vs[j]); opt=[(a,b) for a in W for b in W if add(a,b)==s]; vs[i],vs[j]=rng.choice(opt)
    return vs
bad=0; grow=0; runs=300; still=0
for r in range(runs):
    N=rng.randint(2,7); P=[(rng.randint(-1,1),rng.randint(-1,1)) for _ in range(N)]; V=[rng.choice(W+[(0,0)]*4) for _ in range(N)]
    def pace(P,V): S=(sum(p[0] for p in P),sum(p[1] for p in P)); M=(sum(v[0] for v in V),sum(v[1] for v in V)); return N*sum(q(p,v) for p,v in zip(P,V))-q(S,M)
    a=pace(P,V)
    for t in range(200):
        pl={}
        for i,p in enumerate(P): pl.setdefault(p,[]).append(i)
        for ids in pl.values():
            for i,v in zip(ids,act([V[i] for i in ids])): V[i]=v
        P=[add(p,v) for p,v in zip(P,V)]; b=pace(P,V); d=sum(q((V[i][0]-V[j][0],V[i][1]-V[j][1]),)*2 if False else q((V[i][0]-V[j][0],V[i][1]-V[j][1]),(V[i][0]-V[j][0],V[i][1]-V[j][1])) for i in range(N) for j in range(i)); bad+=abs(b-a-d)>1e-9 or d<0; a=b
    far=max(q((p[0]-o[0],p[1]-o[1]),(p[0]-o[0],p[1]-o[1])) for p in P for o in P)**.5; same=len(set(V))==1; grow+=far>20; still+=same
print("runs",runs,"beats 200, with things that stand, start and stop; law broken",bad,"times; ended more than 20 links apart:",grow,"; ended all alike in their way:",still,"; neither:",runs-grow-still if grow+still<=runs else 0)
