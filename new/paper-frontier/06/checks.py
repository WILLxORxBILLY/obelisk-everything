"""Run with python3 -I checks.py. Exact integers and Fractions except labelled comparisons."""
from itertools import permutations, combinations_with_replacement, product
from collections import Counter
from math import factorial as fac, comb, prod, log, sqrt
from fractions import Fraction as F
import json
out = {}
def ferrers(n):
    words=list(combinations_with_replacement(range(3),n))
    nvalid=ntotal=0
    perms=list(permutations(range(n)))
    for a,b in product(words,repeat=2):
        ntotal+=1
        tab=Counter()
        count=0
        for p in perms:
            if all(a[i]<=b[j] for j,i in enumerate(p)):
                count+=1
                tab.update((a[i],b[j]) for j,i in enumerate(p))
        residual=[F(a.count(i)) for i in range(3)]
        expected=1
        pred={}
        for j in range(3):
            s=sum(residual[:j+1])
            assert int(s)==s
            d=b.count(j)
            if d>s:
                expected=0
                break
            expected*=fac(int(s))//fac(int(s)-d)
            for i in range(j+1):
                v=residual[i]*d/s if s else 0
                pred[i,j]=v
                residual[i]-=v
        assert expected==count
        if count:
            nvalid+=1
            assert all(tab[e]==v*count for e,v in pred.items())
    return [ntotal,nvalid]
out['three_levels_total_and_feasible']=[ferrers(n) for n in range(1,7)]
for k in range(2,9):
    count=sum(p[-2:]==(0,1) for p in permutations(range(k+1)))
    assert count*k*(k+1)==fac(k+1)
assert sum(p.index(0)<p.index(1)<p.index(2) for p in permutations(range(3)))==1
out['overlap_orders_k']=list(range(2,9))
# Two nonidentical supports overlapping in one column.
# Expose the two histories in N2 directly under uniform permutations.
for k in range(2,5):
    n=k+1
    S=set(range(1,n))
    cases=0
    for p in permutations(range(n)):
        for order in permutations(range(n)):
            pos=order.index(0)
            used={p[i] for i in order[:pos]}
            if order.index(1)>pos and 1 not in used and S-{1}<=used and p[0]==1:
                cases+=1
                assert p[1] not in S
    assert cases>0
# k=2. Explicit permanent weights and asymptotic of the sparse tilt.
def B(z): return (1+z)*log(1+z)+(1-z)*log(1-z)-log(1+z*z)
vals=[]
for i in range(3,10):
    t=F(1,2**i)
    x=F(1,2)+t
    P=x*x+(1-x)**2
    rowMarg=x*x/P
    assert rowMarg-F(1,2)==2*t/(1+4*t*t)
    A=[[1+F(0) for _ in range(4)] for i in range(4)]
    for i,j in product(range(2),repeat=2):
        A[i+1][j+2]+=(x if i==j else 1-x)/2
    assert sum(prod(A[r][c] for r,c in enumerate(p)) for p in permutations(range(4)))/24==F(5,4)+P/48
    v=log(2)+2*(float(x)*log(x)+float(1-x)*log(1-x))-log(P)
    assert abs(v-B(float(2*t)))<1e-14
    vals.append(round(v/float(t**4),6))
out['binary_deficit_over_t4_float']=vals
# k>=3. If l cross in one direction, l must cross in the other.
def double(k,d):
    return sum(comb(k,l)**2*fac(k)**2*(d/k)**(2*l)*((1-d)/k)**(2*k-2*l) for l in range(k+1))
for k in range(2,5):
    assert double(k,F(1,3))==sum(prod(1 if (i<k)!=(j<k) else 2 for i,j in enumerate(p))
        for p in permutations(range(2*k)))/F((3*k)**(2*k))
out['double_block_permanent_at_third']=[str(double(k,F(1,3))) for k in range(2,5)]
# Trial lower bound on the optimal row-price upper bound relative to true permanent.
# Integral of Bernoulli subset weights /t is 1/(l * binom(2m,l)).
def clone(m):
    a=F(3,4)
    P=double(m,1-a)
    L=0.
    for i,j in product(range(m+1),repeat=2):
        if i+j:
            q=float((a*i+(1-a)*j)/m)
            L-=q*log(q)*(comb(m,i)*comb(m,j)/((i+j)*comb(2*m,i+j)))
    return -2*m*L-log(P.numerator)+log(P.denominator)
loss=[clone(m) for m in (4,8,16,32,64,128)]
out['clone_log_loss_trial_float']=list(map(lambda x:round(x,7),loss))
out['clone_doubling_slope_target_0.125_float']=[round((y-x)/log(2),6) for x,y in zip(loss,loss[1:])]
# LZ. The plus eigenspace projection is uniform averaging over even translations.
for n in range(2,10):
    sector={0}
    for i in range(n-1):
        sector|={x^(3<<i) for x in sector}
    assert sector=={i for i in range(2**n) if i.bit_count()%2==0}
    assert len({x>>1 for x in sector})==2**(n-1)
    w={x:x+1 for x in sector}
    assert sum(sum(w[x^y] for y in sector)**2 for x in sector)==len(sector)*sum(w.values())**2
out['even_path_orbits']=list(range(2,10))
# Z2. Every pair of conditional biases and two mixing weights on a rational grid.
def h(z):
    return -sum(p*log(p) for p in ((1+z)/2,(1-z)/2) if p)
c=0
for i,j,t in product(range(-8,9),range(-8,9),range(1,8)):
    a,b,p=F(i,8),F(j,8),F(t,8)
    u=p*a+(1-p)*b
    v=p*(a-u)**2+(1-p)*(b-u)**2
    assert v==p*a*a+(1-p)*b*b-u*u
    gap=h(u)-p*h(a)-(1-p)*h(b)-log(2)+h(sqrt(v))
    assert gap>-1e-13 and (abs(gap)<1e-13)==(v==0 or (a==-b and p==F(1,2)))
    c+=1
out['posterior_cases_with_float_entropy']=c
# N2b. Move just one entry per block to the partner in the same row.
sparse={}
for k in range(2,5):
    h=F(1,10*k)
    table=[[F(int(i//k==j//k),k) for j in range(2*k)] for i in range(2*k)]
    for i in (0,k):
        table[i][i]-=h
        table[i][k-i]+=h
    assert all(sum(row)==1 for row in table+list(zip(*table)))
    assert max(map(max,table))<=F(1,k)
    v=sum(prod(table[i][j] for i,j in enumerate(p)) for p in permutations(range(2*k)))
    assert v==((1-h)**2+h*h)*F(fac(k),k**k)**2
    sparse[k]=str(v)
out['one_leak_per_block']=sparse
print(json.dumps(out,indent=2))
