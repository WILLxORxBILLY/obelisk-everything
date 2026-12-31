"""Full-vector unit echoes on the actual two peer banks. No route label is read."""
from itertools import permutations,combinations
from math import factorial
from slack import B,dot,apply,add
from resident import inv,save
import json

def bank(n):
    J=B if n==6 else [22,41,73,134,97,146,148,104]
    E=tuple(1<<i for i in range(n))
    return J,E,(14,13,11,7,*E[4:])
def test(A,D,J,w):
    u=(1<<len(A))-1;I=inv(J)
    X=apply(I,u);y=apply(I,w)
    def turn(a,z):return z^a if dot(apply(J,a),z) else z
    raw=add(turn(d,turn(X,turn(a,y)))^y for a,d in zip(A,D))
    k=raw^(X*dot(u,w))^(u*dot(X,w))
    assert k==add(d for a,d in zip(A,D) if dot(a,w) and not dot(apply(J,d),a))
    return k
def rows(A,D,J):
    # Row in D coordinates of difference from the identity
    return {d^(0 if dot(apply(J,d),a) else a) for a,d in zip(A,D)}-{0}
def cover(J,frames):
    V=set().union(*map(set,frames));n=len(J)
    obligations=set()
    for A in frames:
        for D in frames:
            for p in permutations(D):
                R=rows(A,p,J)
                assert bool(R)==(p!=A)
                if R:obligations.add(tuple(sorted(R)))
    # A row set that contains another cannot add a requirement.
    small=[]
    for R in sorted(obligations,key=lambda r:(len(r),r)):
        R=set(R)
        if not any(t<=R for t in small):small.append(R)
    need=(1<<len(small))-1
    u=(1<<n)-1;X=apply(inv(J),u)
    columns=[add(1<<i for i,t in enumerate(small) if any(dot(z,w) for z in t)) for w in range(u+1)]
    bare=None;active=None
    tried=[]
    for k in range(1,4):
        hits=live=0
        for mask in combinations(range(1,u+1),k):
            a=0
            for w in mask:a|=columns[w]
            if a!=need:continue
            hits+=1
            if bare is None:bare=mask
            # Require every last turn effective, and both first and middle at least once per lane.
            if all(dot(X,w) for w in mask) and all(len({dot(v,w) for w in mask})==2 for v in V):
                live+=1
                if active is None:active=mask
        tried.append((k,hits,live))
        if active is not None:break
    assert bare and active
    print(n,frames[0][0],len(frames),'trials (k, passing panels, active panels)',tried,'first',bare,'active',active)
    return bare,active,tried
def direct(J,mask,E,U):
    # Independent evaluation of all component turns without reducing to bad-row constraints.
    n=len(E);u=(1<<n)-1;I=inv(J);X=apply(I,u)
    def T(a,y):return y^(a*dot(apply(J,a),y))
    wires=set(E+U)
    paths={(a,d,w):T(d,T(X,T(a,apply(I,w))))^apply(I,w) for a in wires for d in wires for w in mask}
    count=0
    for A in (E,U):
        for D in (E,U):
            for p in permutations(D):
                passed=all(add(paths[a,d,w] for a,d in zip(A,p))==
                           (w^(X*dot(u,w))^(u*dot(X,w))) for w in mask)
                assert passed==(p==A)
                count+=1
    assert count==4*factorial(n)
    print('Direct triple replay',count,'pairings | probes',mask)
def run(n):
    J,E,U=bank(n)
    I=inv(J);u=(1<<n)-1;X=apply(I,u)
    P=[cover(J,W) for W in [(E,),(U,),(E,U)]]
    bare,active,_=P[2]
    assert len(bare)==(2 if n==6 else 3) and len(active)==3
    direct(J,bare,E,U);direct(J,active,E,U)
    # All mismatches in one frame include a failed transposition or a crossed pair.
    for W in E,U:
        for w in range(u+1):assert test(W,W,J,w)==w
    return dict(rank=n,B=J,E=E,U=U,unit=X,panels=P)
if __name__=='__main__':
    save('routes.json',json.dumps([run(6),run(8)],separators=(',',':'))+'\n')
