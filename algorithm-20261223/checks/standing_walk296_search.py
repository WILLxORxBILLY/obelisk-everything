"""Search for the 296-step reversal-equivariant walk (Dec 24). Best result 134 of 135 orbits; no walk found.
The study's own certificate Mirror.obl attains 296 (see obl_walks.py). Self-contained. Usage: python3 -I standing_walk296_search.py SEED"""
import random, time, math, sys
import os as _os, sys as _sys; _sys.path.insert(0,_os.path.dirname(_os.path.abspath(__file__))); from standing_defs import *
nbr={x:[x^a for a in axes if B(a,x)] for x in range(1,256)}
Z=[x for x in range(1,256) if c(x)==0]; O=[x for x in range(1,256) if c(x)==1]
assert all(c(R(x))==c(x) for x in range(256)) and all((R(y) in nbr[R(x)]) for x in range(1,256) for y in nbr[x])
mid={}
for z1 in Z:
    for o in nbr[z1]:
        for z2 in nbr[o]:
            if z2!=z1 and c(z2)==0: mid.setdefault((z1,z2),set()).add(o)
adj={z:[b for (a,b) in mid if a==z] for z in Z}
orb=lambda x:min(x,R(x))
ZO=sorted({orb(z) for z in Z}); OO=sorted({orb(o) for o in O})
H=74
def full(seq): return seq+[R(z) for z in seq]
def valid(seq):
    f=full(seq); return all((f[k],f[(k+1)%len(f)]) in mid for k in range(len(f)))
def score(seq):
    zc=len({orb(z) for z in seq})
    f=full(seq)
    steps=[(f[k],f[k+1]) for k in range(H)]
    match={}
    def aug(si,seen):
        for o in {orb(o) for o in mid[steps[si]]}:
            if o in seen: continue
            seen.add(o)
            if o not in match or aug(match[o],seen): match[o]=si; return True
        return False
    for si in range(H): aug(si,set())
    return zc+len(match), zc, len(match), match
def init():
    while True:
        z0=random.choice(Z); seq=[z0]
        for _ in range(H-2): seq.append(random.choice(adj[seq[-1]]))
        ends=[z for z in adj[seq[-1]] if (z,R(z0)) in mid]
        if ends: seq.append(random.choice(ends)); return seq
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
target=len(ZO)+len(OO); t0=time.time(); best=0; found=None
while time.time()-t0<1300 and not found:
    seq=init(); S=score(seq)[0]; T=2.0
    for it in range(40000):
        L=random.choice((1,1,2,3,4)); k=random.randrange(H-L+1) if L<H else 0
        f=full(seq)
        prev=f[k-1] if k>0 else R(seq[H-1])
        nxt=f[k+L] if k+L<len(f) else R(seq[0])
        path=None
        for _ in range(30):
            p=[prev]; ok=True
            for step in range(L):
                opts=adj[p[-1]] if step<L-1 else [z for z in adj[p[-1]] if (z,nxt) in mid]
                if not opts: ok=False; break
                p.append(random.choice(opts))
            if ok: path=p[1:]; break
        if not path or path==seq[k:k+L]: continue
        new=seq[:k]+path+seq[k+L:]
        if k==0 and not ((R(new[H-1]),new[0]) in mid): continue
        S2=score(new)[0]
        if S2>=S or random.random()<math.exp((S2-S)/T):
            seq,S=new,S2; best=max(best,S)
            if S==target: found=seq; break
        T=max(0.05,T*0.9998)
if found:
    _,zc,mc,match=score(found); f=full(found)
    sm={}
    for o,si in match.items():
        mids=[m for m in mid[(f[si],f[si+1])] if orb(m)==o]; sm[si]=mids[0]
    walk=[]
    for k in range(2*H):
        si=k%H; a,b=f[k],f[(k+1)%(2*H)]
        if k<H: m=sm.get(si,min(mid[(a,b)]))
        else: m=R(sm.get(si,min(mid[(f[si],f[si+1])])))
        walk+=[a,m]
    legal=all(walk[(i+1)%len(walk)] in nbr[walk[i]] for i in range(len(walk)))
    equiv=all(walk[(i+H*2)%len(walk)]==R(walk[i]) for i in range(len(walk)))
    print("found: length",len(walk),"distinct",len(set(walk)),"legal",legal,"reversal-equivariant (half-period shift = R):",equiv,"repeats",len(walk)-len(set(walk)),"J uses",sum(1 for i in range(len(walk)) if walk[i]^walk[(i+1)%len(walk)]==0x81))
    open('standing_walk296_found.txt','w').write(' '.join(map(str,walk)))
else:
    print("no equivariant 296-walk found; best score",best,"of",target,"(not a disproof)")
