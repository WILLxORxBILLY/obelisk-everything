"""Self-contained binary, Clifford and deterministic counting controls."""
import sys,os,csv,json
from pathlib import Path
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
os.chdir(root)
from fixtures import *
from collections import Counter
from math import comb
import dense as dn
import pairfold as walk
from fractions import Fraction as Q

def kind(m):
    w=m.bit_count()
    return 0 if not w else 1 if w==4 else 2 if w==1 else 3 if w==3 else 4 if m in [6,9] else 5
order=[2,2,6,6,4,4]
def grid():
    count=0;parts={}
    for m in range(16):
        J=[2|((m&3)<<2),1|((m>>2)<<2),8|(m&1)|((m>>1)&2),4|((m>>1)&1)|((m>>2)&2)]
        cls=kind(m);rank=span([m&3,m>>2])[0];d=order[cls]
        assert span(J)[0]==4-2*(rank==2)
        actors=J[0]^J[1],J[2]^J[3]
        parts.setdefault(actors,[]).append(m)
        # Binary right multiplication on ordered homogeneous words.
        for signs in range(16):
            def step(v,pair):
                b=[0]*16
                for j in range(pair*2,2*pair+2):
                    for k,z in enumerate(v):
                        n=par(J[j]&k&~((2<<j)-1))^(signs>>j&1)
                        b[k^(1<<j)]+=(-1)**n*z
                return b
            one=[1]+[0]*15;v=one
            for i in range(1,d+1):
                v=step(step(v,0),1)
                assert sum(x*x for x in v)==4**i
                if i<d:assert abs(v[0])!=2**i
            assert v[0]==(-1)**(rank==1)*2**d
            # Independent exhaustive word search up to the cutoff, same counts.
            seen=set();short=None
            for size in range(1,d+1):
                for w in product(range(2),repeat=size):
                    v=reduce(step,w,one)
                    if (size,sum(w),tuple(-x for x in v)) in seen:
                        short=short or size
                    seen.add((size,sum(w),tuple(v)))
            assert short==(d if rank==1 else None)
            count+=1
        print('mask',m,'ports',rank,'first scalar',d,'sign',(-1)**(rank==1))
    assert len(parts)==8 and all(a^b==15 for a,b in parts.values())
    print('signed patterns',count,'actor fibres',len(parts),'nonconstant sign fibres',sum((kind(a)%2)!=(kind(b)%2) for a,b in parts.values()))
def fixtures():
    T=B[8];b=lambda x,y:par(lin(T,x)&y)
    V=[7,39,103,71]
    assert [[b(x,y) for y in V]for x in V]==[[(i^j)&1 for i in range(4)]for j in range(4)]
    assert span(V)[0]==3
    for bank in racks(8):
        x,y=7,39
        for t in [64,32,64,32]:
            a=x^y;refs=[u^(x*b(x,a)*b(a,u)) for u in [3,35]]
            q=[v for v in bank if b(v,x)*b(v,y) and all(b(v,u) for u in refs)]
            assert q==[t];x,y=y,y^t
        assert (x,y)==(7,39)
    # Actual auxiliary control in Origin uses B(x, B(a,u)*a)*x above.
    print('square rank',span(V)[0],'actors 32 64 32 64, repeated state returned')
    for r in (6,8):
        for w in racks(r):
            T=B[r];pair=lambda x,y:par(lin(T,x)&y)
            def turn(a,x):return x^a*pair(a,x)
            assert turn(32,7)==39
            h=[turn(i,7)^7 for i in w]
            S=reduce(xor,h);C=reduce(xor,[turn(i,39)^39 for i in h])
            e=sum(pair(x,y)for x,y in combinations(w,2))
            expected={5:(59,58,1),9:(59,48,0),12:(118,100,1),20:(118,109,0)}
            assert (S,C,pair(S,C))==expected[e]
            print('rack',r,'edges',e,'pools',S,C,'bit',pair(S,C),'direct masks',sorted(scan(w,T)))
    assert len(charts())==16

def exchange():
    def test(W,r=6):
        return sorted(dn.compile_table(r,W,dn.gram(W)))
    E=dn.axes(6);O={i for i in range(32) if par(i)}
    U=sorted(O^set(E[:5]))+[32]
    assert test(E)==test(U)==E and test(E+[7,7])==test(E+[11,11])
    A={v for v in O if not par(v&3)}^set(E[:5])
    C=O-A
    assert all(dn.gram(dn.trans(list(w),5))==E[:5]for w in (A,C))
    assert all(dn.mul(list(A),x,y)==dn.mul(list(C),x,y) for x,y in product(E[:5],repeat=2))
    T=[63^x for x in E]
    assert scan(sorted(A),T).keys()=={0} and 1 in scan(sorted(C),T)
    assert 15 in scan(E,T) and 1 in scan(U,T)
    for W,m in [((1,2,7,11),0),((4,8,13,25),2),((1,2,4,8),15),((7,11,21,28),1),
                 ((7,11,13,14),15),((1,4,16,7),5),((1,4,16,11),13)]:
        assert next(iter(scan(W,T)))==m
    print('balanced 7/9, frame 6/12 and equal-count duplicate alternatives verified')
def counted():
    t,X=packet()
    T=B[6]+[128,64,512,256]
    L=[140,538,553,708,884]
    def hit(x,y):return par(lin(T,x)&y)
    def visit(x,W):
        log=[]
        for a in W:
            h=hit(a,x);log.append(h);x^=h*a
        return x,log
    assert all(not hit(a,b) for a,b in combinations(L,2))
    n=0
    for x in X:
        y,u=visit(x&63,L);z,v=visit(x&63,L[::-1])
        assert y==z and sum(u)==sum(v)
        n+=u!=v
    assert n==384
    print('same terminal, ordered hit differs',n,'of',len(X))
    D=[[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)],[(a,b,w)for w,tbl in [(1,[0,2,0,1]),(-1,[1,0,2,0])]for a,b in enumerate(tbl,1)]]
    for a,b in product(range(2),repeat=2):
        W=[[0]*6 for _ in range(6)]
        for tr,x in zip(D,[a,b]):
            for i,j,v in tr:
                if v==2*x-1:W[5-i][5-j]+=1
        assert sum(map(sum,W))==6
        z=walk.trace(W,3)
        counts=[int(z[i][2]*4**i) for i in [2,3]]
        assert counts==[3+a,21-3*b]
        print('PairFold bank commits',a,b,'prefix counts',*counts,'of 96 and 384')
    for m in [5,6,7,8]:
        plan=walk.plan(m)
        assert len(plan)==comb(m,2)
        for a,b in walk.cells(m):
            z=[walk.trace(walk.prep(m+1,a,b,i),m-1) for i in range(2)]
            w=walk.decode(m,[z[0][t][i]-z[1][t][i]for t,i in plan])
            assert w==[Q(int(k==(a,b)),2) for k in walk.cells(m)]
        print('fixed PairFold taps, cuts',m,'all basis trades',len(plan))
def phase():
    Y,A,F,d,P=carrier(True)
    assert all(par(row(Y[u],d)&Y[v])for u,v in [(0,1),(2,3)])
    for i,j,m in [(14,17,0),(8,11,3),(3,0,9)]:
        W=[Y[0],Y[1],A[i],A[j]]
        assert span(map(lambda x:row(x,d),W))[0]==4
        assert par(F[i]&A[j]) and sum(par(row(x,d)&y)<<k for k,(x,y)in enumerate(product(W[:2],W[2:])))==m
    # The central bit at the short blind relation needs the public probe.
    h=Y[0]^Y[8]^Y[256]^Y[264]
    assert h and all(not par(h&f) for f in F) and par(row(1<<(2*d),d)&h)
    E=[(i,j)for i in range(len(A))for j in range(i) if par(F[i]&A[j])]
    q=[sum(par(f&x)<<i for i,x in enumerate(Y)) for f in F]
    def sh(x,j):return (x>>j)|(x<<(512-j)&((1<<512)-1))
    assert len(E)==526 and all((q[j]^sh(q[j],1))==q[i] for i,j in E)
    def lags(d):return [(i,j) for i,j in E if (q[i]&q[j])&sh(q[i]&q[j],d)]
    assert not lags(1) and len(lags(3))==432
    for k,y in enumerate(Y):
        t=Y[(k+1)%512]
        a,b,c=repair(y,t,A,F,E)
        assert par(F[b]&A[c])
        assert par(F[a]&(A[b]^A[c])) and all(par(z&f) for z in (y,t) for f in (F[a],F[b]^F[c]))
        assert span([row(y,d),row(t,d),F[a],F[b]^F[c]])[0]==4
    assert all(par(f&Y[j]) for f in [F[0],F[3]] for j in [88,91])
    print('actual advance positive edges',len(E),'lag one',len(lags(1)),'lag three',len(lags(3)),'positive repairs',len(Y))
def repair(y,t,A,F,E):
    good=[i for i,f in enumerate(F) if par(f&y)*par(f&t)]
    return next((i,j,h)for j,h in E if par((F[j]^F[h])&y)*par((F[j]^F[h])&t) for i in good if par(F[i]&(A[j]^A[h])))
if __name__=='__main__':
    grid();fixtures();exchange();counted();phase()
