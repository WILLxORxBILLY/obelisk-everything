"""Exact rational projective verifier and conditional bridge elimination.
Rows act on the right. A tuple contains the 14 oriented returns of recipe.plan,
then one projective-coordinate vector for each listed bridge."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from recipe import *
from sympy import Matrix, eye, zeros
import itertools as it
one=eye(4)
def along(d,t,u):
 v=d[I[edge(t,u)]]
 return v if t<u else v.inv()
def word(d,f):
 v=one
 for i,s in f:v=v*(d[i] if s>0 else d[i].inv())
 return v
def prepare(plan0,readings):
 b,T,S,L,M,steps,counts=plan0
 d=dict.fromkeys(T,one)
 for h,(p,u,v,_),m in zip(S,L,readings,strict=True):
    d[h]=along(d,u,p)*m*along(d,p,v)
 decode(d,steps[:487],lambda a:a.inv(),lambda a,b:a*b,lambda a:-a)
 assert all(word(d,f)==-one for f in F if all(i in ax.grid for i,s in f))
 return d
def local_basis(d,k):
 t,u=E[k];x=t^u
 names=[a for a in Ts if t in paths[a]and all(edge(h,x)in Pset for h in a)]
 assert len(names)==5 and names[-1] in Ts[10:]
 cols=[]
 for a in names:
    A=word(d,paths[a][t]);B0=word(d,paths[a][u])
    cols.append(Matrix.hstack(*[(A*e+e*B0).reshape(16,1)for e in units]))
 sol=Matrix.vstack(*cols).nullspace()
 assert len(sol)<=4
 return [v.reshape(4,4)for v in sol]
units=[Matrix(4,4,lambda i,j:int(4*i+j==h))for h in range(16)]
def basis(d,k):
 # Intersect the transported equations of the other five core starts.
 # Residual grade stays fixed, so the chosen orientations are coherent.
 t0,u0=E[k];x=t0^u0
 sol=local_basis(d,k)
 steps={t0:(one,one)};todo=[t0]
 for t in todo:
    L,R=steps[t];u=t^x
    for y in points(BB):
        if edge(y,x)in Pset and B[t][y] and t^y not in steps:
            steps[t^y]=(-along(d,t^y,t)*L,R*along(d,u,u^y));todo.append(t^y)
    if t==t0 or not sol:continue
    for a in Ts[:10]:
        if t not in paths[a] or not all(edge(h,x)in Pset for h in a):continue
        A=word(d,paths[a][t]);B0=word(d,paths[a][u])
        zs=[L*m*R for m in sol]
        ns=Matrix.hstack(*[(A*m+m*B0).reshape(16,1)for m in zs]).nullspace()
        sol=[sum((a*b for a,b in zip(w,sol)),zeros(4))for w in ns]
        if not sol:break
 assert len(steps)==6
 return sol
def complete(plan0,d,coeff):
 # Representatives of projective bridges. A separate sign solve follows.
 b,T,S,L,M,steps,counts=plan0
 d=d.copy()
 for k,c in zip(M,coeff,strict=True):
    m=sum((x*a for x,a in zip(c,basis(d,k),strict=True)),zeros(4))
    if not m.det():return 'singular',k
    d[k]=m
 decode(d,steps[487:],lambda a:a.inv(),lambda a,b:a*b,lambda a:-a)
 r=[]
 for j,f in enumerate(F):
    m=word(d,f)
    if m!=m[0,0]*one:return 'noncentral',j
    r.append(sum(2<<i for i,s in f)^int(bool(m[0,0]>0)))
 p=upper(r)
 if 0 in p:return 'sign conflict',None
 mask=1
 for i in sorted(p):mask|=((mask&p[i]).bit_count()%2)<<i
 assert all((mask&w).bit_count()%2==0 for w in r)
 return 'solution', (d,mask>>1)
def example(a,b):
 # Projective quaternion lifts on the genuine product. Correct by edge bits.
 import product as prod
 os.chdir(place)
 P,Q=map(points,[BB,HH])
 def tags(r):
    o={}
    for X,Y,h,k in [(P,Q,*r[:2]),(Q,P,*r[2:])]:
        m,n=prod.alpha(h),prod.alpha(k)
        for j,(u,v)in enumerate(prod.sides):
            for y in Y:
                t,w=X[u]^y,X[v]^y
                z=((m>>j)&1)+2*((n>>j)&1)
                o[I[edge(t,w)]]=z+4*int(t>w and z!=0)
    return o
 f,g0=tags(a),tags(b)
 # i,j,k left and right-inverse multiplication on the quaternion basis.
 def prodq(h,k):
    tab=[[1,2,3,4],[2,-1,4,-3],[3,-4,-1,2],[4,3,-2,-1]]
    return tab[abs(h)-1][abs(k)-1]*(1 if h*k>0 else -1)
 def image(i,j):
    x,y=f[i],g0[i]
    return prodq(prodq((x%4+1)*(-1 if x>=4 else 1),j+1),(y%4+1)*(-1 if (y>=4)^(y%4!=0) else 1))
 # Row action is inverse of column action. Hence use the column matrix.
 d={k:Matrix(4,4,lambda i,j:int(abs(image(k,j))==i+1)*(1 if image(k,j)>0 else -1))for k in ax.grid}
 eq=[]
 for f0 in F:
    if all(i in ax.grid for i,s in f0):
        m=word(d,f0);assert m in (one,-one)
        eq.append(sum(2<<i for i,s in f0)^int(m==one))
 p=upper(eq);assert 0 not in p
 z=1
 for i in sorted(p):z|=((z&p[i]).bit_count()%2)<<i
 return {i:-m if z>>(i+1)&1 else m for i,m in d.items()}
def control():
 plan0=plan()
 b,T,S,L,M,steps,counts=plan0
 for line in (place.parent/'18/product.log').read_text().splitlines()[-5:]:
    import ast
    p=line.split('characters ')[1].split(' corrected')[0]
    d=example(*ast.literal_eval('('+p.replace(') (','),(')+')'))
    g0={b:one}
    for i in T[:99]:
        k=next(k for k in T[:99] if len(set(E[k])&g0.keys())==1)
        t,u=E[k]
        if u in g0:t,u=u,t
        g0[u]=g0[t]*along(d,t,u)
    gauge={i:g0[t]*d[i]*g0[u].inv()for i in ax.grid for t,u in [E[i]]}
    obs=[word(gauge,[(I[edge(t,u)],1 if t<u else -1)for t,u in around(l[:-1])])for l in L]
    d0=prepare(plan0,obs)
    assert all(d0[i]==gauge[i] for i in ax.grid)
    dims=[len(basis(d0,k))for k in M]
    print(line[:11],collections.Counter(dims),''.join(map(str,dims)),flush=True)
    if not all(dims):continue
    coeff=[]
    for k in M:
        h=basis(d0,k)
        c=next((v for v in it.product((0,1,-1),repeat=len(h)) if sum((x*a for x,a in zip(v,h)),zeros(4)).det()),None)
        if c is None:break
        coeff.append(c)
    if len(coeff)==50:
        status,j=complete(plan0,d0,coeff)
        print('one choice',status,j if status!='solution' else 'verify separately',flush=True)
if __name__=='__main__':control()
