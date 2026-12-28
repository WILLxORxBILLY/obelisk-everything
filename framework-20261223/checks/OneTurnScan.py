"""What one turn does to a full silent set (step 72). Plain Python.
n planes; a word is 2 bits for each plane, packed in one number: 00 neither, 01 u, 10 v, 11 u+v."""
import itertools,random
from collections import Counter
pc=lambda x:bin(x).count('1')
def setup(n):
    lo=sum(1<<(2*i) for i in range(n))
    B=lambda a,b:pc((a&lo)&((b>>1)&lo))+pc(((a>>1)&lo)&(b&lo))&1
    size=lambda a:pc((a|a>>1)&lo)
    return B,size
def full_sets(n):               # every set of members that cannot be enlarged, as a span; each is made once
    B,size=setup(n);R=[a for a in range(1,4**n) if size(a)%2==0];out=[]
    def rec(sp,c,last):
        s=set(sp);nxt=[r for r in c if r not in s]
        if not nxt: out.append(tuple(sp));return
        for v in nxt:
            if v>last:
                new=[x^v for x in sp]
                if min(new)==v: rec(sp+new,[r for r in nxt if not B(r,v)],v)
    rec([0],R,0);return out
def left(n,sp):                 # words silent to every member, with the members divided out
    B,size=setup(n);g=[x for x in sp if x];cl={}
    for a in range(4**n):
        if not any(B(a,x) for x in g):
            m=min(a^x for x in sp);cl.setdefault(m,[]).append(a)
    cl.pop(0);return cl
def turn(B,a,sp): return tuple(sorted(x^a if B(a,x) else x for x in sp))
def differ(p,q): return (len(p)//len(set(p)&set(q))).bit_length()-1
def kept(sp):                     # every way to taken out of one independent member
    g=[];s={0}
    for x in sp:
        if x not in s: g.append(x);s|={x^y for y in s}
    for mask in range(1,2**len(g)):
        K=[]
        for c in range(2**len(g)):
            if pc(c&mask)%2==0:
                v=0
                for i in range(len(g)):
                    if c>>i&1: v^=g[i]
                K.append(v)
        yield K
rng=random.Random(4)
for n in(2,3,4,5):
    B,size=setup(n);F=[tuple(sorted(s)) for s in full_sets(n)];FS=set(F);act=[a for a in range(1,4**n) if size(a)%2]
    # 1. one turn changes one member, or none
    for sp in (F if n<4 else rng.sample(F,30 if n==4 else 6)):
        for a in act:
            t=turn(B,a,sp);assert t in FS and differ(sp,t)==(1 if any(B(a,x) for x in sp) else 0)
    # 2. least number of turns = members that differ: some turn always settles one difference, and none settles two
    far=0
    for _ in range(400 if n<5 else 120):
        p,q=rng.choice(F),rng.choice(F);d=differ(p,q);far=max(far,d)
        if d:
            f,g=next((f,g) for f in p for g in q if f not in q and g not in p and B(f,g))
            assert (f^g) in set(act) and differ(turn(B,f^g,p),q)==d-1
        assert all(abs(differ(turn(B,a,p),q)-d)<=1 for a in rng.sample(act,min(len(act),25)))
    # 3. taken out of one member
    fill=Counter();acts=Counter()
    for sp in (F if n<4 else rng.sample(F,25 if n==4 else 6)):
        for K in kept(sp):
            sil=[a for a in range(4**n) if not any(B(a,x) for x in K)];cl={min(a^x for x in K):a for a in sil};cl.pop(0)
            f=next(x for x in sp if x not in K);rd=[a for a in cl.values() if size(a)%2==0];ac=[a for a in cl.values() if size(a)%2 and B(a,f)]
            assert all(B(a,b) for a,b in itertools.combinations(rd,2));fill[len(rd)]+=1;acts[len(ac)]+=1
    # 4. does every change move the count of differing members by exactly one?
    beat=all(abs(differ(turn(B,a,p),q)-differ(p,q))==1 for _ in range(150) for p in[rng.choice(F)] for q in[rng.choice(F)] for a in rng.sample(act,min(len(act),12)) if any(B(a,x) for x in p))
    assert beat==(n%2==0) and set(fill)=={2 if n%2==0 else 5} and set(acts)=={1 if n%2==0 else 4}
    print(f'{n} planes ({"nothing left over" if n%2==0 else "one plane left over"}): one turn changes one member or none; least turns = members that differ (met up to {far}); one member taken out: {max(fill)} members can take its place, the old one included, and {max(acts)} turn(s) change it and leave the rest alone; each change moves the number of differing members by exactly one: {beat}')
print('ALL PASS')
