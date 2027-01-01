"""Guarded, event-driven tag permutations. A tag has force only with genuine issue and checking."""
from model import *
from collections import defaultdict

D5=['10243','23014','40231','01234']
R5={0:'02134',2:'02413',4:'40123'}
P5=[tuple(map(int,s))for s in D5]
F5={i:tuple(map(int,s))for i,s in R5.items()}
def pattern(w):
    mask=0;levels=[0]
    for x in w[:4]+(4,)+w[4:]:
        if x!=4:mask^=1<<x
        levels.append(mask.bit_count())
    return tuple(levels)
def tag(L,down,ref):
    z=0;out=[z]
    for i,j in pairwise(L):
        if i==j:z=ref[i][z]
        if i>j:z=down[j][z]
        out.append(z)
    return out
def collisions():
    C=defaultdict(set)
    for w in wide:
        V=exercise(list(fixtures())[2],w)[3]
        C[pattern(w)].update((i,j)for i,j in combinations(range(10),2)if V[i]==V[j])
    return C
def impossible(C):
    # Gauge rising permutations to identity. Initial color zero. A falling 1->0
    # after AA must move zero. Rename that destination 1. Independent refusal maps.
    S=list(permutations(range(4)))
    def passes(D,R,h,top):
        for L,A in C.items():
            if L[4]!=h or max(L)!=top:continue
            t=tag(L,D,{h:R})
            if any(t[i]==t[j] for i,j in A):return False
        return True
    n1=n2=n3=n4=0
    for a,b in times(S,repeat=2):
        if a[0]!=1:continue
        n1+=1
        if not any(passes([a,b],r,0,2)for r in S):continue
        n2+=1
        for r in S:
            if not passes([a,b],r,2,2):continue
            n3+=1
            for c in S:
                if passes([a,b,c],r,2,3):n4+=1
    assert not n4
    print('Four-color elimination, fall pairs, after refusal at level zero, triples with refusal at two, extendable triples',n1,n2,n3,n4)
def verify():
    C=collisions()
    for l,a in sorted(C.items()):
        print(''.join(map(str,l)),','.join(str(i)+str(j)for i,j in sorted(a)))
    assert len(C)==6
    impossible(C)
    assert all(sorted(r)==list(range(5))for r in P5+list(F5.values()))
    for L,A in C.items():
        t=tag(L,P5,F5)
        assert all(t[i]!=t[j] for i,j in A)
    total=0
    for label,t,h,path,X,j,prep,O,r in fixtures():
        for w in wide:
            x=X[j]^(prep or 0)
            u=[x]
            def read(v):
                return sum(B[v][O[i]]^(i in (0,2))^B[v][O[4]] for i in range(4))
            for b in w[:4]+(4,)+w[4:]:
                x^=B[x][O[b]]*O[b]
                u.append(x)
            L=tuple(map(read,u))
            assert L==pattern(w)
            z=tag(L,P5,F5)
            assert len(set(zip(u,z)))==10
            for i in reversed(range(9)):
                p,q=L[i:i+2]
                f=(F5[p] if p==q else (P5[q] if p>q else tuple(range(5))))
                assert f.index(z[i+1])==z[i]
            total+=1
    print('Five levels, five reversible colors, tag and inverse checked on',total,'windows')
    # Same roster and grade trace can be produced with broken physical provenance.
    L=exercise(list(fixtures())[2],words[0])[0]
    q=next(i for i,x in enumerate(L) if x[0]=='miss')
    assert L[q][4:7]==L[q-1][4:7] and L[q][-1]!=L[q-1][-1]
    # Two equally graded deliveries. Refusal absent in one world. Same grade after deleting stutter.
    def compress(X):
        return [x for i,x in enumerate(X)if not i or X[i-1]!=x]
    assert compress([e[4] for e in L])==compress([e[4]for e in L[:q]+L[q+1:]])
    # Try reusing the target at entry in place of its returned version.
    for f in fixtures():
        label,t,h,path,X,j,prep,O,r=f
        a=Live(t)
        L,_,_,_=exercise(f,words[0])
        start=next(i for i,e in enumerate(L)if e[0]=='test')
        for e in L[:start]:a.call(*e[:3])
        old=a.head[j];x=a.X[j]
        for e in L[start:start+9]:a.call(*e[:3])
        assert a.X[j]==x and a.head[j] is not old
        i=a.X.index(O[0])
        assert not a.call('test',i,j,(a.head[i],old))
        assert not a.call('test',i,j,(object(),a.head[j]))
        assert a.call('test',i,j,(a.head[i],a.head[j]))
    print('All 280 equal-grade rollbacks and actor replacements refused by the supplied linear interface')
if __name__=='__main__':verify()
