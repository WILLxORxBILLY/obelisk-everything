"""Exact Gram enclosures. Binary numerics propose endpoints only."""
import sys, json, math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import *
from itertools import combinations_with_replacement as multi
from collections import defaultdict
import numpy as np
import sympy as sy
assert __debug__

def inertia(A,k,den,B,first=False):
    # A integer; physical map A/B; test negative inertia of A'A - (B*k/den)^2 I.
    d=len(A[0])
    T=[[sum(int(v[i])*int(v[j]) for v in A)*den**2-(B*k)**2*(i==j) for j in range(d)]for i in range(d)]
    prev=1;count=0
    for u in range(d):
        pivot=T[u][u]
        if first and pivot<=0:return 1
        if not pivot:raise ArithmeticError('zero leading pivot')
        count+=int(pivot*prev<0)
        for i in range(u+1,d):
            for j in range(i,d):
                v=pivot*T[i][j]-T[u][i]*T[u][j]
                T[i][j]=T[j][i]=v//prev
        prev=pivot
    return count

def integer(m,p):
    T=max(t for t,i in p)
    return [[z*4**(T-t) for z in r]for r,(t,i) in zip(rows(m,p),p)],4**T

def inspect(m,p,full=True):
    A,B=integer(m,p)
    a=np.array(A,dtype=float)/B
    vals=np.linalg.svd(a,compute_uv=False)[::-1]
    intervals=[]
    for i,v in enumerate(vals):
        if not full and i not in (0,len(vals)-1):continue
        den=10**13
        lo,hi=math.floor(v*den)-2,math.ceil(v*den)+2
        assert lo>0 and inertia(A,lo,den,B)<=i<inertia(A,hi,den,B)
        intervals.append([lo,hi])
    res=dict(plan=p,den=den,intervals=intervals)
    if full:
        M=sy.Matrix(A)/B
        inv=M.inv()
        res.update(det=str(M.det()),inf_gain=str(max(sum(abs(x)for x in inv.row(i))for i in range(inv.rows))))
    return res

def optimal():
    m=5
    # All taps at most once per time. Odd/even t act on disjoint sets of unknowns.
    P=[(t,i) for t in range(1,m) for i in range(m)]
    A,B=integer(m,P)
    blocks=[]
    for s in (1,0):
        J=[i for i,(a,b) in enumerate(cells(m))if (a+b)%2==s]
        choices=[]
        for I in combinations([i for i,(t,_)in enumerate(P) if t%2==s],len(J)):
            cuts=set(P[i][1] for i in I)
            mat=[[A[i][j]for j in J]for i in I]
            val=np.linalg.svd(np.array(mat)/B,compute_uv=False)[-1]
            choices.append((I,cuts,mat,val))
        blocks.append(choices)
    policies={'fixed':lambda c,p:c=={0,1,2} and p.count(2)==2,
              'rhythm':lambda c,p:len(c)==3 and p.count(2)==2,
              'stationary':lambda c,p:len(c)<=3,'free':lambda c,p:True}
    out={}
    for key,test in policies.items():
        def candidates():
            for a in blocks[0]:
                for b in blocks[1]:
                    I=sorted(a[0]+b[0])
                    c=a[1]|b[1];p=[P[i][0]for i in I]
                    if test(c,p):yield a,b,I
        def score(z):return (round(min(z[0][-1],z[1][-1]),12),-len(z[0][1]|z[1][1]))
        best=max(candidates(),key=score)
        ans=inspect(m,[P[i] for i in best[2]])
        hi=ans['intervals'][0][1]
        ruled={a[0] for choices in blocks for a in choices if inertia(a[2],hi,ans['den'],B,True)}
        # Any rival at or above the lower endpoint must share the same
        # algebraic least root. Compare integer Gram characteristic polynomials.
        lo=ans['intervals'][0][0]
        near={a[0] for choices in blocks for a in choices if inertia(a[2],lo,ans['den'],B,True)}
        x=sy.Symbol('x')
        def poly(a):
            M=sy.Matrix(a[2])
            return sy.Poly((M.T*M).charpoly(x).as_expr(),x)
        target=poly(best[0])*poly(best[1])
        l,h=[sy.Rational(B*j,ans['den'])**2 for j in (lo,hi)]
        assert target.count_roots(l,h)==1
        count=ties=0
        for a,b,I in candidates():
            assert a[0] in ruled or b[0] in ruled
            if a[0] not in near and b[0] not in near:
                assert target.gcd(poly(a)*poly(b)).count_roots(l,h)==1
                ties+=1
            count+=1
        ans['tested']=count
        ans['ties']=ties
        out[key]=ans
    return out

def lattice(policies):
    n=6;J=cells(n-1)
    Z=list(multi(range(n),2))
    # Canonical integer difference can cancel common atoms.
    result={}
    for q in range(2,6):
        fibres=defaultdict(list)
        for w in multi(Z,q):
            key=tuple(sorted(b for a,b in w)),tuple(a for a,b in w)
            v=tuple(sum(i<=a and j<=b for i,j in w)for a,b in J)
            fibres[key].append((w,v))
        diff={}
        for states in fibres.values():
            for (w,x),(z,y)in combinations(states,2):
                v=tuple(i-j for i,j in zip(x,y))
                diff.setdefault(v,[w,z])
        vectors=np.array(list(diff),dtype=np.int64)
        rec=dict(differences=len(diff),sizes={})
        for name,p in policies.items():
            M,B=integer(5,p['plan'])
            vals=np.abs(vectors@np.array(M).T).max(axis=1)
            k=int(vals.argmin())
            assert vals[k]>0
            rec['sizes'][name]=dict(gap=str(F(int(vals[k]),B*q)),tables=diff[tuple(vectors[k])])
        result[q]=rec
    return result

if __name__=='__main__':
    plans=optimal()
    plans['left']=inspect(5,plan(5))
    plans['central']=inspect(5,central(5))
    data=dict(six=plans,lattice=lattice(plans),series={})
    for m in range(2,13):
        data['series'][m]={name:inspect(m,p,False)for name,p in [
            ('left',plan(m)),('central',central(m)),('all',[(t,i)for t in range(1,m) for i in range(m)])]}
    print(json.dumps(data,indent=1))
