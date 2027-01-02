"""When is an act a fact? (CHAIN step 290). Agent-written, Jan 1, 2027. Whole numbers, no chance.
A bank is a list of grades; its table says which two are other. 1. Every bank of two to five different grades on two pairs: after a hit, is there a renaming of all meanings that keeps every comparison (found by search among all 720) and takes the old bank to the new one? Beside it: is the actor other to a third thing held? The actor is charged: 2. The same on Origin's four rosters, with a target held beside: how many hits are only names, and how many comparisons each of the others changes. 3. All the hits of the two routes of the nine-role gate."""
import itertools, collections
B4=lambda x,y:((x&1)*(y>>1&1)^(x>>1&1)*(y&1)^(x>>2&1)*(y>>3&1)^(x>>3&1)*(y>>2&1))
basis=(1,2,4,8); maps=[]
for im in itertools.product(range(1,16),repeat=4):
    if all(B4(im[i],im[j])==B4(basis[i],basis[j]) for i in range(4) for j in range(i)):
        f=[0]*16
        for x in range(16):
            for i in range(4): f[x]^=im[i]*(x>>i&1)
        maps.append(f)
assert len(maps)==720
c=collections.Counter()
for m in range(2,6):
    for v in itertools.combinations(range(1,16),m):
        keep=None
        for i,j in itertools.permutations(range(m),2):
            if not B4(v[i],v[j]): continue
            w=list(v); w[j]^=v[i]; third=any(B4(v[i],v[k]) for k in range(m) if k not in (i,j)); name=any(all(f[v[k]]==w[k] for k in range(m)) for f in maps); c[third,name]+=1
print('1. two pairs, all banks of two to five things, every hit: (the actor is other to a third thing, the new bank is the old one renamed):',dict(c))
def form(J):
    n=len(J); L=[0]*(1<<n)
    for x in range(1,1<<n): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
    return lambda x,y:(L[x]&y).bit_count()&1
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
for n in (6,8):
    b=form(J[n]); E=[1<<i for i in range(n)]
    for nm,F in (('E',E),('U',[14,13,11,7]+E[4:])):
        h=collections.Counter(); own=collections.Counter()
        for y in range(1,1<<n):
            for a in F:
                if b(a,y): h[sum(b(a,k) for k in F if k!=a)]+=1
        for i,a in enumerate(F): own[sum(b(a,k) for k in F)]+=1
        print('2. rank',n,nm,'a target held beside the roster: hits by how many comparisons of the target come out other than before:',dict(sorted(h.items())),'; with the roster alone, hits of a resident on a resident that are only names:',sum(1 for a in F for t in F if b(a,t) and not any(b(a,k) for k in F if k!=t)),'of',sum(b(a,t) for a in F for t in F))
b=form(J[8]); bank=[99,2,100,8,16,67,36,128,96]; t=7
for route in ((6,8,5,0,0,6,8,5),(6,8,5,0,0,5,8,6)):
    v=bank[:]; o=[]
    for i in route: o.append(sum(b(v[i],v[k]) for k in range(9) if k not in (i,t))); assert b(v[i],v[t]); v[t]^=v[i]
    print('3. nine-role gate, comparisons of the target changed by each of the eight hits:',o)
