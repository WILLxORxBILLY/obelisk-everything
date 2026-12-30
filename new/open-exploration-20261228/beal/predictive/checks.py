"""Fresh deterministic and stationary checks. No external packages."""
from fractions import Fraction as F
from itertools import product
from math import log, prod
from collections import Counter


def cycles():
    # Agreement cross-check via shortest periodic phase, independently by shifting.
    cases = reversal = equality = 0
    for n in range(2, 15):
        for w in map(''.join, product('01', repeat=n)):
            d = w+w
            p = next(i for i in range(1,n+1) if d[i:i+n]==w)
            if p==1:
                cases += n//2
                continue
            a = min(max(map(len,d.split(bit))) for bit in '01')
            for m in range(1,n//2+1):
                cases += 1
                if m > a:
                    continue
                assert p >= 2*m
                # Each of two long runs need not be followed by another long run.
                flipped = sum(w[i]!=d[i+m] for i in range(p))
                assert flipped >= 2*m
                reversal += 1
                if p==2*m:
                    assert flipped==p
                    equality += 1
    assert cases == 207532
    print('word/length cases',cases,'admissible',reversal,'at minimum',equality)
    for m in range(1,11):
        for e in range(51):
            w = '0'*(m+e)+'1'*m
            assert sum(x!=(w+w)[i+m] for i,x in enumerate(w))==2*m


def H(ps):
    return -sum(float(p)*log(float(p)) for p in ps if p)


def h(z):
    return H([z,1-z])


def stationary(m, rates, perm):
    # Two symmetric labels. After m-1 compulsory steps, the change
    # probabilities cycle until change. Permanent component mass perm.
    l=len(rates)
    seq=[F(0)]*(m-1)+rates*5
    survive=prod(1-x for x in rates)
    occ=Counter()
    for i in range(m-1+l):
        # Exact predictive state: hazard sequence to next change.
        tag=tuple(seq[i:i+m+2*l])
        weight=prod(1-x for x in seq[:i])
        if i>=m-1:
            weight/=1-survive
        occ[tag]+=weight
    entry=(1-perm)/sum(occ.values())
    occ={t:x*entry for t,x in occ.items() if x}
    if perm:
        occ[(F(0),)*(m+2*l)]=perm
    v=Counter()
    for t,x in occ.items():
        k=next((j+1 for j,p in enumerate(t) if p),0) # 0 denotes infinity
        v[k]+=x
    ready=1-(m-1)*entry
    q=entry/ready
    assert sum(occ.values())==1 and sum(t[0]*x for t,x in occ.items())==entry
    assert all(v[i]>=entry for i in range(1,m+1))
    u=ready-max(v[0],v[1])
    D=H(occ.values())-H([ready]+[entry]*(m-1))
    b=H(occ.values())-H(v.values())
    L=float(ready)*h(q)-sum(float(x)*h(t[0]) for t,x in occ.items())
    tv=sum(x*abs(t[0]-q) for t,x in occ.items())-(1-ready)*q
    assert b+2*float(u)**2 <= D+1e-11
    assert float(tv)<=b+2*float(u)+1e-11 and float(tv)**2<=2*D+1e-11
    r=(max(0,D)/2)**.5
    if r<=.5: assert L<=D+h(r)+1e-11
    if r<=.25: assert L<=h(r)+1e-11
    if not perm:
        gamma=min(x/2 for x in (entry,ready-entry) if x)
        if D+1e-11<float(gamma)**2/2:
            assert tv==0
    return D,L,float(tv),len(occ)*2


def renewal():
    count=0
    for m in range(1,6):
        for l in range(1,4):
            for rates in product([F(i,4) for i in range(5)],repeat=l):
                if not any(rates): continue
                for perm in [F(0),F(1,4),F(3,4),F(19,20)]:
                    stationary(m,list(rates),perm)
                    count+=1
    print('stationary renewal cases including permanent mixtures',count)
    for j in [3,5,7]:
        beta=F(1,10**j)
        D,L,tv,n=stationary(2,[1-2*beta,F(0)],F(0))
        assert n==4
        print('even runs beta',beta,'D L TV','%.8g %.8g %.8g'%(D,L,tv))


def moment_example():
    from itertools import permutations
    # Two equal-surprise cycles in one positive stochastic matrix.
    w=[1,4,4,6,2,3,2,8]
    n=len(w)
    p=[F(1,2**28*x) for x in w]
    step=[1,2,3,0,5,6,7,4]
    J=range(n)
    P=[[p[i] if j==step[i] else
        F(1,n-1)+(sum(p)/(n-1)-p[i]-p[step.index(j)])/(n-2)
        for j in J] for i in J]
    assert min(map(min,P))>0
    assert all(sum(row)==1 for row in P)
    assert all(sum(col)==1 for col in zip(*P))
    goal=prod(p[:4])
    count=0
    winners=[]
    for first in J:
        for l in range(n-first):
            for rest in permutations(range(first+1,n),l):
                c=(first,)+rest
                a=prod(P[i][j] for i,j in zip(c,c[1:]+c[:1]))
                count+=1
                assert a**4>=goal**len(c)
                if a**4==goal**len(c): winners.append(c)
    assert winners==[tuple(range(4)),tuple(range(4,8))]
    assert sum(w[:4])==sum(w[4:]) and prod(w[:4])==prod(w[4:])
    assert sum(x*x for x in w[:4])==69 and sum(x*x for x in w[4:])==81
    print('co-leading cycles',winners,'out of',count,'first moment difference at 2')


def unequal_example():
    # Same vertex mass per cycle, different masses per vertex.
    w=[45,28,49,36,36,25]
    n=len(w)
    step=[1,0,3,4,5,2]
    J=range(n)
    p=[F(1,2**24*x) for x in w]
    pi=[F(1,4)]*2+[F(1,8)]*4
    r=[pi[i]*(1-p[i]) for i in J]
    G=[[pi[i]*p[i] if j==step[i] else
        (r[i]+r[step.index(j)]-sum(r)/(n-1))/(n-2)
        for j in J] for i in J]
    assert min(map(min,G))>0
    assert list(map(sum,G))==list(map(sum,zip(*G)))==pi
    goal=prod(p[:2])
    from itertools import permutations
    winners=[]
    for first in J:
        for l in range(n-first):
            for rest in permutations(range(first+1,n),l):
                c=(first,)+rest
                a=prod(G[i][j]/pi[i] for i,j in zip(c,c[1:]+c[:1]))
                assert a**2>=goal**len(c)
                if a**2==goal**len(c): winners.append(c)
    assert winners==[(0,1),(2,3,4,5)]
    assert [sum(x**k for x in w[:2])*2-sum(x**k for x in w[2:]) for k in [1,2,3]]==[0,0,-432]
    print('co-leading unequal cycles',winners,'first moment difference at 3')


if __name__=='__main__':
    cycles()
    renewal()
    moment_example()
    unequal_example()
