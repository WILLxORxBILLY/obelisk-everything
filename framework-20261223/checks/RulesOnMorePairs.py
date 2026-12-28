"""Step 104 on more pairs. Python standard library only. Agent-written, Dec 28, 2026.
A rule reads a made thing [u, v] as W(u) + W(v) + b(meaning u, meaning v). Two rules are the same when they differ by a function c of the meaning,
c(p) + c(r) + c(p + r): that changes no comparison of two things with one meaning. Which rules stay the same under every turn? The count is linear
algebra over two values: 2^0 is the empty rule alone, 2^1 is the empty rule and one more."""
import itertools,random
def rank_space(rows):   # basis over F2, rows as ints
    B={}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in B: r^=B[h]
            else: B[h]=r; break
    return B
def solve(points,add,other,gens):
    pairs=[(p,r) for p in points for r in points if other(p,r)]; ix={pr:i for i,pr in enumerate(pairs)}; n=len(pairs)
    C=rank_space([sum(1<<ix[(p,r)] for p,r in pairs if (p==a)^(r==a)^(add(p,r)==a)) for a in points])
    # b stays the same when g.b + b lies in C for every turn g: the kernel of b -> (g.b + b mod C) over all g
    for h in sorted(C): 
        for k in C:
            if k!=h and C[k]>>h&1: C[k]^=C[h]
    cols=[]
    for i,(p,r) in enumerate(pairs):
        v=0
        for j,g in enumerate(gens):
            w=(1<<i)^(1<<ix[(g[p],g[r])]); 
            for h in C:
                if w>>h&1: w^=C[h]
            v|=w<<(j*n)
        cols.append(v)
    # the kernel itself: which rules they are
    base={}; ker=[]
    for i,v in enumerate(cols):
        w=1<<i
        while v:
            h=v.bit_length()-1
            if h in base: v^=base[h][0]; w^=base[h][1]
            else: base[h]=(v,w); break
        if not v: ker.append(w)
    left=[]; K=dict(C)
    for w in ker:
        r=w
        while r:
            h=r.bit_length()-1
            if h in K: r^=K[h]
            else: K[h]=r; left.append(w); break
    # does the rule tell [u, v] from [v, u]? on every pair, on none, or on some
    tells=[sorted({(w>>ix[(p,r)]&1)^(w>>ix[(r,p)]&1) for p,r in pairs}) for w in left]
    return n,len(C),tells,len(left)
def frame(k):
    N=1<<(2*k); B=lambda a,b: sum((a>>2*i&1)&(b>>2*i+1&1)^(a>>2*i+1&1)&(b>>2*i&1) for i in range(k))%2
    pts=list(range(1,N))
    return pts,B
for k in (1,2,3):
    pts,B=frame(k); gens=[{p:(p^a if B(p,a) else p) for p in pts} for a in pts]; 
    if k==3: random.seed(1); gens=random.sample(gens,12)  # fewer turns can only leave more rules
    n,c,ker,ans=solve(pts,lambda a,b:a^b,lambda a,b:B(a,b)==1,gens); print(k,'pair(s), all meanings alike:',n,'ordered other pairs; rules that stay the same: 2 ^',ans,'| the one that is not empty tells [u, v] from [v, u] on every pair:',ker==[[1]]); assert ans==1 and ker==[[1]]
# charged meanings only, turns by charged ones, starts of bare pairs
for k in (1,2,3):
    pts,B=frame(k); q={0:0}
    for p in range(1,1<<2*k): q[p]=sum((p>>2*i&3)!=0 for i in range(k))%2
    ch=[p for p in pts if q[p]]; gens=[{p:(p^a if B(p,a) else p) for p in ch} for a in ch]
    if k==3: gens=gens[:20]
    n,c,ker,ans=solve(ch,lambda a,b:a^b,lambda a,b:B(a,b)==1,gens); print(k,'bare pair(s), charged meanings only:',len(ch),'charged;',n,'ordered other pairs; rules that stay the same: 2 ^',ans); assert ans==(2 if k==2 else 1) and (k==2 or ker==[[1]])
# one pair by hand: 64 rules
P=[(1,2),(2,1),(2,3),(3,2),(3,1),(1,3)]; perms=[dict(zip((1,2,3),s)) for s in itertools.permutations((1,2,3))]
good=[b for b in itertools.product((0,1),repeat=6) if all(len({b[i]^b[P.index((g[p],g[r]))] for i,(p,r) in enumerate(P)})==1 for g in perms)]; print('one pair, all 64 rules, bits on xy, yx, yz, zy, zx, xz:',good); assert len(good)==4
sw={1:2,2:1,3:3}; print('only the swap of x and y:',sum(len({b[i]^b[P.index((sw[p],sw[r]))] for i,(p,r) in enumerate(P)})==1 and b[0]!=b[1] for b in itertools.product((0,1),repeat=6)),'rules tell [x,y] from [y,x], counted with both names for +')
