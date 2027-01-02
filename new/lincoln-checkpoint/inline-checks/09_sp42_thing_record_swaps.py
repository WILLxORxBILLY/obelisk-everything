# Sp(4,2) (720 turns): the turns that swap h and r and fix h+r, and which of the six fives they keep.
import itertools
def om(a,b): return ((a&1)*((b>>1)&1) ^ ((a>>1)&1)*(b&1) ^ ((a>>2)&1)*((b>>3)&1) ^ ((a>>3)&1)*((b>>2)&1))
def app(M,v):
    r=0
    for i in range(4):
        if (v>>i)&1: r^=M[i]
    return r
Sp=[]
for M in itertools.product(range(1,16),repeat=4):
    if len({app(M,v) for v in range(16)})<16: continue
    if all(om(M[i],M[j])==om(1<<i,1<<j) for i in range(4) for j in range(4)): Sp.append(M)
print('Sp(4,2) order',len(Sp))
V=range(1,16)
fives=[frozenset(S) for S in itertools.combinations(V,5) if all(om(a,b) for a,b in itertools.combinations(S,2))]
h=next(v for v in V); r=next(v for v in V if v!=h and om(h,v)==0); a=h^r
for name,corner in (('h',h),('r',r),('h+r',a)):
    F=[S for S in fives if corner in S]
    swap=[M for M in Sp if app(M,h)==r and app(M,r)==h and app(M,a)==a]
    keepF=[M for M in swap if {frozenset(app(M,x) for x in S) for S in F}==set(F)]
    print('fives through',name,':',len(F),'| maps swapping h,r fixing h+r:',len(swap),'| that keep the set of those fives:',len(keepF))
# OUTPUT (as printed):
# Sp(4,2) order 720
# fives through h : 2 | maps swapping h,r fixing h+r: 8 | that keep the set of those fives: 0
# fives through r : 2 | maps swapping h,r fixing h+r: 8 | that keep the set of those fives: 0
# fives through h+r : 2 | maps swapping h,r fixing h+r: 8 | that keep the set of those fives: 8
