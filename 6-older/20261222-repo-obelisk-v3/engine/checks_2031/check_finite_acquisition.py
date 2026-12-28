"""Exact model checks and numerical designs; no paired labels supplied to estimators."""
from fractions import Fraction as F
from itertools import product, combinations
from math import exp, log, sqrt, ceil, comb, factorial
from pathlib import Path
import json
import numpy as np

out = {}

def v(a, K, g):
    return -sum(x*y for x,y in zip(a,g))+sum(g[i]*K[i][j]*g[j] for i in range(len(g)) for j in range(len(g)))

checks=0
for n in range(2,7):
    K=[[F((i+1)*(j+1),100) for j in range(n)] for i in range(n)]
    a=[2*sum(row)+1 for row in K]
    for h in (F(1),F(1,3),F(1,10)):
        vi=[]; wi=[]
        for i in range(n):
            g=[F(0)]*n;g[i]=h;vi.append(v(a,K,g));g[i]=h/2;wi.append(v(a,K,g))
            assert 2*(vi[-1]-2*wi[-1])/h**2==K[i][i]
            assert (vi[-1]-4*wi[-1])/h==a[i]
            checks+=2
        for i,j in combinations(range(n),2):
            g=[F(0)]*n;g[i]=g[j]=h
            assert (v(a,K,g)-vi[i]-vi[j])/(2*h*h)==K[i][j]
            checks+=1
out['exact_pair_reconstruction_checks']=checks

def cluster_v(marks,eta,g):
    total=F(0)
    for b,rate in marks:
        p=F(1)
        for bi,ei,gi in zip(b,eta,g):p*=(1-ei*gi)**bi
        total+=rate*(p-1)
    return total

def mixed_fd(marks,eta,alpha,h):
    value=F(0)
    for js in product(*(range(x+1) for x in alpha)):
        weight=(-1)**(sum(alpha)-sum(js))
        for ai,ji in zip(alpha,js):weight*=comb(ai,ji)
        value+=weight*cluster_v(marks,eta,[j*h for j in js])
    return value/h**sum(alpha)

checks=0
for q in range(2,6):
    n=3;eta=[F(1,2),F(2,3),F(3,4)]
    marks=[(b,F(1+sum((i+1)*bi for i,bi in enumerate(b)),100))
           for b in product(range(q+1),repeat=n) if 1<=sum(b)<=q]
    for alpha in product(range(q+1),repeat=n):
        if sum(alpha)!=q:continue
        rate=dict(marks)[alpha]
        target=(-1)**q*rate
        for ai,ei in zip(alpha,eta):target*=factorial(ai)*ei**ai
        assert mixed_fd(marks,eta,alpha,F(1,q+1))==target
        checks+=1
out['exact_top_order_repeated_mark_checks']=checks

eta=[F(1,2),F(2,3),F(3,4),F(4,5)]
marks=[((1,1,1,1),F(2)),((1,1,0,0),F(3))]
assert mixed_fd(marks,eta,(1,1,0,0),F(1,3))==5*eta[0]*eta[1]
out['simple_mark_inclusive_not_exclusive_check']=True

def minimize(fn,lo,hi):
    # Golden section, deterministic one-dimensional smooth design objectives.
    z=(sqrt(5)-1)/2;c=hi-z*(hi-lo);d=lo+z*(hi-lo)
    for _ in range(150):
        if fn(c)<fn(d):hi=d;d=c;c=hi-z*(hi-lo)
        else:lo=c;c=d;d=lo+z*(hi-lo)
    options=[(lo+hi)/2,1.0]
    return min(options,key=fn)

design=[]
for A,k in [(4,.5),(20,1),(80,1)]:
    h=min(1,4/A)
    def asym(h):
        return (sqrt(np.expm1(A*h-2*k*h*h))+2*sqrt(np.expm1(A*h/2)))**2/(4*h**4)
    hopt=minimize(asym,1e-6,1)
    eps=.1;L=log(6/.05)
    N=ceil(27*L*exp(A*h)/(eps**2*h**4))
    design.append(dict(A=A,k=k,h_guarantee=h,h_local_allocation_opt=hopt,
                       conservative_to_local_variance_ratio=asym(h)/asym(hopt),
                       p_single=exp(-A*h/2),p_pair=exp(-A*h+2*k*h*h),
                       certified_windows_per_mask=N,absolute_K_target=eps,confidence=.95,
                       local_optimal_total_variance_coefficient=asym(hopt)))
out['two_bin_designs']=design

rng=np.random.default_rng(16112026)
A=20.;k=1.;h=.2;N=2_000_000;reps=5000
p=np.array([exp(-A*h/2),exp(-A*h/2),exp(-A*h+2*k*h*h)])
counts=rng.binomial(N,p,size=(reps,3))
logs=np.log(counts/N)
est=(logs[:,2]-logs[:,0]-logs[:,1])/(2*h*h)
L=log(6/.05);e=sqrt(12*L/(N*min(p)));bound=3*e/(2*h*h)
assert e<=1
out['stationary_binary_simulation']=dict(repetitions=reps,windows_per_mask=N,A=A,k=k,h=h,
    mean_estimate=float(est.mean()),sd_estimate=float(est.std()),
    rmse=float(np.sqrt(np.mean((est-k)**2))),certified_absolute_radius=bound,
    fraction_inside_bound=float(np.mean(abs(est-k)<=bound)),
    empty_probability_min=float(min(p)),note='Binomial aggregate draws from exact binary law; synthetic, not empirical.')

def kl(x,p):
    r=0.
    if x:r+=x*log(x/p)
    if x<1:r+=(1-x)*log((1-x)/(1-p))
    return r

def interval(x,N,L):
    lo=0.;hi=x
    if x==0:lower=0.
    else:
        for _ in range(70):
            m=(lo+hi)/2
            if kl(x,m)>L/N:lo=m
            else:hi=m
        lower=hi
    lo=x;hi=1.
    if x==1:upper=1.
    else:
        for _ in range(70):
            m=(lo+hi)/2
            if kl(x,m)>L/N:hi=m
            else:lo=m
        upper=lo
    return lower,upper

example=[]
for c in counts[0]:
    l,u=interval(c/N,N,L);example.append((l,u))
lower=(log(example[2][0])-log(example[0][1])-log(example[1][1]))/(2*h*h)
upper=(log(example[2][1])-log(example[0][0])-log(example[1][0]))/(2*h*h)
out['observed_KL_interval_example']=dict(K_interval=[lower,upper],confidence=.95,N_per_mask=N,
    counts=[int(c) for c in counts[0]],point_estimate=float(est[0]))

# Nonstationary rates: averaging exponentials differs from averaging logs.
drifts=[]
for d in (.1,.5,1.):
    bias=log((exp(d)+exp(-d))/2)
    assert 0<=bias<=d*d/2+1e-14
    drifts.append(dict(log_deviation=d,actual_log_mixture_bias=bias,bound=d*d/2))
out['centered_drift_bound']=drifts

# Support and nuisance design ranks, using the exact masks in the theorem.
ranks=[]
for s,r in [(1,4),(2,3),(3,2)]:
    n=s*r;edges=[(i,j) for i,j in combinations(range(n),2) if i//r==j//r]
    masks=[]
    for i in range(n):
        g=np.zeros(n);g[i]=1;masks.append(g)
    for i,j in edges:
        g=np.zeros(n);g[i]=g[j]=1;masks.append(g)
    X=np.array([list(-g)+[2*g[i]*g[j] for i,j in edges] for g in masks])
    rank=int(np.linalg.matrix_rank(X));assert rank==n+len(edges)
    ranks.append(dict(sectors=s,radial_bins=r,n=n,allowed_edges=len(edges),settings=len(masks),rank=rank,
                      dense_ordered_settings=n*(n+1)//2))
out['geometry_support_rank_checks']=ranks

# Specific binary-only affine-control confounding.
# g=(c,z): delta K_12=d, delta a_2=2cd => delta v identically zero.
for z in (F(1,4),F(1,2),F(3,4)):
    c=F(1,2);d=F(1,10)
    assert -2*c*d*z+2*d*c*z==0
out['binary_affine_nuisance_confounding']=True

# Category encoding: every proper marginal/response of parity is unchanged.
parity_checks=0
for m in range(2,6):
    tuples=list(product((-1,1),repeat=m))
    def parity_prob(xs,theta):
        sign=1
        for x in xs:sign*=x
        return (1+theta*sign)/2**m
    for choices in product((None,-1,1),repeat=m):
        order=sum(x is not None for x in choices)
        if order>=m:continue
        sums=[]
        for theta in (F(0),F(7,10)):
            sums.append(sum(parity_prob(xs,theta) for xs in tuples
                            if all(c is None or c==x for c,x in zip(choices,xs))))
        assert sums[0]==sums[1]
        parity_checks+=1
    # Corrected top response is exactly lambda times the full categorical law.
    eta=[F(i+2,i+3) for i in range(m)]
    lam=F(7,3)
    recovered=[]
    for xs in tuples:
        R=lam*parity_prob(xs,F(7,10))
        for e in eta:R*=e
        W=R
        for e in eta:W/=e
        recovered.append(W)
    assert sum(recovered)==lam
    assert [x/lam for x in recovered]==[parity_prob(xs,F(7,10)) for xs in tuples]
out['exact_parity_lower_response_checks']=parity_checks
out['exact_categorical_top_recovery_cases']=4

def mutual_information(p):
    rows=p.sum(axis=1);cols=p.sum(axis=0)
    return float(sum(p[i,j]*log(p[i,j]/(rows[i]*cols[j]))
                     for i in range(2) for j in range(2) if p[i,j]>0))
eff=[]
for s in (1.,.1,.01,.001):
    p=np.array([[.8*s,.2*s],[.2,.8]])/(1+s)
    odds=p[0,0]*p[1,1]/(p[0,1]*p[1,0])
    assert abs(odds-16)<1e-12
    eff.append(dict(row_gain=s,odds=odds,kappa_2_nats=mutual_information(p)))
out['same_odds_different_kappa']=eff

outpath=Path(__file__).with_name('results.json')
outpath.write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
