"""Independent arithmetic trials including a forced false subcertificate."""
from hierarchy import *
from finite import cube,eight
from receiver import correct_chart
from pathlib import Path
from collections import Counter
from random import Random
import json, itertools

def shot(F,T,damage,b=2,u=None,g=1):
    counter=[0]
    @cache
    def raw(x,y,z):return cube(F,x,y,z)
    def query(x,y,z):
        counter[0]+=1
        return raw(x,y,z)^int(counter[0] in damage)
    d=Decoder(len(F),T,query,b,u,g)
    assert d.run()==sorted(F)
    assert counter[0]==d.n and len(damage)<=T
    return dict(F=F,t=T,b=b,damage=sorted(damage),scale=u,price=d.n,events=d.logs,boxes=d.charges)
def main():
    L=[]
    for n in (6,8):
        E=axes(n);U=[14,13,11,7]+E[4:]
        for F in (E,U):
            for t in range(3):
                for k in range(t+1):
                    for I in itertools.combinations(range(n*n),k):
                        v=sum(x<<(n*j) for j,x in enumerate(F))
                        assert correct_chart(n,t,[v^sum(1<<i for i in I)])==sorted(F)
        swap=[a^(17*dot(a,17)) for a in U]
        assert sorted(swap)!=sorted(U) and sum((x^y).bit_count() for x,y in zip(swap,U))==8
        for F in (E,U):
            L.append(shot(F,0,[]))
            L.append(shot(F,2,[1,2],u=1))
    L.append(shot(U,2,[106,107],u=1))
    assert 'witness' in str(L[-1]) and 'retry' in str(L[-1])
    rng=Random(213)
    for n in [7,8,11,16]:
        F=axes(n)
        for _ in range(3*n):
            v=rng.getrandbits(n)
            if dot(v,v)==0:F=[a^v*dot(a,v) for a in F]
        t=4*n
        L.append(shot(F,t,range(1,t+1),b=3))
    L.append(shot(U,1024,range(1,1025),g=2))
    # Deliberately start below a corrupt prefix. This is an honest child contradiction.
    K=[3,12,19,35,64,128];assert syntax(K,255)
    d=Decoder(8,0,lambda *q:cube(E,*q))
    i,j,x=d.node(K,2)
    assert cube(E,K[i],K[j],x)==1
    witness=[i,j,x]
    print('honest overlap on bad prefix',K,i,j,x)
    for t in (0,1,5,17,65):
        a=iter(range(10**8))
        assert acquire(6,t,lambda *q:cube(axes(6),*q)^(next(a)<t))==axes(6)
    A=eight()[0];hist=Counter()
    for F in A:
        a=[0]
        def ask(*q):
            a[0]+=1
            return cube(F,*q)
        assert greedy(8,ask)==list(F)
        hist[a[0]]+=1
    print('greedy clean 8',sorted(hist.items()),'stress',len(L),'max scalar',max(h['price'] for h in L))
    # Cross edges around a fresh identity segment. Every nonzero choice destroys the refinement.
    count=0
    for l,m in [(2,5),(4,4),(6,3)]:
        for v in range(1,1<<(l//2*m)):
            F=axes(l+2*m)
            for p in bits(v):
                i,j=divmod(p,m);j+=l//2
                for h in [0,1]:
                    F[2*i+h]^=3<<(2*j);F[2*j+h]^=3<<(2*i)
            V=axes(l)+[((1<<(2*m))-1)<<l]
            assert any(sum(dot(f,x) for x in V)>1 for f in F)
            count+=1
    print('cross-edge failures',count)
    Path('data/retries.json').write_text(json.dumps(dict(bad=K,witness=witness,traces=L),separators=(',',':'))+'\n')
if __name__=='__main__':main()
