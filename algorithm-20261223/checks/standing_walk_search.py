# Search used to find standing_walk270.txt (Dec 24). It reads standing.py and walk270b.py from the scratch folder where it was run; kept here as a record of method, not as a check.
import random, time, math
exec(open('/tmp/claude-0/s/756915953289/scratchpad/rep2/walk270b.py').read().split("t0=time.time(); tries=0")[0])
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
    open('/tmp/claude-0/s/756915953289/scratchpad/rep2/walk270.txt','w').write(' '.join(map(str,walk)))
else:
    print("no covering walk found; best coverage",bestS,"of 120 (not a disproof)")
