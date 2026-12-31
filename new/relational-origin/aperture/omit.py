"""No matrices of predictions are fed to the circuits. Each omission is a fresh run."""
from itertools import product
from collections import Counter
from twins import C,T,V,L,turn,b,q,add,frames,dot,gram,generates
def step(w,state,B=b):
    a,d=w;x,y=state
    return (x^a,y^d) if B(a,x)^B(d,y) else state
def run(W,x,B=b):
    z=(x,0)
    for w in W:z=step(w,z,B)
    return z
def rank(cols):
    s={0}
    for v in cols:s|={x^v for x in s}
    return len(s).bit_length()-1
def columns(W,B=b,E=C):return tuple(run(W,x,B)[1] for x in E)
def reciprocal(P,B=b,E=C):
    return all(B(i,y)==B(x,j) for i,x in zip(E,P) for j,y in zip(E,P))
def audit(W,B=b,E=C):
    P=columns(W,B,E)
    O=[columns(W[:i]+W[i+1:],B,E) for i in range(len(W))]
    bad=[i for i,t in enumerate(O) if not reciprocal(t,B,E)]
    if rank(P)==len(W):
        assert (all(a==d for a,d in W))==(reciprocal(P,B,E) and len(bad)<=1)
        assert all(rank([x^y for x,y in zip(P,t)])==1 for t in O)
    return P,O,bad
def plane(a,d):return int(bool(a and d and a!=d))
def small():
    Wires=list(product(range(4),repeat=2))[1:]
    for k in (1,2,3):
        cnt=Counter()
        for W in product(Wires,repeat=k):
            P,O,bad=audit(W,plane,(1,2))
            cnt['total']+=1
            if rank(P)==k:
                cnt['minimal']+=1
                if reciprocal(P,plane,(1,2)):
                    cnt['full']+=1
                    if len(bad)<=1:cnt['passed']+=1
            if k==3 and rank(P)==2 and reciprocal(P,plane,(1,2)) and not bad and P not in O:
                cnt['allTestsButRedundant']+=int(any(a!=d for a,d in W))
        print(k,'turns on a plane',dict(cnt))
    for W in [((1,3),(3,2)),((1,0),(2,3),(3,2)),((1,2),)]:
        P,O,bad=audit(W,plane,(1,2))
        print('Countermodel',W,'transfer',P,'reciprocal',reciprocal(P,plane,(1,2)),'omissions',O,'bad',bad)
def laws():
    # P = T_3, with transpose T_{L3}. A and D preserve both the bank form and charge.
    W=tuple((turn(L[3],i),turn(3,i)) for i in C)
    assert all(q(i)==q(j)==1 for i,j in W)
    assert all(gram(F)==gram(C) and generates(F) for F in zip(*W))
    return dict(cube=tuple(zip(C,C)),dense=tuple(zip(T,T)),split=W)
def sharp():
    # Isolate a two-dimensional block of the actual operator. No positive-closure promise here.
    i,j=1,L[1]
    rem=next(frames([v for v in V if dot(v,v) and not dot(i,v) and not dot(j,v)],(i,j)))[2:]
    A=(i,i^j)+rem;D=(i^j,j)+rem
    W=tuple(zip(A,D))
    assert all(run(W,x)[1]==L[x] for x in V)
    assert audit(W)[2]==[0,1]
    print('Two failures for this same operator on unrestricted profiles',W)
    for name,W in laws().items():
        P,O,bad=audit(W)
        assert all(run(W,x)[1]==L[x] for x in V)
        assert all(run(W,x)==(0,x) for x in (23,255))
        assert all(a==d for a,d in W)==(name!='split')
        assert all((b(i,j)^b(u,v))==0 for i,u in W for j,v in W)
        print(name,'all 256 outputs agree | stationary 23 and 255 both banks agree | bad omissions',bad)
    for v in C:
        assert all(b(L[v],w)==int(v==w) for w in C)
if __name__=='__main__':
    small()
    sharp()
