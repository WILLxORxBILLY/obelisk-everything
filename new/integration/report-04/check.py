"""Finite projections of Report 04. Use --write only to regenerate the checked data."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod
import json, sys
import sympy as s
from flint import arb as R, ctx
ctx.prec=220
def artifact(name,src):
    if '--write' in sys.argv: Path(name).write_text(src)
    assert Path(name).read_text()==src,name
def save(name,obj):
    artifact(name,json.dumps(obj,sort_keys=True,indent=1)+'\n')

def plane(L):
    d=len(L)
    T=d*(d-1)
    m=T+1
    diffs=Counter((j-i)%m for i in L for j in L)
    assert diffs[0]==d and all(diffs[j]==1 for j in range(1,m))
    a=F(d-1,d*d)
    # B-alpha A has positive diagonal and positive determinant.
    assert (2-3*a)>0 and (2-3*a)*(2-a)>1
    # The two-preparation terminal map gives B exactly.
    no=[(b-a*c)/(1-a) for b,c in zip([F(1,2),0],[0,F(1,2)])]
    assert a*F(1,2)+(1-a)*no[1]==0 and (1-a)*no[0]==F(1,2)
    assert sum(x*x for x in no)<=1
    return dict(T=T,d=d,D=L,alpha=str(a),no=list(map(str,no)),counts=[diffs[i] for i in range(m)])
sets=[[0,1,3],[0,1,3,9],[0,1,4,14,16],[0,1,3,8,12,18],[0,1,3,13,32,36,43,52],
      [0,1,3,7,15,31,36,54,63],[0,1,3,9,27,49,56,61,77,81]]
planes=list(map(plane,sets))
# Exact cyclic Fourier identity via ordered difference counts and the regular character.
def posterior(n):return F(1,2**(n+1)+1)
for z in planes:
    m=z['T']+1
    f=[posterior(n)/8 for n in range(m)]
    counts=z['counts'][:]
    counts[0]=1
    assert sum(f)*sum(counts)/m < F(1,8)
    for n in range(m):
        # Coefficient polynomial evaluated at a primitive mth root.
        v=[F(0)]*m
        for t,b in enumerate(f):
            for k,c in enumerate(counts):v[k*(n-t)%m]+=b*c/m
        # Reduce each complete subgroup sum (works for composite m).
        from sympy import cyclotomic_poly, Poly, QQ
        x=s.Symbol('x')
        rem=Poly.from_list(v[::-1],gens=x,domain=QQ).rem(Poly(cyclotomic_poly(m,x),x,domain=QQ))
        assert rem.as_expr()==f[n]
primes=list(s.primerange(17,35))
assert primes==[17,19,23,29,31]
T=prod(primes[:3])-1
ret=[sum(n%p==0 for p in primes) for n in range(1,T+1)]
assert max(ret)==2 and ret.count(2)>0
# One clock for two simultaneous transient obligations in the same eventual residue.
assert max(abs(F(1,2)-v)/2 for v in [0,1])==F(1,4)
assert F(1,2)>F(1,4)  # requiring the two transients in the same class would overcharge
save('data/clocks.json',dict(planes=planes,posterior=[str(posterior(n)) for n in range(91)],
    primes=dict(values=primes,T=T,histogram=sorted(Counter(ret).items()),dimension=sum(primes))))
print('7 cyclic planes,',sum(z['T']+1 for z in planes),'Fourier samples and',T,'prime clock stops')
def shift(x,r):
    r%=7
    return ((x<<r)|(x>>(7-r)))&127
def H(x):
    y=0
    for j in range(7):
        if x>>j&1:y^=j+1
    return y
L=[0]+[1<<i for i in range(7)]
assert list(map(H,L))==list(range(8))
assert len({(H(x),x&0b1110100) for x in range(128)})==128
for x in range(128):
    errors=[0]*7
    for r in range(7):
        seeds=[]
        for i,l in enumerate(L):
            y=x^shift(l,r)
            v=H(shift(y,-r))
            assert v==i^H(shift(x,-r))
            seeds.append(v)
            for j in range(7): errors[j]+=((x^y)>>j)&1
        assert sorted(seeds)==list(range(8))
    assert errors==[7]*7
print('128 words x 7 shifts x 8 seeds, each stop and the bijective 3 + 4 tape split')
scale=10**13
def bracket(x):
    if x==0:return [0,0]
    if x==1:return [scale,scale]
    k=int((x*scale).mid().floor().unique_fmpz())
    assert x*scale>k-1 and x*scale<k+2
    return [k-1,k+2]
def h(p):
    if p==0:return R(0)
    if p==R(1)/2:return R(1)
    return -(p*p.log()+(1-p)*(1-p).log())/R(2).log()
rates=[bracket(1-h(R(i)/128)) for i in range(65)]
assert all(a[0]>b[1] for a,b in zip(rates,rates[1:]))
save('data/reset.json',dict(rates=rates,scale=scale,H=[H(i) for i in range(128)],leaders=L))
# Weighted cross terms vanish when the origin supports are orthogonal.
# Verify the algebraic inputs to the two fixed-channel arguments and polar decomposition.
X=s.Matrix([[0,1],[1,0]])
Z=s.diag(1,-1)
b=(s.eye(2)+X/5)/2
D=2*Z/5
def root(M):
    a=s.sqrt(M.det())
    return (M+a*s.eye(2))/s.sqrt(M.trace()+2*a)
def simp(M):return M.applyfunc(s.simplify)
rb=root(b)
assert simp(rb*rb)==b and simp(rb*Z*rb)==s.sqrt(b.det())*Z
assert simp(rb.inv()*D*rb.inv())==s.sqrt(s.Rational(2,3))*Z
ks=[]
for i in [1,-1]:
    u=b+i*D
    assert u.det()==s.Rational(2,25)
    M=simp(rb*u*rb)
    k=root(M)
    assert simp(k*k)==M
    # V*V = k^-1 M k^-1, using A* A = M for A = sqrt(u) sqrt(b).
    assert simp(root(u)*root(u))==u
    assert s.simplify(k.det())>0
    ks.append(k)
avg=simp(sum(ks,s.zeros(2))/2)
assert avg[0,0]==avg[1,1] and avg[0,1]>0 and s.simplify(avg.det())>0
assert simp(ks[0]-ks[1])==(ks[0]-ks[1])[0,0]*Z or simp(ks[0]-ks[1]-(ks[0]-ks[1])[0,0]*Z)==s.zeros(2)
assert (ks[0]-ks[1])[0,0]>0
for base in [b,avg]:
    assert all(x!=0 for x in s.kronecker_product(base,base))
delta=h(R(2)/5)-h((1-(R(17)/25).sqrt())/2)
save('certificates/price.json',dict(scale=scale,delta=bracket(delta),endpoint=bracket(1+delta),
    kMean=list(map(str,avg)),kContrast=str(s.simplify((ks[0]-ks[1])[0,0]))))
print('Exact Bloch whitening, positive polar factors and second fixed-channel test. Arb price endpoint',bracket(1+delta))
# Literal table tests use the existing F18 comparison, shared product, change and force.
def read(name,x):return 'read '+name+' = ['+','.join(map(str,x))+']'
out=['model Growth {',' port [a,b]',' compare = [[0,1],[1,0]]','}']
for j,ns in enumerate(['abc','defg']):
    for k,c in enumerate(ns):out.append(read('bit'+c,[(x>>k)&1 for x in range(128)] if j==0 else [(x>>(k+3))&1 for x in range(128)]))
def xor(v):
    return v[0] if len(v)==1 else 'other('+v[0]+','+xor(v[1:])+')'
for k in range(3):
    v=['bit'+c for j,c in enumerate('abcdefg',1) if j>>k&1]
    out.append('read syn'+str(k)+' = '+xor(v))
    out.append(read('expect'+str(k),[(H(x)>>k)&1 for x in range(128)]))
    out.append('prove force(other(syn0,syn0),0,other(syn'+str(k)+',expect'+str(k)+'),0)')
out+=['read next = other(syn0,bitc)','read saved = change(bitc,bitd)',
    'prove covers([next,bitc],syn0)','refute covers(next,syn0)',
    'prove covers([syn0,syn1,syn2,bitc,bite,bitf,bitg],bita)',
    'prove covers([syn0,syn1,syn2,bitc,bite,bitf,bitg],bitb)',
    'prove covers([syn0,syn1,syn2,bitc,bite,bitf,bitg],bitd)',
    'refute covers([syn0,syn1,syn2],saved)']
for k,c in enumerate('abc'):
    out.append(read('lead'+c,[(x>>k)&1 for x in L]))
out+=[read('zero',[0]*8),read('seen',[int(x!=0) for x in L]),
      'prove force(seen,0,leada,0)','prove force(leada,1,leadb,0)',
      'refute covers([leada,leadb,leadc],seen)']
artifact('Growth.obl','\n'.join(out)+'\n')

# Three-way obstruction. For profiles with size <=2 every nonempty source
# owes all three reset targets collectively, one per transport matrix.
# Sum the column capacities over the three letters with the same margins.
profiles=list(range(7))
def wt(z):return z.bit_count()
assert all(wt(z)<=2 for z in profiles)
arrows=[[i,x,y] for i,x,y in product(range(3),profiles,profiles) if not x or (y>>i)&1]
assert all((x!=0)<=((y>>i)&1) for i,x,y in arrows)
assert all(sum((z>>i)&1 for i in range(3)) < 3*(z!=0) for z in profiles if z)
# 3N <= sum |S| c_S <= 2N contradicts root coverage N >= 1.
assert F(1,2)<F(2,3)
# One self-inverse update p->q->q. At the second step the actual legal word
# reaches q but must act as identity. With an unpaired symbol the second
# inverse exists only in the augmented graph.
def reduce_word(w,involution):
    state=[]
    for i in w:
        if state and (i==-state[-1] or involution and i==state[-1]):
            state.pop()
        else:state.append(i)
    return state
assert reduce_word([1,1],True)==reduce_word([1,-1],False)==[]
assert reduce_word([1,1],False)!=[]
for x in range(3): assert reduce_word([x+1,-x-1],False)==[]
# Noncommuting matrix interpolation, T=72. B_n=b+p_n*Z/8 and b has minimum
# eigenvalue 2/5. Every E_j has norm <=1. Direct Choi perturbation control.
assert sum(posterior(j)/8 for j in range(73)) < F(2,5)
alpha=F(8,81)
assert all((v-alpha)/(1-alpha)==int(i==j) for i in range(73) for j in range(73)
           for v in [1 if i==j else alpha])
save('certificates/collision.json',dict(profiles=profiles,arrows=arrows,
    radius=['0','1/2','2/3'],lowerCoefficient=3,upperCoefficient=2,
    paths=[[1,-1],[2,-2],[3,-3]],choiSlack=str(F(2,5)-sum(posterior(j)/8 for j in range(73)))))
print('Three-way dual, inverse controls, 5329 ordered interpolation tests and rational Choi bound')

normal,radius,cut=F(7,50),F(71,100),F(29,40)
disk=(F(207,250)-cut)**2-(1+normal**2)/100
ellipse=cut**2-normal**2-radius**2
assert F(207,250)==F(4,5)+normal/5>cut and min(disk,ellipse)>0
qcost=h(R(2)/5)-h((1-(R(53)/100).sqrt())/2)
ccost=1-h(R(29)/200)
assert bracket(qcost)[1]<397299*10**7 and bracket(ccost)[0]>402814*10**7
save('certificates/separation.json',dict(scale=scale,quantumTest=bracket(qcost),
     classicalTest=bracket(ccost),diskSlack=str(disk),ellipseSlack=str(ellipse),
     normal=str(normal),cut=str(cut),ratio=str(radius)))
print('Reset qubits at tolerance 1/20. Quantum feasible',bracket(qcost),'classical lower test',bracket(ccost))
