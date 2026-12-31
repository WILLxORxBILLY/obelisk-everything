"""Exact vector-side checks. All numbers name profiles in verification coordinates."""
from source.model import *
import json
from pathlib import Path
assert __debug__
small=(36,20,11,4,2,1)
big=rows(cube)
def frames(n):return (axes(n),[14,13,11,7]+axes(n)[4:])
def resp(A,F,*X):
    return sum2(v for v in F if all(polar(A,x,v) for x in X))
def sandwich(A,F,x,y):
    return sum2(turn(A,v,turn(A,x,turn(A,v,y)))^y for v in F)
def edgesof(R):return [[i,j] for i,w in enumerate(R) for j in ones(w) if i<j]
def weight(m):return m.bit_count()
def H(x,r=4):return x^((1<<r)-1) if weight(x)%2 else x
def dump(name,d):Path('data/'+name+'.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
def trials(R):
    n=len(R);A=table(R);E,U=frames(n);Q=charge(R)
    odd={x for x,b in enumerate(Q) if b}
    assert rank(R)==rank(U)==n
    assert close(A,E)==close(A,U)==odd
    lam=table([resp(A,E,x) for x in E])
    assert lam==A==[resp(A,U,x) for x in range(1<<n)]
    inv=[A.index(x) for x in range(1<<n)]
    deck=[]
    for F in E,U:
        P=table(F);T=[P.index(x) for x in range(1<<n)]
        assert [P[T[x]] for x in range(len(P))]==list(range(len(P)))
        graph=edgesof(gram(A,F))
        atoms=set()
        for x in range(1<<n):
            below=[]
            for y in range(1<<n):
                out=resp(A,F,x,y)
                u,v=lam[x],lam[y]
                assert out==P[T[u]&T[v]]
                assert sandwich(A,F,x,y)==out^(x*polar(A,u,y))^(u*polar(A,x,y))
                if out==v and v:below.append(v)
            if below==[u]:atoms.add(u)
        assert atoms==set(F)
        common=resp(A,F,16,32)
        deck.append(dict(sites=F,edges=graph,product=common,echo=sandwich(A,F,16,32),
                         atoms=sorted(atoms)))
        for m in range(16):
            for z in P:
                assert resp(A,[F[i] for i in ones(m)],inv[z])==P[m&T[z]]
    assert [len(d['edges']) for d in deck]==([5,9] if n==6 else [12,20])
    if n==8:
        assert all(A[A[x]]==x for x in A)
        assert [polar(A,64,d['product']) for d in deck]==[0,1]
    print('rank',n,'odd closure',len(odd),'ordered input pairs per frame',len(A)**2,
          'edges, Y, echo',[(len(d['edges']),d['product'],d['echo']) for d in deck])
    return dict(rows=R,lap=lam,frames=deck)
def panel(k):
    return [(0,1),(0,2) if k==2 else (2,3)]
def panels():
    A=table(big);E,U=frames(8);data=[]
    for m in range(16):
        k=weight(m)
        v=[]
        for F in E,U:
            cols=[F[i] for i in ones(m)]
            scores=[[polar(A,x,resp(A,cols,y)) for y in E[4:]] for x in E[4:]]
            v.append(scores)
            for i,j in combinations(range(4),2):
                assert scores[i][j]==(0 if F==E else weight(m&~((1<<i)|(1<<j)))%2)
        bits=''.join(str(v[1][i][j]) for i,j in panel(k))
        assert (bits=='00')==(k in (0,4))
        data.append(dict(m=m,k=k,scores=v,panel=panel(k),word=bits))
    for k in (1,2,3):
        cand=[m for m in range(16) if weight(m)==k]
        for c,d in product(range(16),repeat=2):
            images=[{weight(v&m)%2 for m in cand} for v in [c&d,H(c)&H(d)]]
            assert images[0]&images[1]
        for i,j in panel(k):
            assert any(data[m]['scores'][1][i][j]==0 for m in cand)
        print('k',k,'rival mask:answers',[(m,data[m]['word']) for m in cand],
              'one-comparison separators 0/256')
    return data
def small_check():
    # No charge-compatible full-rank four-space with this non-permutation.
    S=list(combinations(range(4),2));count=0
    for m in range(64):
        R=rows([S[i] for i in ones(m)],4)
        if rank(R)==4:
            count+=1
            assert not all(charge(R)[H(x)] for x in axes(4))
    print('rank 4 nonsingular tables',count,'odd triple rivals 0')
if __name__=='__main__':
    small_check()
    dump('frames',dict(six=trials(small),eight=trials(big),masks=panels()))
