from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from fibres import *
from six import *
star=[3,35,4,68]
def extensions():
    L=[v for v in range(256) if all(b(8,x,v) for x in star)]
    for A in combinations(L,4):
        if all(b(8,x,y) for x,y in combinations(A,2)):
            for j in [1,2,3]:
                yield star+[A[0],A[j]]+[x for x in A[1:] if x!=A[j]]
def hist(F):
    X,h=trace(8)
    perm={lin(F,v):v for v in range(256)}
    assert len(perm)==256
    def price(x):
        a=perm[x]
        m=sum((a>>(j*2)&3) in (0,3) for j in range(4))
        return 1<<max(1,m)
    assert [price(x) for x in (7,39,103,71)]==[4]*4
    return tuple(Counter(map(price,X))[k] for k in [2,4,8,16])
def check():
    A={3,7,32,64}
    while True:
        C=A|{x^y for x,y in combinations(A,2) if b(8,x,y)}
        if C==A:break
        A=C
    print('closure',sorted(A))
    assert len(A)==10 and set(star)<=A
    for g in [star,[3,35,39,103],[3,35,36,100],[7,39,39,103]]:
        x,y,z,t=g
        assert x^y==32 and z^t==64
        print(g,'cross',[b(8,i,j) for i in [x,y] for j in [z,t]],'span',len({lin(g,i) for i in range(16)}))
    H=list(extensions())
    print('extensions',len(H),'volume grades',len({reduce(xor,f) for f in H}))
    assert len(H)==90 and all(reduce(xor,f)!=204 for f in H)
    rows=sorted((sum(c*i for c,i in zip(hist(f),[1,2,3,4])),f,hist(f)) for f in H)
    X,h=trace(8)
    assert Counter(x&159 for x in X)==Counter({x:8 for x in range(256) if not x&96})
    assert {r[2] for r in rows}=={(160,192,128,32)}
    print('all 64 quotient cells size eight, all 90 frame counts equal')
    print('512 sums of pointwise log2 sheets, extremes',rows[0],rows[-1])
    for a,c,s in product(range(2),repeat=3):
        def step(v,j):
            a,c,s=v
            return (a^1,c,s^c) if not j else (a,c^1,s)
        v=(a,c,s)
        assert all(step(step(v,j),j)==v for j in [0,1])
        assert step(step(v,0),1)==tuple(x^y for x,y in zip(step(step(v,1),0),(0,0,1)))
    print('PASS square bit lift for 8 states')
if __name__=='__main__':check()
