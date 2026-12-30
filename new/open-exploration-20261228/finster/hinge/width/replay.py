"""Rebuild the Gram matrix through exterior products, without Pauli representation."""
from itertools import combinations
from fractions import Fraction as Q
import csv
from flint import fmpq_mat as Mat
from flint import fmpq as T,fmpz_poly as Zpoly
if not __debug__:raise SystemExit('enable assertions')
idx=range(5)
pairs=list(combinations(idx,2))
def eye(n):return Mat([[int(i==j) for i in range(n)] for j in range(n)])
def det(v):
    if len(set(v))<5:return 0
    return (-1)**sum(v[i]>v[j] for i,j in pairs)
def metric(f,g):
    z=[(i-j)//2 for i,j in zip(f,g)]
    v=[(i+j)//2 for i,j in zip(f,g)]
    h=sum(t*t for t in v)
    r=Mat([[T(2*v[i]*v[j],h)-int(i==j) for i in idx] for j in idx])
    R=Mat(15,15)
    A=Mat(15,15)
    B=Mat(15,15)
    for i in idx:
        for j in idx:
            R[i,j]=r[i,j]
            A[i,j]=z[i]*z[j]
    # trace of the product of two compressed bivectors
    C=Mat([[z[i]*int(j==k)-z[j]*int(i==k) for k in idx] for i,j in pairs])
    K=2*eye(10)-C*C.transpose()
    for a,(i,j) in enumerate(pairs):
        for b,(k,l) in enumerate(pairs):
            A[a+5,b+5]=K[a,b]
            B[a+5,b+5]=-sum(z[u]*det([i,j,k,l,u]) for u in idx)
            R[a+5,b+5]=r[i,k]*r[j,l]-r[i,l]*r[j,k]
    assert R==R.transpose() and R*R==eye(15)
    return A,B,R
def atlas(F):
    L=15*len(F)
    G=[Mat(L,L),Mat(L,L)]
    for i,j in combinations(range(len(F)),2):
        if sum((p-q)**2 for p,q in zip(F[i],F[j]))!=8:continue
        A,B,R=metric(F[i],F[j])
        for d,g in zip([A,B],G):
            for (a,b),M in zip([(i,i),(i,j),(j,i),(j,j)],[d,d*R,R*d,R*d*R]):
                for h in range(15):
                    for k in range(15):g[15*a+h,15*b+k]+=M[h,k]
    return G
rows=list(csv.DictReader(open('spectrum.csv')))
for name in ('W','D'):
    F=[[j*int(i==k) for i in idx] for j in [-2,2] for k in idx] if name=='W' else [[1-2*((k>>i)&1) for i in range(4)]+[(-1)**k.bit_count()] for k in range(16)]
    A,B=atlas(F)
    for scope,n in [('graph',len(F)*15),('single',15)]:
        expected=Zpoly([1])
        d=1 if name=='W' else 3
        threshold=Q(271,100) if name=='D' and scope=='graph' else Q(5 if name=='D' else 1)
        low=[]
        for r in rows:
            if r['law']!=name or r['scope']!=scope:continue
            assert int(r['denominator'])==d
            poly=Zpoly(list(map(int,r['low_to_high_coefficients'].split())))
            expected*=poly**(2*int(r['multiplicity_per_embedding']))
            if poly[0]:
                # Descartes on [0,threshold] after reversing the interval
                aa,bb=threshold.numerator,threshold.denominator
                test=sum((int(u)*Zpoly([0,aa])**k*Zpoly([bb,bb])**(poly.degree()-k)
                    for k,u in enumerate(poly)),Zpoly([0]))
                signs=[int(c)>0 for c in test if c]
                assert test[0] and test[poly.degree()]
                changes=sum(a!=b for a,b in zip(signs,signs[1:]))
                if changes:
                    assert changes==1
                    low.append((int(poly[0]),int(r['multiplicity_per_embedding'])))
                t=Q(r['gap'])*d; a,b=t.numerator,t.denominator
                # test [0,t] by homogeneous substitution
                z=Zpoly([0])
                for k,u in enumerate(poly):z+=int(u)*Zpoly([a])**k*Zpoly([b,b])**(poly.degree()-k)
                assert all(s*z[0]>0 for s in z)
        assert low==[{('W','graph'):(8,20),('D','graph'):(144,3),('W','single'):(16,3),('D','single'):(324,3)}[name,scope]]
        G=Mat([[d*([A,B,B,A][2*(i//n)+j//n][i%n,j%n])*(2 if i>=n and j<n else 1) for j in range(2*n)] for i in range(2*n)])
        N,D=G.numer_denom();assert D==1
        assert N.charpoly()==expected
        print(name,scope,2*n,'matched integral characteristic polynomial and identified least positive factor')

# Recover the exact limiting overlap law directly from five-bit masks.
masks=[v for v in range(32) if v.bit_count()%2==0]
def val(i,j):return Q(5-2*(i^j).bit_count(),5)
cap={i:{x for x in masks if val(x,i)<0} for i in masks}
for i,X in cap.items():
    assert len(X)==5
    for j,Y in cap.items():
        t=val(i,j)
        assert sum(val(x,j) for x in X)==-3*t
        assert sum(val(x,j)**2 for x in X)==Q(4,5)+t*t
        if t==Q(1,5):
            assert len(X&Y)==2
            assert sum((val(x,j)-Q(1,5))**2 for x in X)==2*Q(16,25)
        elif t<0:assert not X&Y
for i in masks:
    for j in cap[i]:
        nc=[sum(x in X for k,X in cap.items() if k not in [i,j]) for x in masks]
        assert sorted(nc)==[4]*10+[5]*6
        assert sum(t*(t-1) for t in nc)==240
print('all 80 ordered deletions verified, exact conditional first and second moments and overlap')
# Direct integer scales for the collision recovery and final implications.
assert 2*40**16*10**(4810*16+4800+4+18000) < 10**100000
assert 120*10**1190+62+112 < 20*10**1200
assert 10**3530+14 < 10**3676
assert 10**25+10**44+2*10**10+10**46<10**47
assert 11*(10**9+1)*200 < 10**14
assert ((4000*30)**2*60)*100 < 10**14
assert 6400*2+72*7 < 7*100000
print('diagonal concentration, coverage, local and transport integer reserves verified')
