# What completes the diagonals to the whole kernel for even L? Find kernel vectors outside the span of the diagonals.
import itertools
def nullspace(rows, N):
    # rows: list of ints (row vectors over GF(2) of length N); return basis of {v : <r,v> = 0 for all r}
    piv={}; R=[]
    for r in rows:
        v=r
        for h in sorted(piv, reverse=True):
            if v>>h & 1: v^=piv[h]
        if v:
            h=v.bit_length()-1
            for k in list(piv):
                if piv[k]>>h & 1: piv[k]^=v
            piv[h]=v
    pivots=set(piv); free=[i for i in range(N) if i not in pivots]
    basis=[]
    for f in free:
        v=1<<f
        for h,r in piv.items():
            if r>>f & 1: v|=1<<h
        basis.append(v)
    return basis
def reduce(v, basis):
    for b in basis:
        h=b.bit_length()-1
        if v>>h & 1: v^=b
    return v
def echelon(vs):
    B=[]
    for v in vs:
        v=reduce(v,B)
        if v:
            B.append(v); B.sort(key=lambda b: -b.bit_length())
            # keep reduced
            nb=[]
            for b in B:
                nb.append(b)
            B=nb
    return B
for L in (4,6,8):
    N=L*L; idx=lambda x,y: (x%L)*L+(y%L)
    rows=[sum(1<<idx(x+dx,y+dy) for dx,dy in ((1,0),(-1,0),(0,1),(0,-1))) for x in range(L) for y in range(L)]
    ker=nullspace(rows,N)
    diag=[sum(1<<idx(i,i+c) for i in range(L)) for c in range(L)]+[sum(1<<idx(i,c-i) for i in range(L)) for c in range(L)]
    D=echelon(diag)
    extra=[v for v in ker if reduce(v,D)]
    # candidate patterns
    cands={
      'alternate rows': sum(1<<idx(x,y) for x in range(0,L,2) for y in range(L)),
      'alternate cols': sum(1<<idx(x,y) for y in range(0,L,2) for x in range(L)),
      'rows 0 and 1 mod 4' : sum(1<<idx(x,y) for x in range(L) if x%4 in (0,1) for y in range(L)),
      'cols 0 and 1 mod 4' : sum(1<<idx(x,y) for y in range(L) if y%4 in (0,1) for x in range(L)),
      'x even and y even': sum(1<<idx(x,y) for x in range(0,L,2) for y in range(0,L,2)),
      'x even and y odd': sum(1<<idx(x,y) for x in range(0,L,2) for y in range(1,L,2)),
    }
    silent=lambda v: all(bin(v&r).count('1')%2==0 for r in rows)
    print("L=%d: kernel %d, diagonal span %d" % (L, len(ker), len(D)))
    for name,v in cands.items():
        print("   %-22s lasts %-5s  outside the diagonals %s" % (name, silent(v), bool(reduce(v,D))))
    D2=echelon(diag+[cands['x even and y even'], cands['x even and y odd']])
    print("   diagonals + the two 'x even' patterns span", len(D2))
print("--- kernel vectors outside the diagonal span, as grids")
for L in (4,8):
    N=L*L; idx=lambda x,y: (x%L)*L+(y%L)
    rows=[sum(1<<idx(x+dx,y+dy) for dx,dy in ((1,0),(-1,0),(0,1),(0,-1))) for x in range(L) for y in range(L)]
    ker=nullspace(rows,N)
    diag=[sum(1<<idx(i,i+c) for i in range(L)) for c in range(L)]+[sum(1<<idx(i,c-i) for i in range(L)) for c in range(L)]
    D=echelon(diag)
    outs=[v for v in ker if reduce(v,D)]
    # find the lightest combination outside the span among sums of up to 2 kernel basis vectors
    best=None
    for k in (1,2):
        for combo in itertools.combinations(ker,k):
            v=0
            for c in combo: v^=c
            if reduce(v,D) and (best is None or bin(v).count('1')<bin(best).count('1')): best=v
    print("L=%d, a light one (%d places):" % (L, bin(best).count('1')))
    for x in range(L): print("   "+"".join("#" if best>>idx(x,y)&1 else "." for y in range(L)))
