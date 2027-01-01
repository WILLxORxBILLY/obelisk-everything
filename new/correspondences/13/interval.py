"""Nine-role recoding of the refused axis over the last transition."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from bank import *
def run():
 C=Counter()
 for tag,m in product(tags,range(256)):
    V=enter(tag,m)
    S=[grades(V).index(x) for x in H]
    J=S[4]
    assert reduce(mul,[V[j] for j in S])==256
    for w,s in words():
        T=V[:];p=0
        for k,j in enumerate(w):
            if k==4:assert not hit(T[7],T[J])
            h=[T[a] for a in S]
            A=h[j]; assert hit(A,T[7])
            # Last actor is supplied. No signed word in this accumulator.
            n=[hit(T[7],a)^hit(T[7],h[4])^(i in (0,2)) for i,a in enumerate(h[:4])]
            p^=sum(n[l] for i in range(4) if not hit(A,h[i]) for l in range(i+1,4))%2
            if k<7:move(T,S[j],7)
        assert p==s and mul(T[7],T[7])==0
        for early,f in product(range(2),repeat=2):
            U=T[:];U[7]^=early<<8
            move(U,7,J)
            move(U,S[w[7]],7)
            U[7]^=f<<8
            # E = -(ABCD), with calibrated volume.
            E=reduce(mul,[U[j] for j in S[:4]])^256
            t=mul(mul(mul(inv(E),U[J]),U[7]),A)
            assert t==f<<8
            U[7]^=t^(p<<8)
            move(U,7,J,bool(p))
            move(U,S[w[7]],J)
            assert U[:7]+U[8:]==V[:7]+V[8:]
            exitbank(tag,U)
            assert U==roots(tag,m^(early<<7))
            C[tag,early,f]+=1
 print('seven-cut worlds',sorted(C.items()))
 for k in range(8):
    worst=(0,0)
    for t in (0,1):
        for faults in product(range(2),repeat=k):
            current=t
            tests=1;corrections=0
            for z in faults+(0,):
                if not current:break
                current^=1;corrections+=1
                current^=z;tests+=1
            assert not current
            worst=max(worst,(tests,corrections))
    assert worst==(k+2,k+1)
 print('PASS guarded close tight for budgets 0..7')
if __name__=='__main__':run()
