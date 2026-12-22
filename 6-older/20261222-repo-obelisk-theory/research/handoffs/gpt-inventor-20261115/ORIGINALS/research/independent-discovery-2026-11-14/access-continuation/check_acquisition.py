from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import json
import numpy as np

def rank(A):
    A=[list(map(F,r)) for r in A]; n=len(A); m=len(A[0]) if n else 0; k=0
    for j in range(m):
        v=next((i for i in range(k,n) if A[i][j]),None)
        if v is None: continue
        A[k],A[v]=A[v],A[k]; c=A[k][j]; A[k]=[x/c for x in A[k]]
        for i in range(n):
            if i!=k:
                c=A[i][j]; A[i]=[x-c*y for x,y in zip(A[i],A[k])]
        k+=1
        if k==n: break
    return k
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mv(A,v):return [dot(r,v) for r in A]
def quad(A,v):return dot(v,mv(A,v))
def make(n,E,weights):
    p=[F(w,sum(weights)) for w in weights]; J=[[F(0) for j in range(n)] for i in range(n)]
    for (i,j),w in zip(E,p): J[i][j]+=w/2;J[j][i]+=w/2
    return p,J

checks=0; pgf=0; rng=np.random.default_rng(65112026)
for n in range(2,9):
  for loops in [False,True]:
    E=list(combinations_with_replacement(range(n),2) if loops else combinations(range(n),2))
    p,J=make(n,E,list(map(int,rng.integers(1,20,len(E)))))
    eta=[F(i+2,n+3) for i in range(n)]; lam=F(7,3)
    q=mv(J,[1]*n); m=[lam*eta[i]*q[i] for i in range(n)]
    K=[[lam*eta[i]*J[i][j]*eta[j] for j in range(n)] for i in range(n)]
    t=[1/x for x in eta]
    assert mv(K,t)==m and quad(K,t)==lam
    void=lambda g: -2*dot(m,g)+quad(K,g)
    singles=[]
    for i in range(n):
      g=[F(int(j==i)) for j in range(n)]
      vi=void(g); wi=void([x/2 for x in g]); singles.append(vi)
      assert (vi-4*wi)/2==m[i]
      assert 2*(vi-2*wi)==K[i][i]
      if not loops: assert -vi/2==m[i]
    for i,j in combinations(range(n),2):
      g=[int(k==i or k==j) for k in range(n)]
      assert (void(g)-singles[i]-singles[j])/2==K[i][j]
    masks=[]
    for i in range(n):
      g=[F(int(k==i)) for k in range(n)];masks.append(g)
      if loops:masks.append([x/2 for x in g])
    for i,j in combinations(range(n),2):masks.append([F(int(k==i or k==j)) for k in range(n)])
    design=[[-2*x for x in g]+[g[i]*g[j]*(1 if i==j else 2) for i,j in E] for g in masks]
    assert rank(design)==len(masks)==n+len(E)
    for i in range(n):
      g=[int(j==i) for j in range(n)]
      assert dot(m,g)==m[i] and quad(K,g)==K[i][i]
      for j in range(i+1,n):
        g[j]=1
        assert (quad(K,g)-K[i][i]-K[j][j])/2==K[i][j]
        g[j]=0
    for trial in range(12):
      g=[F(int(x),10) for x in rng.integers(0,11,n)]; z=F(0) if trial%2 else F(2,3)
      lhs=lam*sum(w*((1+eta[i]*g[i]*(z-1))*(1+eta[j]*g[j]*(z-1))-1)
                  for (i,j),w in zip(E,p))
      rhs=2*dot(m,g)*(z-1)+quad(K,g)*(z-1)**2
      assert lhs==rhs;pgf+=1
    checks+=1

# Partial-control injectivity without loop coordinates.
partial=[]
for n in range(2,10):
    E=list(combinations(range(n),2))
    def design(h):
        V=[[F(int(k==i))-F(h[i],h[-1])*int(k==n-1) for k in range(n)] for i in range(n-1)]
        return [[u[i]*v[j]+u[j]*v[i] for i,j in E]
                for a,u in enumerate(V) for v in V[a:]]
    good=[1]*(n-1)+[-(n-1)]
    rg=rank(design(good));assert rg==len(E)
    badrank=None
    if n>=3:
        bad=[0]+[1]*(n-2)+[-(n-2)]
        badrank=rank(design(bad)); assert badrank<len(E)
    partial.append({"n":n,"unknown_edges":len(E),"good_rank":rg,"zero_coordinate_rank":badrank})

# Exact rectangle and singular calibration ambiguity.
E=[(0,2),(0,3),(1,2),(1,3)]
for theta in [F(-1,2),F(0),F(1,2)]:
    p,J=make(4,E,[1+theta,1-theta,1-theta,1+theta])
    c,a,b=F(1,2),F(1,4),F(1,4)
    g=[c+a,c-a,c+b,c-b]
    assert quad(J,g)==c*c+theta*a*b
    assert rank(J)==(2 if theta==0 else 4)
p,J=make(4,E,[1]*4)
K=[[v/4 for v in row] for row in J];m=[F(1,8)]*4
for d in [F(-1),F(-1,2),F(0),F(1,2),F(1)]:
    t=[2+d,2-d,2,2];assert mv(K,t)==m and quad(K,t)==1
    JJ=[[t[i]*K[i][j]*t[j] for j in range(4)] for i in range(4)]
    assert JJ[0][2]*JJ[1][3]==JJ[0][3]*JJ[1][2]
    for g in [[F(1,3),F(2,3),F(1,2),F(1)], [1,0,1,0]]:
      # Reconstructing eta and J gives exactly the same observation coefficients.
      eta=[1/x for x in t]; qq=mv(JJ,[1]*4)
      assert dot(m,g)==sum(eta[i]*qq[i]*g[i] for i in range(4))
      assert quad(K,g)==sum(JJ[i][j]*eta[i]*g[i]*eta[j]*g[j] for i in range(4) for j in range(4))

# Literal acquisition simulation: hidden pair events, independent half thinning;
# the recorded array contains only one pooled count per window.
theta=.6; lam=5.; p=np.array([.4,.1,.1,.4]); windows=400000
sim=[]
for sign in [1,-1]:
    g=np.array([.75,.25,.5+sign*.25,.5-sign*.25])
    C=np.zeros(windows,dtype=np.int64)
    for (i,j),w in zip(E,p):
        hidden_events=rng.poisson(lam*w,size=windows)
        C+=rng.binomial(hidden_events,g[i])
        C+=rng.binomial(hidden_events,g[j])
    mean=float(C.mean()); Fhat=float(C.var(ddof=1)-mean)
    truth=2*lam*(.25+theta*sign/16)
    assert abs(Fhat-truth)<.04
    empty=float(np.mean(C==0)); logempty=float(np.log(empty)); true_logempty=-2*lam*.5+truth/2
    assert abs(logempty-true_logempty)<.03
    sim.append({"mask":g.tolist(),"mean":mean,"excess_variance":Fhat,"expected_excess":truth,
                "empty_frequency":empty,"log_empty_frequency":logempty,"expected_log_empty":true_logempty})
out={"status":"PASS","exact_models":checks,"binary_mask_reconstruction_and_optimal_design_ranks":checks,"exact_generating_function_checks":pgf,
     "partial_control_ranks":partial,"singular_fiber_cases":5,
     "simulation":{"seed":65112026,"windows_per_mask":windows,"results":sim,
       "observed_contrast":sim[0]["excess_variance"]-sim[1]["excess_variance"],
       "expected_contrast":lam*theta/4,
       "binary_log_probability_contrast":sim[0]["log_empty_frequency"]-sim[1]["log_empty_frequency"],
       "expected_binary_log_probability_contrast":lam*theta/8}}
Path(__file__).with_name("acquisition-results.json").write_text(json.dumps(out,indent=2)+"\n")
print(json.dumps(out,indent=2))

