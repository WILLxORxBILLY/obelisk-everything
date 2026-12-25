"""Search that found standing_walk270.txt (Dec 24): Hamiltonian cycles on the colour-zero states, then a coverage
local search. Self-contained; writes standing_walk270_found.txt in the current folder if it finds a walk. About 25 minutes."""
import random, time, math
import random, time
import os as _os, sys as _sys; _sys.path.insert(0,_os.path.dirname(_os.path.abspath(__file__))); from standing_defs import *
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

def score(cyc):
    m,_=cover(cyc); return len(m)
random.seed(7); t0=time.time(); best=None; bestS=-1; found=None
while time.time()-t0<1500 and not found:
    cyc=None
    while not cyc: cyc=posa(random.randint(0,10**9),5)
    S=score(cyc); T=1.0
    for it in range(60000):
        n=len(cyc); i,j=sorted(random.sample(range(n),2))
        if j-i<2: continue
        a,b,c_,d=cyc[i],cyc[i+1],cyc[j],cyc[(j+1)%n]
        if c_ in adj[a] and d in adj[b]:
            new=cyc[:i+1]+cyc[i+1:j+1][::-1]+cyc[j+1:]
            S2=score(new)
            if S2>=S or random.random()<math.exp((S2-S)/T):
                cyc,S=new,S2
                if S>bestS: bestS=S
                if S==len(O): found=cyc; break
        T=max(0.05,T*0.9999)
if found:
    match,steps=cover(found); sm={si:o for o,si in match.items()}
    walk=[]
    for si,(a,b) in enumerate(steps): walk+=[a, sm.get(si, min(mid[(a,b)]))]
    legal=all(walk[(k+1)%len(walk)] in nbr[walk[k]] for k in range(len(walk)))
    print("found: closed walk of length",len(walk),"visiting",len(set(walk)),"of 255 profiles; every step an active turn:",legal,"; visits beyond 255:",len(walk)-len(set(walk)))
    open('standing_walk270_found.txt','w').write(' '.join(map(str,walk)))
else:
    print("no covering walk found; best coverage",bestS,"of 120 (not a disproof)")
