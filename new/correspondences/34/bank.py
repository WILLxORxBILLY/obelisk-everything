"""Direct E model. All checks use unsigned binary arithmetic."""
import runpy
from itertools import product
from functools import reduce
from operator import xor
P=runpy.run_path('prior30.py')
rows=(22,41,73,134,97,146,148,104)
def sum2(xs):return reduce(xor,xs,0)
def bits(x):return [j for j in range(8)if x>>j&1]
def parity(x):return x.bit_count()&1
dual=[sum2(rows[j]for j in bits(i))for i in range(256)]
def B(x,y):return parity(dual[x]&y)
def Q(x):return parity(x)^sum2(parity(rows[i]&x&((1<<i)-1)) for i in bits(x))
charged=[x for x in range(256)if Q(x)]
def hyperbolic():
    A=[];C=[]
    for i in range(4):
        V=[x for x in range(1,256)if not Q(x)and not any(B(x,y)for y in A+C)]
        u,v=next((x,y)for x in V for y in V if B(x,y))
        A.append(u);C.append(v)
    return A[:3]+C[:3]+[A[3],C[3]]
basis=hyperbolic()
def E(x):return sum2(basis[i]for i in bits(x))
D,R=E(64),E(128)
def turn(a,x):return x^a if B(a,x)else x
def apply(word,x):
    for a in word:x=turn(a,x)
    return x
def span(F):return [sum2(t*p for t,p in zip(row,F))for row in product([0,1],repeat=len(F))]
def model(i):
    F=[E(P['L'][j]) for j in P['E'][i]]
    q=next(E(x)for x in range(1,8)if all(B(E(x),p) for p in F))
    r=next(E(x)for x in range(1,64)if Q(E(x)) and not B(E(x),q))
    return F,q,[r,r^D,r^q,r^q^D]
def states(i):
    F,q,A=model(i)
    return [q^u^(s*D)for u in span(F) for s in (0,1)]
def target(q,p,x):return x^p^(B(q,x)*D)
def test():
    assert len(charged)==120 and len(set(dual))==256
    for x in range(256):
        assert Q(E(x))==((x&7& (x>>3)).bit_count()+(x>>6==3))%2
        for y in range(256):
            assert B(x,y)==Q(x)^Q(y)^Q(x^y)
            assert B(E(x),E(y))==P['pair'](x&63,y&63)^((x>>6&1)*(y>>7))^((x>>7)*(y>>6&1))
    print('E axes',basis,'marker',D,'reader',R,'120 charged actors')
    print('frame zero',model(0))
    transitions=0
    for i in range(28):
        F,q,A=model(i);X=states(i);W=span(F+[D])
        assert len(set(X))==16 and not any(map(Q,X))
        assert all(map(Q,F+A))
        assert not any(all(B(c,v)==B(q,v)for v in W)for c in charged)
        for p in F:
            word=A+[p]
            for x in X:
                transitions+=1
                y=apply(word,x)
                assert B(p,x)==1 and y==target(q,p,x) and y in X
                # charged radical at bit 8, B ignores it, Q gains this bit
                short=[q^256,q^256^D,p]
                assert all(Q(a&255)^(a>>8)for a in short)
                for c in (0,256):
                    z=x^c
                    for a in short:
                        if B(a&255,z&255):z^=a
                    assert z==y^c
                assert apply(word,y)==x^D
                assert apply(word*4,x)==x
                assert apply(A+[p]*3,x)==y # two unmetered raw repeats
                assert B(R,y)==B(R,x)^B(q,x)
        for length in range(7):
            for path in product(F,repeat=length):
                y=q
                for p in path:y=apply(A+[p],y)
                assert y==q^sum2(path)^((length//2%2)*D)
    print('PASS',transitions,'labelled transitions, both radical lifts, 30604 paths of lengths 0..6')
    # Independent meet-in-the-middle search on the images of five determining grades.
    # Each affine encoding is tested on q and on q + each of four basis members.
    for i in range(28):
        F,q,A=model(i);Z=[q]+[q^v for v in F+[D]]
        def ball(Z):
            Z=tuple(Z)
            def layer(X):return {tuple(turn(a,x)for x in v)for v in X for a in charged}
            L=layer([Z])
            return L|{Z}|layer(L)
        front=ball(Z)
        for p in F:
            back=ball([target(q,p,x)for x in Z])
            assert not(front&back)
    print('PASS no word of length <= 4 for any of 84 tasks by bidirectional radius-two search')
if __name__=='__main__':test()
