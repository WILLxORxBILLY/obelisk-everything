"""Propagate lines and equal absolute inner products through actual commissioned edges."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finalrays import *
from pysat.solvers import Solver
import numpy as np
full=list(tetra0())
def init(c):
 z,ht,kid=make0(c)
 # co-status dynamics
 tt=full
 H=set((a,component[a,t])for a,t in X if a in ht)
 Z0=set((a,component[a,t])for a,t in X if a in kid)
 def label(a,t):return a,component[a,t]
 same=set()
 for _ in range(9):
    for t,l,h in tt:
        i,j,k=l
        R=[label(a,t)for a in l]+[label(h,t^(set(i)&set(j)).pop())]
        m=[a for a in R if a not in Z0]
        if len(m)==1:Z0.update(m)
        if len(m)==2 and any(a in H for a in m):H.update(m)
        if R[3]in Z0 and len(m)==2:same.add((t,*sorted(a for a,k in m)))
 assert not H&Z0
 return H,Z0,same,tt
def tab(c):
 z,ht,kid=make0(c);H,Z0,same,tt=init(c)
 L={t:[a for a in triangles if (a,t)in X and (a,component[a,t])in H]for t in sorted({t for a,t in X})}
 N={t:{a:i for i,a in enumerate(l)}for t,l in L.items()}
 cnt=2; q={}
 for t,l in L.items():
    q[t]=np.zeros((len(l),len(l)),np.int32)
    r=np.triu_indices(len(l),1);q[t][r]=np.arange(cnt,cnt+len(r[0]))
    cnt+=len(r[0]);q[t]+=q[t].T.copy()
 par=np.arange(cnt,dtype=np.int32)
 def get(a,b,t):return q[t][N[t][a],N[t][b]]
 def root(x):
    while par[x]!=x:x=par[x]
    return x
 def uni(x,y):
    x=root(x);y=root(y)
    if x!=y:par[max(x,y)]=min(x,y)
 for t,a,b in same:
    if a in N[t]:uni(0,get(a,b,t))
 for t in L:
    for a in L[t]:
        for b in N[t].keys()&g[a]:
            uni(ss(z[a],z[b])^1,get(a,b,t))
 planes={t:set()for t in L}
 for t,l,h in tt:
    a,b,d=l;x=(set(a)&set(b)).pop();y=(set(a)&set(d)).pop();w=(set(b)&set(d)).pop()
    # paths share edge of faces a,b. complementary pair d,h share edge between t+y and t+w
    if all(i in N[t]for i in l)and h in N[t^x]:
        planes[t].add(tuple(N[t][i]for i in l))
        uni(get(a,b,t),get(d,h,t^y))
        uni(get(a,d,t),get(b,h,t^x))
        uni(get(b,d,t),get(a,h,t^x))
 for t,w in E:
    A=[a for a in carried(t,w) if a in N[t] and a in N[w]]
    if len(A)<2:continue
    i,j=np.triu_indices(len(A),1)
    def at(t):
        k=np.array([N[t][a]for a in A]);return q[t][k[i],k[j]]
    for a,b in zip(at(t),at(w)):uni(a,b)
 for it in range(20):
    par=par[par]
 assert par[1]==1 and (par[par]==par).all()
 return [(par[q[t]],np.array(sorted(planes[t]),np.int32).reshape(-1,3))for t in L]
def run(d,l):
 for i in range(60):
    old=d.copy()
    def uni(A,B):
        H=A!=B
        if np.any(H):
            x=A[H];y=B[H]
            np.minimum.at(d,np.maximum(x,y),np.minimum(x,y))
    for m,p in l:
        a=old[m];np.fill_diagonal(a,0)
        h,b=np.where(np.triu(a==0,1))
        if len(h):uni(a[h],a[b])
        h,b=np.where(np.triu(a==1,1))
        if len(h):
            u=(a[h]==1)&(a[b]==1)
            w0,r=np.where(u)
            d[a[r,u.argmax(axis=1)[w0]]]=0
        for h,b,c in [p.T,np.roll(p,1,axis=1).T,np.roll(p,2,axis=1).T]:
            u=a[h,b]==1
            # right angle, if also c perpendicular h, then b=c
            d[a[b[u&(a[h,c]==1)],c[u&(a[h,c]==1)]]]=0
            v=a[h[u]]==1;w=a[b[u]]==1
            x=a[c[u]][v&w]
            d[x]=np.minimum(d[x],1)
            # any common perpendicular to h,b must be perp to c OR h=b
            u,r=np.where((a[h]==1)&(a[b]==1)&(a[c]==0))
            d[a[h[u],b[u]]]=0
    for k in range(10):
        y=d[d]
        if np.array_equal(y,d):break
        d=y
    assert d[1]==1
    if d[1]==0 or np.array_equal(d,old):break
 return d
def make(l,par):
 s=Solver(name='cadical195')
 dic={}
 def v(x):return dic.setdefault(x,len(dic)+1)
 def eq(x):return v(2*x)
 def op(x):return v(2*x+1)
 def add(*xs):s.add_clause(xs)
 add(eq(0));add(-op(0));add(-eq(1));add(op(1))
 for m,p in l:
    a=par[m]
    X,W=np.unique(a,axis=0,return_index=True)
    a0=a[np.ix_(W,W)]
    for i,j in zip(*np.where(np.triu((a0==1).astype(np.int32)@(a0==1).T>=2,1))):
        u=np.where((a0[i]==1)&(a0[j]==1))[0]
        for r in u[1:]:add(eq(a0[i,j]),eq(a0[u[0],r]))
    for x,y,z in p:
        for i,j,k in [(x,y,z),(y,z,x),(z,x,y)]:
            b,c,h=a[i,j],a[j,k],a[i,k]
            add(-op(b),-op(c),eq(h))
            for r in np.where((a[i]==1)&(a[j]==1))[0]:add(eq(b),op(a[k,r]))
            for r in np.where((a[i]==1)&(a[k]==1))[0]:add(eq(h),op(a[j,r]))
    for x in np.unique(a0):
        if 2*x in dic or 2*x+1 in dic:add(-eq(x),-op(x))

 for it in range(32):
    if not s.solve():return (it,len(dic))
    sol=set(s.get_model())
    val=np.full(len(par),2)
    for x,y in dic.items():
        if y in sol:val[x//2]=x%2
    m0=s.nof_clauses()
    for m,p in l:
        a=par[m];b=val[a];X,W=np.unique(a,axis=0,return_index=True)
        a0=a[np.ix_(W,W)];b0=val[a0]
        for i,j in zip(*np.where(np.triu(b0==0,1))):
            for k in np.where(((b0[i]==0)&(b0[j]==1))|((b0[i]==1)&(b0[j]==0)))[0]:
                x,y,z=a0[i,k],a0[j,k],a0[i,j]
                for f in [eq,op]:
                    add(-eq(z),-f(x),f(y));add(-eq(z),f(x),-f(y))
        c0=(b0==1).astype(int)
        for i,j in zip(*np.where(np.triu((c0@c0.T>=2)&(b0!=0),1))):
            u=np.where((b0[i]==1)&(b0[j]==1))[0]
            for x in u[1:]:
                r=u[0]
                if b0[x,r]!=0:add(eq(a0[i,j]),eq(a0[x,r]),-op(a0[x,i]),-op(a0[x,j]),-op(a0[r,i]),-op(a0[r,j]))
        for x,y,z in p:
            for i,j,k in [(x,y,z),(y,z,x),(z,x,y)]:
                for r in np.where((b[i]==1)&(b[j]==1)&(b[k]!=1))[0]:
                    if b[i,j]!=0:add(eq(a[i,j]),op(a[k,r]),-op(a[i,r]),-op(a[j,r]))
        if s.nof_clauses()-m0>9000:break
    for x in set(q//2 for q in list(dic)):add(-eq(x),-op(x))

    if s.nof_clauses()==m0:return
def test(c):
 l=tab(c)
 par=run(np.arange(max(m.max()for m,p in l)+1),l)
 return make(l,par)
if __name__=='__main__':
 rows=Path('remaining.txt').read_text().splitlines()
 for i in map(int,sys.argv[1:]):
    c=dict(zip(U,map(int,rows[i]),strict=True))
    print(i,test(c),flush=True)
