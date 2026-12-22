"""Independent finite check of both seven-cycle rows, witness coverage and logical images."""
from itertools import product, permutations, combinations
from collections import Counter
from functools import cache

def span(*a):
    W={0}
    for x in a: W |= {u^x for u in W}
    return frozenset(W)

@cache
def basis(W):
    gen=[]
    done={0}
    for x in sorted(W):
        if x not in done:
            gen.append(x)
            done |= {u^x for u in done}
    assert W==done
    return tuple(gen)

def direct(A,B):
    return frozenset(a^b for a in A for b in B)

def dot(a,b): return (a&b).bit_count()%2

def orth(A,B): return not any(dot(a,b) for a in basis(A) for b in basis(B))

def rot(x):
    return (x>>1) | ((x&1)<<6)

def plane(poly):
    # Minimal ideal with polynomial annihilator poly, inside F_2[t]/(t^7+1)
    def ann(x):
        y=0
        for i in range(4):
            if poly>>i&1: y ^= x
            x=rot(x)
        return y==0
    E=[x for x in range(128) if ann(x)]
    assert len(E)==8 and all(x.bit_count()==4 for x in E if x)
    whole={x | (y<<7) for x in E for y in E}
    sub={frozenset(whole),span()}
    while whole-{0}:
        w=min(whole-{0})
        line={0}
        for i in range(7):
            line.add(w)
            w=rot(w&127) | (rot(w>>7)<<7)
        assert len(line)==8 and line<=whole
        sub.add(frozenset(line))
        whole-=line-{0}
    assert len(sub)==11
    return sub

def fixed(n):
    vec=span(127,127<<7,*([1<<14] if n==15 else []))
    return {span(*r) for r in product(vec,repeat=n-12)}

def census(n):
    E,F=plane(11),plane(13)
    H=fixed(n)
    assert len(H)==(16 if n==15 else 5)
    mov=[direct(a,b) for a,b in product(E,F)]
    fixedpair=[(a,b) for a,b in product(H,H) if len(a)*len(b)==1<<(n-12) and orth(a,b)]
    movpair=[(a,b) for a,b in product(mov,mov) if len(a)*len(b)==512 and orth(a,b)]
    assert len(mov)==len(set(mov))==121
    short=[sum(1<<i for i in p) for t in (1,2,3) for p in combinations(range(n),t)]
    @cache
    def low(W): return frozenset(x for x in short if all(not dot(x,r) for r in basis(W)))
    hist=Counter()
    survivors=set()
    for (a,b),(c,d) in product(fixedpair,movpair):
        X,Z=direct(a,c),direct(b,d)
        bad=(low(X)-Z)|(low(Z)-X)
        hist[min((x.bit_count() for x in bad),default=4)]+=1
        if not bad: survivors.add((X,Z))
    print(n,len(H)*121,len(fixedpair),len(movpair),sum(hist.values()),'distance capped at 4',sorted(hist.items()))
    assert sum(hist.values())=={14:1980,15:6336}[n]
    assert len(survivors)=={14:0,15:224}[n]
    return survivors

def mapword(p,w):
    return sum(1<<p[j] for j in range(15) if (w>>j)&1)

def orbit(X,Z):
    out=set()
    for u,a,b,s in product(range(1,7),range(7),range(7),range(2)):
        p=[7*(j^s)+(u*i+[a,b][j])%7 for j in range(2) for i in range(7)]+[14]
        x,z=[span(*(mapword(p,r) for r in basis(W))) for W in [X,Z]]
        out.update(((x,z),(z,x)))
    return out

def check(X,Z,lx,lz):
    assert orth(X,Z) and len(X)*len(Z)==4096
    for i,x in enumerate(lx):
        assert all(not dot(x,z) for z in Z)
        for j,z in enumerate(lz):
            assert all(not dot(z,w) for w in X)
            assert dot(x,z)==(i==j)
    # Check all 64 cosets via independent enumeration of both normalizers.
    def sectors(W,U,L):
        D=[set() for _ in range(8)]
        for w in range(32768):
            if not any(dot(w,a) for a in basis(U)):
                D[sum(dot(w,b)<<i for i,b in enumerate(L))].add(w)
        assert D[0]==W and all(len(A)==len(W) for A in D)
        assert min(x.bit_count() for A in D[1:] for x in A)==4
        return D
    cx=sectors(X,Z,lz)
    cz=sectors(Z,X,lx)
    ordinary=[Counter((x|z).bit_count() for x in A for z in B) for A in cx for B in cz]
    joint=Counter((x.bit_count(),z.bit_count(),(x&z).bit_count()) for x in X for z in Z)
    unequal=[sum(x.bit_count()==z.bit_count()==4 and x&z==0 for x in cx[1] for z in cz[t]) for t in (2,4)]
    # Image of a basis of Z's weight-eight subspace determines the site action uniquely.
    V8=frozenset({0}|{z for z in Z if z.bit_count()==8})
    assert len(V8)==16 and span(*basis(V8),32767)==Z
    def cols(rows): return [sum(((a>>j)&1)<<i for i,a in enumerate(rows)) for j in range(15)]
    orig=cols(basis(V8))
    assert sorted(orig)==list(range(1,16))
    total=preserve=0
    image=set()
    for rows in permutations(V8-{0},4):
        new=cols(rows)
        if 0 in new: continue
        total+=1
        p=[new.index(v) for v in orig]
        if all(mapword(p,x) in X for x in basis(X)):
            preserve+=1
            image.add(tuple(sum(dot(mapword(p,x),z)<<i for i,z in enumerate(lz)) for x in lx))
    assert total==20160
    print('physical/logical',preserve,len(image),'mixed',unequal)
    return (preserve,len(image),unequal), (ordinary,joint)

if __name__=='__main__':
    assert __debug__
    census(14)
    S=census(15)
    A=(span(16511,8343,4316,2233,1227,754,430),span(16511,8910,5097,2874,1437))
    B=(span(16511,8325,4295,2278,1206,670,394),span(16511,8871,5108,2845,1486))
    U,V=orbit(*A),orbit(*B)
    print('orbit sizes',len(U),len(V))
    assert len(U)==56 and len(V)==168 and U|V==S and not U&V
    g,a=check(*A,(16395,8330,4239),(101,57,46))
    h,b=check(*B,(16395,4233,2191),(929,602,301))
    assert g==(168,168,[12,12]) and h==(7,7,[14,15]) and a==b
    print('64 labelled ordinary spectra and complete stabilizer spectra agree')
