"""Three-layer obstruction and four/five-layer controls. No external packages."""
from itertools import combinations
from functools import reduce
from operator import xor
from collections import Counter

def mask(word):
    return sum(1 << q for q in word)

def rank(rows):
    pivots = {}
    for w in rows:
        while w:
            i = w.bit_length()
            if i not in pivots:
                pivots[i] = w
                break
            w ^= pivots[i]
    return len(pivots)

def run(L,hidden):
    points = range(1,8)
    planes = sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(points,2)})
    flags = [(x,H) for H in planes for x in H]
    labels = [x for x,H in flags]*2 + list(points)
    B = [{i,i+21} for i in range(21)]
    B += [{flags.index((x,H)) for x in H} for H in planes]
    B += [{i+21,x+41} for i,(x,H) in enumerate(flags)]
    pairs = {}
    pin,relation = [],[]
    for i in range(21):
        a = len(labels)
        x,q,p,b,c,d = range(a,a+6)
        labels += [labels[i]]*2+[0]+[labels[i]]*3
        B.append({i,x})
        t = len(B)
        B.append({q,x})
        B.extend([{q,p,y} for y in (b,c,d)])
        pairs[q] = (p,t)
        if hidden:
            z = set(range(len(labels),len(labels)+4))
            labels += [0]*4
            r = len(B)
            B.extend([{j} for j in sorted(z)])
            v,w = len(B),len(B)+1
            B.extend([z,z|{x,b}])
            pin.append({t,t+1,v,w})
            relation.append({v,*range(r,r+4)})
        else:
            pin.append({t,t+1,len(B)})
            B.append({x,b})
    Q,M = len(labels),len(B)
    rb = rank(map(mask,B))
    assert rb == Q-3 and all(reduce(xor,(labels[i] for i in row),0)==0 for row in B)
    J = {i for i,x in enumerate(labels) if x}
    assert len(set(Counter(labels[i] for i in J).values())) == 1
    cols = [{j for j,row in enumerate(B) if i in row} for i in range(Q)]
    for q,(p,t) in pairs.items():
        assert cols[q]^cols[p]=={t} and len(cols[q])==4 and len(cols[p])==3
    R = {frozenset(row&J) for row in B if len(row)<=3 and row&J}
    high = {i for i in J if sum(i in row for row in R)>=4}
    assert high == set(pairs)
    ex = {frozenset(B[t]&J) for p,t in pairs.values()}
    compressed = len(J)-rank(map(mask,R-ex))
    assert compressed == (24 if hidden else 3)
    # Full indexed product checks on a path. Columns indexed by layer first.
    def H(i,q): return i*Q+q
    def V(j,u): return L*Q+j*M+u
    X = [[mask({H(j,q),H(j+1,q)} | {V(j,u) for u in cols[q]})
          for q in range(Q)] for j in range(L-1)]
    Z = [[mask({H(i,q) for q in B[u]} | {V(j,u) for j in (i-1,i) if 0<=j<L-1})
          for u in range(M)] for i in range(L)]
    Xall = sum(X,[])
    Zall = sum(Z,[])
    Xshort = [row[q] ^ (row[pairs[q][0]] if q in pairs else 0)
              for row in X for q in range(Q)]
    Zshort = [w for w in Zall if bin(w).count("1")<=5]
    for u in pin:
        all_layers = reduce(xor,(row[j] for row in Z for j in u))
        assert bin(all_layers).count("1") == L
        Zshort.append(all_layers)
        if hidden:
            Zshort.extend(reduce(xor,(row[j] for j in u)) for row in (Z[0],Z[-1]))
    for u in relation:
        for stop in range(1,L):
            Zshort.append(reduce(xor,(row[j] for row in Z[:stop] for j in u)))
    assert max(bin(w).count("1") for w in Xshort+Zshort)==5
    rx,rz = rank(Xall),rank(Zall)
    assert rx == rank(Xshort)
    gap = rz-rank(Zshort)
    assert gap == (21*(L-3) if hidden else 0)
    if hidden:
        # Projection to the quotient of the B row space by the light rows.
        # The full rank deficit there is a proved upper bound on short span.
        light = [mask(row) for row in B if len(row)<=3]
        assert rb-rank(light)==21
        assert rank(light+[1<<p for p,t in pairs.values()])==rb
    n = L*Q+(L-1)*M
    assert n-rx-rz==3
    assert all(bin(x&z).count("1")%2==0 for x in Xshort for z in Zshort)
    # Six elementary GL(3,2) maps preserve every indexed gadget.
    for a,b in ((a,b) for a in range(3) for b in range(3) if a!=b):
        def T(x): return x ^ (((x>>a)&1)<<b)
        perm = [flags.index((T(x),tuple(sorted(map(T,H))))) for x,H in flags]
        site = perm + [i+21 for i in perm] + [41+T(i) for i in points]
        size = 10 if hidden else 6
        site += [49+size*i+j for i in perm for j in range(size)]
        assert all(labels[site[i]]==T(labels[i]) for i in range(Q))
        assert Counter(frozenset(site[i] for i in row) for row in B)==Counter(map(frozenset,B))
    print(L, Q, M, n, rx, rz, 4*len(J)//7, L, len(high), compressed, gap)

print('L Q M n rankX rankZ dX dZ high compressed Zgap')
run(3,True)
run(4,True)
run(5,True)
run(4,False)
run(5,False)
