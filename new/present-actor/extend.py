"""Reachability for two fixed live names and the cost of supplying an extra actor oracle."""
from audit import *

def two(X):
    a,b,c=X[:3]
    p=move(move(X,0,2),1,2)
    return a,p[2]
def two_orbits(base):
    hist={}
    for live in (0,1):
        initial=base
        if live:
            for i,j in ((0,2),(2,0),(0,2)):initial=move(initial,i,j)
        first=two(initial)
        assert B[first[0]][first[1]]==live
        members={first:()};seq=[first]
        for pair in seq:
            for k,p in enumerate(base):
                a,y=pair;r=hit(p,a),hit(p,y)
                if r not in members:members[r]=members[pair]+(k,);seq.append(r)
        assert set(members)=={(a,y)for a,y in product(R,repeat=2)if a!=y and B[a][y]==live}
        lim=0
        for pair,word in members.items():
            raw,log=roster(base,word)
            if live:
                for i,j in ((0,2),(2,0),(0,2)):raw=move(raw,i,j)
            assert two(raw)==pair
            lim=max(lim,len(log)+3*live)
        hist[live]=dict(count=len(seq),maxPrep=lim)
    print('Two incoming hits at slot 2, first actor at 0, next at 1',hist)
    return hist

def chart(y):
    z=next(x for x in range(1,256) if not Q[x] and B[x][y])
    remain=[w for w in range(1,256)if not B[w][y] and not B[w][z]]
    A=[];C=[]
    for _ in range(3):
        u,v=next((u,v)for u in remain for v in remain if not Q[u] and not Q[v] and B[u][v])
        A.append(u);C.append(v)
        remain=[w for w in remain if not B[w][u] and not B[w][v]]
    assert not remain
    return z,A,C
def oracle_decode(y,a):
    # Only y and individual response bits are available to this decoder.
    z,A,C=chart(y);log=[]
    def ask(p):
        if not Q[p]:p^=y
        assert Q[p]
        b=B[p][a];log.append([p,b])
        return b
    # C_j are uncharged. C_j + y is charged and its answer is the complemented bit.
    u=[ask(p)^1 for p in C]
    j=u.index(1)
    v=[(ask(p)^1) if k!=j else 0 for k,p in enumerate(A)]
    v[j]=1^sum(b*c for b,c in zip(u,v))%2
    w=xor([p for b,p in zip(u+v,A+C)if b])
    c=z^A[0]^C[0]
    assert Q[c]
    t=ask(c)^B[c][z^w]
    return z^w^(t*y),log

def main():
    summary=[two_orbits(x)for x in (E,U)]
    picks={}
    assert len({a^b for a,b in product(R,repeat=2)})==256
    for y in R:
        H=[a for a in R if B[a][y]]
        panel=[p for p in E if p!=(y&-y)]
        assert len({tuple(B[p][a]for p in panel)for a in H})==56
        assert len({a^b for a,b in product(H,repeat=2)})==128
        F={}
        for a in H:
            out,log=oracle_decode(y,a)
            assert a==out and len(log)==6
            stamp=''.join(str(bit) for _,bit in log)
            assert stamp not in F
            F[stamp]=a
            if y==3:picks[a]=log
    assert len(picks)==56
    print('All 6720 promised actors decoded using six adaptive charged comparisons and seven fixed')
    save('supplement',dict(ledger=summary,at3=picks))
if __name__=='__main__':main()
