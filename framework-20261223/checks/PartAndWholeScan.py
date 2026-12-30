"""Step 182, second road. A row of 8 items; all things up to 3 deep; every thing kept with its makers. For each thing u and each whole v that has u as a part: how far the places of v
are from the places of u, against 2^t - 2^s (s, t the depths of u and v), and the longest line of makers from u to v, against t - s. Then: the change of size against the links, and how many things lie between a part and a whole.
Python standard library only. Agent-written, Dec 30, 2026."""
n,B=8,3; T=[(i,i+1) for i in range(n)]; ex=[(i,i+1) for i in range(n)]; dep=[0]*n; kids=[[] for _ in range(n)]; done=set(); made=[]
for b in range(1,B+1):
    by={}
    for i,(p,q) in enumerate(T): by.setdefault(p,[]).append(i); by.setdefault(q,[]).append(i)
    for i,j in [(i,j) for l in by.values() for i in l for j in l if len(set(T[i])&set(T[j]))==1 and (i,j) not in done]:
        done.add((i,j)); made.append((i,j)); k=len(T); T.append(tuple(sorted(set(T[i])^set(T[j])))); ex.append((min(ex[i][0],ex[j][0]),max(ex[i][1],ex[j][1]))); dep.append(b); kids.append([]); kids[i].append(k); kids[j].append(k)
far={}; steps={}; pairs=0
for u in range(len(T)):
    if dep[u]==B: continue
    best={u:0}; order=[u]; seen={u}
    for x in order:
        for y in kids[x]:
            if y not in seen: seen.add(y); order.append(y)
    for x in sorted(order,key=lambda i:dep[i]):
        for y in kids[x]: best[y]=max(best.get(y,0),best[x]+1)
    for v,l in best.items():
        if v==u: continue
        pairs+=1; k=max(ex[u][0]-ex[v][0],ex[v][1]-ex[u][1]); s,t=dep[u],dep[v]
        assert k<=2**t-2**s and l<=t-s
        far[s,t]=max(far.get((s,t),0),k); steps[s,t,k]=max(steps.get((s,t,k),0),l)
print(len(T),'things,',pairs,'pairs of a part and a whole')
for (s,t),k in sorted(far.items()): print('part of depth',s,', whole of depth',t,': greatest distance',k,', 2^t - 2^s =',2**t-2**s,'| longest line for each distance:',[steps.get((s,t,j)) for j in range(k+1)])
assert all(far[s,t]==2**t-2**s for s,t in far)
siz=[1]*n; parts=[frozenset([i]) for i in range(n)]      # sizes, and what went into each thing
for i,j in made: siz.append(siz[i]+siz[j]); parts.append(parts[i]|parts[j]|{len(parts)})
assert not any(max(ex[u][0]-ex[v][0],ex[v][1]-ex[u][1])>siz[v]-siz[u] for v in range(len(T)) for u in parts[v]); print('never more links than the change of size')
acc={}
for v in range(len(T)):
    if dep[v]==3:
        for u in parts[v]:
            if dep[u]==0: acc.setdefault(max(ex[u][0]-ex[v][0],ex[v][1]-ex[u][1]),[]).append(sum(1 for w in parts[v] if w not in (u,v) and u in parts[w]))
print('things between a start item and a whole 3 deep, mean for each distance:',{k:round(sum(a)/len(a),2) for k,a in sorted(acc.items())},'| flat measure 7^2 - k^2:',{k:49-k*k for k in sorted(acc)})
