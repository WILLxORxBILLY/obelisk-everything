from bank import B,q,eta,axes,actors,V,span
from bank import settings

pairs=[(6,33),(9,18),(105,106),(151,255)]
def trans(a,v):
    return v^(a if B(a,v) else 0)
def gamma(a,w):
    out=0
    for i,(e,f) in enumerate(pairs):
        for j in range(16):
            if w>>j&1 and B(a,e if j>>i&1 else f):
                out ^= 1<<(j^(1<<i))
    return out

def spin(a,p):
    J=[b for b in range(8) if b.bit_count()%2==p]
    bs = [(x,y) for x,y in pairs]
    S={0:0}
    for j,(e,f) in zip(J,bs):
        for u,b in [(e,j),(f,15^j)]:
            S.update({v^u:w^(1<<b) for v,w in S.items()})
    inv={v:k for k,v in S.items()}
    return [inv[gamma(1,gamma(a,S[v]))] for v in V]

def generators(t):
    out = {}
    for a in actors:
        if a==1 or B(a,1):continue
        m=([trans(1,trans(a,v)) for v in V] if t==0 else spin(a,t-1))
        assert all(q(x)==q(m[x]) and m[m[x]]==x for x in V)
        out[a]=m
    return out

def check(maps):
    # sign exponents in variables f_a(e_i); bit 0 = constant
    signs={}
    for i,(a,m) in enumerate(maps.items()):
        f=[0]
        for j,x in enumerate(axes):
            f.extend([f[y]^(2<<(8*i+j))^eta(x,y)^eta(m[x],m[y]) for y in range(x)])
        signs[a]=f
    pivots={}
    def add(v):
        while v>1:
            i=v.bit_length()
            if i not in pivots:
                pivots[i]=v
                return True
            v^=pivots[i]
        return not v
    for a,m in maps.items():
        for b,n in maps.items():
            if a>b:continue
            for x in axes:
                y=x
                s=0
                for _ in range(1 if a==b else (3 if B(a,b) else 2)):
                    s^=signs[a][y]
                    y=m[y]
                    s^=signs[b][y]
                    y=n[y]
                assert y==x
                if not add(s):
                    return 'inconsistent',len(pivots),a,b
    ans=1
    for i in sorted(pivots):
        ans |= ((ans & pivots[i]).bit_count()%2)<<(i-1)
    assert all(not ((ans&v).bit_count()%2) for v in pivots.values())
    return [[m[x%256]^((x>>8 ^ ((signs[a][x%256]&ans).bit_count()%2))<<8) for x in range(512)] for a,m in maps.items()]
def orbit_sizes(maps,L):
    ret=[]
    while L:
        w=L.pop()
        pending=[w]
        size=1
        while pending:
            x=pending.pop()
            for m in maps.values():
                y=tuple(sorted(m[z] for z in x))
                if y in L:
                    L.remove(y)
                    size+=1
                    pending.append(y)
        ret.append(size)
    return sorted(ret)


from sympy.combinatorics import Permutation, PermutationGroup
def group(gs):
    return PermutationGroup([Permutation(m) for m in gs])

def proof():
    S={(0,)}
    for _ in range(4):
        S={s+tuple(sorted(x^a for x in s)) for s in S for a in V
           if a>s[-1] and not q(a) and all(not B(a,x) and a<=a^x for x in s)}
    U=set(next(iter(S)))
    family=[{x for x in S if (len(U.intersection(x)).bit_length()-1)%2==i} for i in [0,1]]
    assert list(map(len,family))==[135,135]
    turns={a:[trans(a,v) for v in V] for a in actors}
    for m in turns.values():
        assert all(tuple(sorted(m[z] for z in x)) in family[1] for x in family[0])
    assert group([turns[a] for a in settings]).order()==348364800
    for t in range(2):
        maps=generators(t)
        assert all(all(m[x^y]==m[x]^m[y] for x in V for y in axes) for m in maps.values())
        assert group(maps.values()).order()==1451520
        assert all(all(tuple(sorted(m[z] for z in x)) in family[0] for x in family[0])
                   for m in maps.values())
        sizes=[orbit_sizes(maps,f.copy()) for f in family]
        print('subgroup',t,'order 1451520, family orbits',sizes)
        if t==0:
            assert sizes==[[135],[135]]
            bad=check(maps)
            assert bad[0]=='inconsistent'
            print('no section',bad)
        else:
            assert sorted(sizes)==[[63,72],[135]]
            lifts=check(maps)
            assert len(lifts)==63 and group(lifts).order()==1451520
            print('signed lift order 1451520')
    return lifts

def common(lifts):
    # Choose one sign above each singular mask from a lifted orbit.
    sing=[v for v in V if v and not q(v)]
    seed={sing[0]}
    todo=list(seed)
    while todo:
        x=todo.pop()
        for L in lifts:
            if L[x] not in seed:
                seed.add(L[x])
                todo.append(L[x])
    assert len(seed)==135 and sorted(v&255 for v in seed)==sing
    init=sum(1<<(v&255) for v in seed if v>=256)
    local=[6,33,36,37,9,18,115,143]
    def read(f):
        return sum(((f>>x)&1)<<i for i,x in enumerate(local))
    chars=[sum(B(d,x)<<x for x in sing) for d in V]
    inv={read(ch):d for d,ch in enumerate(chars)}
    assert len(inv)==256
    def split(f):
        d=inv[read(f)]
        return f^chars[d],d
    def act(a,f):
        return sum((((f>>x)&1)^(B(a,x)*eta(a,x)))<<trans(a,x) for x in sing)
    reps=[split(init)[0]]
    index={reps[0]:0}
    table={}
    for i,f in enumerate(reps):
        for a in actors:
            h,d=split(act(a,f))
            if h not in index:
                index[h]=len(reps)
                reps.append(h)
            table[i,a]=index[h],d
    assert len(reps)==240
    # Applying twice is translation by a. The linear part T_a is involutive.
    for (i,a),(j,d) in table.items():
        k,e=table[j,a]
        assert k==i and trans(a,d)^e==a
    # Distinct 240 x 256 states and all forward transitions from one seed.
    todo=[(0,0)]
    visited=set(todo)
    while todo:
        i,r=todo.pop()
        for a in settings:
            j,d=table[i,a]
            state=(j,trans(a,r)^d)
            if state not in visited:
                visited.add(state)
                todo.append(state)
    assert len(visited)==61440
    print('seed sign bitmap (bit index = mask)',hex(init))
    print('K-orbits',len(reps),'reachable labels',len(visited),'actor blocks',len(table))
    return init,reps,table


def pure(init,reps):
    from collections import Counter
    sing = [x for x in V if x and not q(x)]
    coeff = {x:(-1)**((init>>x)&1) for x in sing}
    for a in V:
        c=sum(coeff[x]*coeff[x^a]*(-1)**eta(x,x^a) for x in sing if x^a in coeff)
        assert c==(135 if a==0 else 42*coeff.get(a,0))
    print('S^2 = 135 I + 42 S')
    left=[x for x in span([1,2,6,33]) if not q(x)]
    right=[x for x in span([9,18,97,134]) if not q(x)]
    local=[a^b for a in left for b in right if a!=b]
    convert=lambda f:sum(((f>>x)&1)<<i for i,x in enumerate(local))
    chars=[convert(sum(B(d,x)<<x for x in sing)) for d in V]
    panel={convert(f)^c for f in reps for c in chars}
    assert len(panel)==61440
    hist=Counter(min((convert(f)^c).bit_count() for c in chars) for f in reps)
    print('distinct local sign patterns',len(panel),'coset leader weights',sorted(hist.items()))
    allowed={convert(f)^convert(g) for f in reps for g in reps}
    d=min((x^c).bit_count() for x in allowed for c in chars if x!=c)
    assert d==6
    print('minimum local distance',d)
    distances=Counter((convert(init)^p).bit_count() for p in panel)
    print('local distances from seed',sorted(distances.items()))
if __name__=='__main__':
    pure(*common(proof())[:2])
