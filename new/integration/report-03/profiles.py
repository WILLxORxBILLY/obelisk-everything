"""Test profile LP feasibility with exact primal or Farkas verification.
All vertices are preparable. -1 means no edge. A menu is a dict of request labels.
"""
import itertools as it, json, sys
from fractions import Fraction as Q
from pathlib import Path
import numpy as np
from scipy.optimize import linprog

def solve(menus,letters,inv=()):
    n=len(menus)
    sets=[tuple(i for i in range(n) if j>>i&1) for j in range(1<<n)]
    S=[s for s in sets if all(menus[i][b]==menus[j][b] for i,j in it.combinations(s,2)
          for b in menus[i].keys() & menus[j].keys())]
    k=len(S)
    def arrow(a,s,t):return all(letters[a][i] in t or letters[a][i]==-1 for i in s)
    edges=[(a,u,v) for a in range(len(letters)) for u,s in enumerate(S) for v,t in enumerate(S)
           if arrow(a,s,t) and all(arrow(b,t,s) for f,b in inv if f==a)]
    # inv adds reverse requirements to the indicated forward matching.
    N=2*k*len(letters)
    A=np.zeros((N+n,k+len(edges)+n),dtype=int)
    for a in range(2*len(letters)):A[k*a:k*(a+1),:k]=-np.eye(k,dtype=int)
    for j,(a,u,v) in enumerate(edges):
        A[2*a*k+u,k+j]=1
        A[(2*a+1)*k+v,k+j]=1
    for j,s in enumerate(S):
        for i in s:A[N+i,j]=1
    A[N:,-n:]=-np.eye(n,dtype=int)
    b=np.array([0]*N+[1]*n)
    obj=np.array([1]*k+[0]*(A.shape[1]-k))
    lp=linprog(obj,A_eq=A,b_eq=b)
    def rat(vec):return np.array([Q(float(z)).limit_denominator(100000) for z in vec],object)
    if lp.success:
        x,y=rat(lp.x),rat(lp.eqlin.marginals)
        assert min(x)>=0 and (A@x==b).all() and (A.T@y<=obj).all() and b@y==obj@x
        return dict(minLP=str(obj@x),profiles=S,flows=edges,x=list(map(str,x)),dual=list(map(str,y)))
    assert lp.status==2
    res=linprog(np.zeros(len(b)),A_ub=-A.T,b_ub=np.zeros(A.shape[1]),
            A_eq=[b],b_eq=[-1],bounds=(None,None))
    assert res.success
    y=rat(res.x)
    assert (A.T@y>=0).all() and b@y==-1
    return dict(minLP=None,profiles=S,flows=edges,farkas=list(map(str,y)))

def brute(menus,letters,cap):
    # Independent search over actual permutations and root selections.
    for d in range(1,cap+1):
        for P in it.product(it.permutations(range(d)),repeat=len(letters)):
            for roots in it.product(range(d),repeat=len(menus)):
                if roots[0]:continue
                stack=list(enumerate(roots)); seen=set(); out={}
                while stack:
                    i,x=stack.pop()
                    if (i,x) in seen:continue
                    seen.add((i,x))
                    if any(out.setdefault((x,b),v)!=v for b,v in menus[i].items()):break
                    for f,p in zip(letters,P):
                        if f[i]>=0:stack.append((f[i],p[x]))
                else:return d

def run():
    cases={}
    def check(name,m,l,expect):
        sol=solve(m,l)
        size=brute(m,l,4)
        assert size==expect and sol['minLP']==(str(expect) if expect else None)
        cases[name]=dict(menus=m,letters=l,certificate=sol,minimum=size)
    check('merge',[{'b':i} for i in range(3)],[[2,2,-1]],4)
    check('absorbing',[{'b':0},{'b':1}],[[1,1]],None)
    check('differentNames',[{'b':0},{'c':1}],[[1,1]],1)
    check('oneKeep',[{'b':'1/3'},{'b':0}],[[1,-1]],2)
    check('return',[{'b':0},{'b':0},{'b':1}],[[0,2,1]],3)
    # Reverse only on a promised subset. Separate letters suffice, enforcing physical inverses fails.
    menus=[{'q':0},{'q':1}]
    letters=[[1,-1],[-1,1]]
    check('separate',menus,letters,2)
    rev=solve(menus,letters,[(0,1)])
    assert rev['minLP'] is None
    cases['inverse']=dict(menus=menus,letters=letters,certificate=rev,minimum=None,inverse=[[0,1]])
    summary={}
    for n,numLetters in [(2,2),(3,1)]:
        for mode in [0,1,2]:
            menus=[{str(i if mode==1 else 0):i} if not (mode==2 and i==0) else {} for i in range(n)]
            counts={}
            for letters in it.product(list(it.product(range(-1,n),repeat=n)),repeat=numLetters):
                sol=solve(menus,letters)
                d=brute(menus,letters,4)
                if d:assert sol['minLP'] and Q(sol['minLP'])<=d
                else:assert sol['minLP'] is None
                key=str(d or 'impossible')
                counts[key]=counts.get(key,0)+1
            summary[f'{n} states, {numLetters} letters, menu {mode}']=counts
    return dict(cases=cases,counts=summary,filter=[dict(n=n,exposure=str((2+Q(1,2**n))/3),posterior=str(Q(1,2**(n+1)+1))) for n in range(17)])
if __name__=='__main__':
    x=run()
    file=Path('certificates/profiles.json')
    blob=json.dumps(x,sort_keys=True,indent=1)+'\n'
    if '--write' in sys.argv:file.write_text(blob)
    assert file.read_text()==blob
    print('Exact transport and permutation comparison',x['counts'])
