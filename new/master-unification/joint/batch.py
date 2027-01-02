"""Finite same-source verifier. Input CSV rows z,w,q,count with a header.
z is a complete classical transcript identifier. w is a protected group.
q is an independently verified binary occurrence fact.
"""
from math import comb
from functools import lru_cache
from fractions import Fraction as F
import json,sys,csv
from itertools import product
from collections import Counter
def optimal(counts,limit):
    # Largest retained total supporting the required TV, and one choice.
    g=len(counts)
    def at(n):
        k,l=divmod(n,g)
        c=[min(i,k) for i in counts]
        seats=n-sum(c)
        improve=min(seats,sum(i>k for i in counts))
        return F(g*seats-l*improve,n*g)
    # Rounding makes feasibility nonmonotone. Check all totals.
    for n in range(sum(counts),0,-1):
        if at(n)>limit:continue
        v=[min(i,n//g) for i in counts]
        left=n-sum(v)
        for j in range(g):
            if left and v[j]<counts[j]:v[j]+=1;left-=1
        for j in range(g):
            a=min(left,counts[j]-v[j]);v[j]+=a;left-=a
        assert left==0 and tv(v)==at(n)
        return v
    return [0]*g
def tv(c):
    return F(sum(abs(len(c)*a-sum(c)) for a in c),2*len(c)*sum(c)) if sum(c) else F(0)
def ledger(rows,g=8,limit=F(0)):
    assert g>=1 and 0<=limit<=1
    D=Counter()
    for z,w,q,n in rows:
        assert 0<=w<g and q in (0,1) and n>=0
        D[z,w,q]+=n
    assert sum(D.values())>0
    truthError=yielded=0;out=[];bias=F(0)
    for z in sorted({z for z,w,q in D}):
        c=[sum(D[z,w,q] for q in range(2)) for w in range(g)]
        t=[sum(D[z,w,q] for w in range(g)) for q in range(2)]
        if not sum(c):continue
        truthError+=min(t)
        use=optimal(c,limit);yielded+=sum(use)
        bias=max(bias,tv(c))
        out.append(dict(record=z,counts=c,truth=t,bias=str(tv(c)),use=use))
    return dict(total=sum(D.values()),bestDecodingError=str(F(truthError,sum(D.values()))),
                forced=truthError==0,worstSelectedBias=str(bias),yielded=yielded,details=out)
@lru_cache(maxsize=None)
def upper(N,n,k,alpha):
    assert 0<=k<=n<N and 0<alpha<1
    def accepts(H):
        left=sum(comb(H,i)*comb(N-H,n-i) for i in range(k+1))
        return left*alpha.denominator > alpha.numerator*comb(N,n)
    l=k;r=N-n+k+1
    while l+1<r:
        m=(l+r)//2
        if accepts(m):l=m
        else:r=m
    return l
def certificate(N,obs,delta):
    # A single predeclared stratum. For several record values split delta again.
    n=sum(obs);g=len(obs)
    assert 0<=n<N
    if g==1:return F(0)
    return min(F(1)-F(1,g),max(F(upper(N,n,k,delta/(2**g-2))-k,N-n)-F(j,g)
        for a in range(1,2**g-1)
        for k,j in [(sum(c for i,c in enumerate(obs) if a>>i&1),a.bit_count())]))
def control():
    cnt=0
    for c in product(range(5),repeat=4):
        table=[(sum(v),tv(v)) for v in product(*(range(i+1) for i in c))]
        for eps in [F(0),F(1,13),F(2,17),F(1,3),F(1,2),F(1)]:
            v=optimal(c,eps)
            assert sum(v)==max(i for i,d in table if d<=eps)
            if not eps:assert sum(v)==4*min(c)
            cnt+=1
    print('integer retention tests',cnt)
    count=0
    for N in range(2,21):
        for n in range(N):
            for H in range(N+1):
                alpha=F(1,20)
                bad=sum(comb(H,i)*comb(N-H,n-i) for i in range(n+1) if upper(N,n,i,alpha)<H)
                assert bad*20<=comb(N,n)
                count+=1
    print('exact hypergeometric coverage checks',count)
    print('remaining stratum, N=512, 256 tested, 32 per group, delta=1/20',certificate(512,[32]*8,F(1,20)))
    spec=json.load(open('data/charts.json'))['E']
    for selector in ['coupled','separate','aligned','earlier']:
        rows=[]
        for q,w in zip(spec['q'],spec['W']):
            for j,k in product(range(4),repeat=2):
                Z=int(j==3)
                t=Z if selector=='coupled' else int(k==3)
                if selector=='aligned':t=int(j==w%4)
                # Earlier returns are visible to this selector. k remains private.
                z=(q^t,Z) if selector!='earlier' else (q^t,Z,k)
                rows.append((z,w,q,1))
        r=ledger(rows)
        print(selector,r['total'],r['bestDecodingError'],r['worstSelectedBias'],r['yielded'])
    q=ledger([('same',i,0,1) for i in range(8)])
    assert q['yielded']==8 and q['forced']
    print('two uses without replacement, eight groups of size one, conditional bias',F(1,8))
if __name__=='__main__':
    if len(sys.argv)==1:control()
    else:
        with open(sys.argv[1]) as fp:
            rows=[(v['z'],int(v['w']),int(v['q']),int(v['count'])) for v in csv.DictReader(fp)]
        print(json.dumps(ledger(rows,int(sys.argv[2]),F(sys.argv[3])),indent=2))
