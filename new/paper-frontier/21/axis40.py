"""Deliberately demand ONE split anywhere among the forty names."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from planes import *
axis_ids=[9,10,12,14,19,29,31,32,34,35,36,37,38,39,57,59,64,74,82,93,100,110,111,112,113,115,116,143,148,155,160,168,190,191,192,194,205,213,229,246]
axis0={triangles[i]for i in axis_ids}
c=dict(zip(U,map(int,Path('remaining.txt').read_text().splitlines()[28]),strict=True))
z,ht,kid=make0(c)
assert axis0<=ht and len(axis0)==40
assert len(ht)==200 and len(kid)==70 and ht.isdisjoint(kid)
assert all(z[a]==1 for a in ht)
assert set(Ts[:10])<=kid
assert all(a in ht and g[a]&axis0 for a in Ts[10:])
assert all(set(carried(t,u))&axis0 for j,(t,u)in enumerate(E)if j not in dead)
print('Required common line on 2513 active edges. Core zero and residual length.')
l=tab(c)
par=run(np.arange(max(m.max()for m,p in l)+1),l)
pairs=set()
for t,(m,p) in zip(sorted({t for a,t in X}),l,strict=True):
    rays=[a for a in triangles if(a,t)in X and a in ht]
    assert len(rays)==len(m)
    ix=[i for i,x in enumerate(rays) if x in axis0]
    a=par[m]
    pairs.update(a[ix[0],ix])
assert len(pairs)==126 and 0 in pairs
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

 add(*[-eq(x)for x in sorted(pairs)])
 for it in range(200):
    print(it,len(dic),s.nof_clauses(),flush=True)
    if not s.solve():return (it,len(dic))
    sol=set(s.get_model())
    val=np.full(len(par),2)
    for x,y in dic.items():
        if y in sol:val[x//2]=x%2
    seen=len(dic)
    m0=s.nof_clauses()
    for m,p in l:
        a=par[m];b=val[a];X,W=np.unique(a,axis=0,return_index=True)
        a0=a[np.ix_(W,W)];b0=val[a0]
        for i,j in zip(*np.where(np.triu(b0==0,1))):
            for k in np.where((b0[i]!=b0[j]))[0]:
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
        if s.nof_clauses()-m0>50000:break
    for x in set(q//2 for q in list(dic) if dic[q]>seen):add(-eq(x),-op(x))
    seen=len(dic)

    if s.nof_clauses()==m0:print("stable",it,len(dic),np.bincount(val[a0].ravel()));return
answer=make(l,par)
assert answer
print("Split impossible",answer)
