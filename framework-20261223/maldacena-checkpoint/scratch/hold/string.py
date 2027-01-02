# a string on whole places (Chopard's kind of rule, rebuilt from the discrete wave law, not from the paper's text): every second bead jumps to the mirror image of its place in the middle between its two neighbours; then the others. Ends mirror about the place at a rest gap from the one neighbour.
import random
g=4
def half(q,par):
    n=len(q); r=q[:]
    for i in range(par,n,2):
        if i==0: r[i]=2*(q[1]-g)-q[0]
        elif i==n-1: r[i]=2*(q[-2]+g)-q[-1]
        else: r[i]=q[i-1]+q[i+1]-q[i]
    return r
def full(q): return half(half(q,0),1)
rng=random.Random(3); worst=0
for n in (5,9,21):
    q=[g*i+rng.choice((-1,0,1)) for i in range(n)]; s=q[:]; L=[]; mom=set(); en=set(); minus=0
    for t in range(4000):
        a=half(q,0); b=half(a,1)
        # mass 1 inside, 1/2 at the ends (they have one spring only): kept sums
        m=[1 if i in (0,n-1) else 2 for i in range(n)]
        mom.add(sum(m[i]*(b[i]-q[i]) for i in range(n)))
        en.add(sum((a[i+1]-a[i]-g)**2 for i in range(n-1))); en.add(sum((q[i+1]-q[i]-g)**2 for i in range(n-1)))
        minus+=any(b[i+1]<=b[i] for i in range(n-1)); L.append(b[-1]-b[0]); q=b
    r=q[:]
    for t in range(4000): r=half(half(r,1),0)
    print(f"{n} beads: length {min(L)}..{max(L)} (rest {g*(n-1)}), moved {q[0]-s[0]} in 4000 beats, sum of steps over a beat {sorted(mom)[:3]} ({len(mom)} values), stretch squared summed {len(en)} value(s), out of order {minus} beats, run back gives the start: {r==s}")
