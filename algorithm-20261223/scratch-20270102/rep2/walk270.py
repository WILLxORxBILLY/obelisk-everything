import random, sys, time
exec(open('/tmp/claude-0/s/756915953289/scratchpad/rep2/standing.py').read().split("print(")[0])
nbr={x:[x^a for a in axes if B(a,x)] for x in range(1,256)}
Z=[x for x in range(1,256) if c(x)==0]; O=[x for x in range(1,256) if c(x)==1]
# zero graph: z1 -> z2 via a one-vertex o with z1 - o - z2 legal steps (directed: active turn from z1 to o, then from o to z2)
mid={}
for z1 in Z:
    for o in nbr[z1]:
        for z2 in nbr[o]:
            if z2!=z1 and c(z2)==0: mid.setdefault((z1,z2),set()).add(o)
adj={z:sorted({b for (a,b) in mid if a==z}) for z in Z}
def search(seed,limit):
    random.seed(seed); start=Z[0]; path=[start]; used={start}; t0=time.time()
    sys.setrecursionlimit(10000)
    def rec():
        if time.time()-t0>limit: return False
        cur=path[-1]
        if len(path)==len(Z):
            return (cur,start) in mid
        cands=[v for v in adj[cur] if v not in used]
        cands.sort(key=lambda v:(sum(1 for w in adj[v] if w not in used),random.random()))
        for v in cands:
            path.append(v); used.add(v)
            if rec(): return True
            path.pop(); used.discard(v)
        return False
    return path if rec() else None
def cover(cycle):
    # choose a middle one-vertex for each step so that all 120 ones are covered: bipartite matching steps -> ones, then fill
    steps=[(cycle[i],cycle[(i+1)%len(cycle)]) for i in range(len(cycle))]
    match={}
    def aug(si,seen):
        for o in mid[steps[si]]:
            if o in seen: continue
            seen.add(o)
            if o not in match or aug(match[o],seen): match[o]=si; return True
        return False
    for si in range(len(steps)): aug(si,set())
    return len(match),steps,match
found=None
for seed in range(40):
    cyc=search(seed,8)
    if cyc:
        covered,steps,match=cover(cyc)
        if covered==len(O): found=(cyc,steps,match); break
if found:
    cyc,steps,match=found; step_mid={si:o for o,si in match.items()}
    walk=[]
    for si,(a,b) in enumerate(steps): walk+= [a, step_mid.get(si, next(iter(mid[(a,b)])))]
    legal=all(walk[(i+1)%len(walk)] in nbr[walk[i]] for i in range(len(walk)))
    print("found a closed walk of length",len(walk),"visiting",len(set(walk)),"of 255 profiles; every step an active turn:",legal)
else:
    print("no 270-walk found by this search within the limit (not a disproof)")
