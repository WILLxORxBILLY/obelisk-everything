import random, time
exec(open('/tmp/claude-0/s/756915953289/scratchpad/rep2/standing.py').read().split("print(")[0])
nbr={x:[x^a for a in axes if B(a,x)] for x in range(1,256)}
Z=[x for x in range(1,256) if c(x)==0]; O=[x for x in range(1,256) if c(x)==1]
mid={}
for z1 in Z:
    for o in nbr[z1]:
        for z2 in nbr[o]:
            if z2!=z1 and c(z2)==0: mid.setdefault((z1,z2),set()).add(o)
adj={z:set(b for (a,b) in mid if a==z) for z in Z}
sym=all((b,a) in mid for (a,b) in mid)
degs=sorted(len(adj[z]) for z in Z)
print("zero graph symmetric:",sym,"degrees min/median/max:",degs[0],degs[len(degs)//2],degs[-1])
def posa(seed,limit):
    random.seed(seed); t0=time.time()
    path=[random.choice(Z)]; inpath={path[0]}
    while time.time()-t0<limit:
        end=path[-1]
        free=[v for v in adj[end] if v not in inpath]
        if free:
            v=random.choice(free); path.append(v); inpath.add(v)
            if len(path)==len(Z) and path[0] in adj[path[-1]]: return path
            continue
        if len(path)==len(Z) and path[0] in adj[end]: return path
        # rotation: pick neighbour path[i] of end, reverse the tail after i
        cands=[i for i,v in enumerate(path[:-1]) if v in adj[end]]
        i=random.choice(cands); path=path[:i+1]+path[i+1:][::-1]
    return None
def cover(cyc):
    steps=[(cyc[i],cyc[(i+1)%len(cyc)]) for i in range(len(cyc))]
    match={}
    def aug(si,seen):
        for o in mid[steps[si]]:
            if o in seen: continue
            seen.add(o)
            if o not in match or aug(match[o],seen): match[o]=si; return True
        return False
    for si in range(len(steps)): aug(si,set())
    return match,steps
t0=time.time(); tries=0; best=0
while time.time()-t0<200:
    tries+=1; cyc=posa(tries,5)
    if not cyc: continue
    match,steps=cover(cyc); best=max(best,len(match))
    if len(match)==len(O):
        sm={si:o for o,si in match.items()}
        walk=[]
        for si,(a,b) in enumerate(steps): walk+=[a, sm.get(si, min(mid[(a,b)]))]
        legal=all(walk[(i+1)%len(walk)] in nbr[walk[i]] for i in range(len(walk)))
        print("found: closed walk of length",len(walk),"visiting",len(set(walk)),"profiles; every step an active turn:",legal,"; repeats beyond 255:",len(walk)-len(set(walk)))
        break
else:
    print("no covering 270-walk found in",tries,"Hamiltonian cycles; best covered",best,"of 120 (not a disproof)")
