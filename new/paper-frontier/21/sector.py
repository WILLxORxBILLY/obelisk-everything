"""Search all six-chart two-bit tags against the unrestricted second projection."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from space import *
from pysat.solvers import Solver
import random
random.seed(21)
def build(s):
 d={}
 def v(*a):return d.setdefault(a,len(d)+1)
 def add(*xs):s.add_clause(xs)
 def bits0(x):return [v(x,0),v(x,1)]
 def tag(a,k):
    x,y=bits0(a);return (-x if k&1 else x,-y if k&2 else y)
 def eqxor(x,l):
    z=0
    for j,y in enumerate(l):
        if not z:z=y;continue
        w=x if j==len(l)-1 else v(x,j,'aux')
        add(-w,-z,-y);add(-w,z,y);add(w,z,-y);add(w,-z,y)
        z=w
 # actor linear
 for a in triangles:
    for j in range(2):eqxor(v(a,j),[v(x,j)for x in a])
 for A in [BB,HH]:
    for y in A[1:]:
        for i in bits0(A[0]^y):add(-i)
 def anti(a,b):return v('anti',*sorted((a,b)))
 def h(a):return v('h',a)
 for a in triangles:
    for b in sorted(g[a]):
        if a>=b:continue
        u=anti(a,b)
        for k in range(4):
            for l in range(4):
                add(*tag(a,k),*tag(b,l),-u if k*l and k!=l else u)
        add(-u,h(a));add(-u,h(b))
        for c in sorted(g[a]&g[b]):
            add(-u,-h(c),anti(a,c),anti(b,c))
 return tag,anti,h,add,v
def units(A,H,y):
 return [(1 if t else -1)*v(a,j) for j,P0 in enumerate((A,H))for a,t in zip(Ts[10*j:10*j+10],P0)]+[-h(a)for a,t in zip(Ts[10*y:10*y+10],(A,H)[y]) if not t]
def tetra():
 def d(a):return v(a,'vis')
 def half(a):return v(a,'half')
 for a,k in sorted(set((u,val) for (u,t),val in component.items())):
    add(-h(a),half((a,k)));add(-half((a,k)),d((a,k)))
    for b in sorted(g[a]):
        for c in sorted(g[a]&g[b]):
            if b<c:add(-d((a,k)),anti(a,b),anti(a,c),-anti(b,c))
 for z in tetrahedra():
    for i in z:
        add(-d(i),*[d(j)for j in z if i!=j])
        for j in z:
            if i!=j:add(-half(i),half(j),*[d(k)for k in z if k!=i and k!=j])
s=Solver(name='cadical195')
tag,anti,h,add,v=build(s)
def axis(a,c):return [v(a,1),v(a,0),v(a,'par')][c-1]
for a in triangles+U:
    x,y,z=[axis(a,c)for c in range(1,4)]
    add(-x,-y,-z);add(-x,y,z);add(x,-y,z);add(x,y,-z)
tetra()
def cases0():
 for i in [0,1]:
    for b in list(patterns(i==0))+[(1,)*10]:
        yield i,b
def units0(i,b):
  return [v(a,0)for a in Ts[10*i:10*i+10]]+[-v(a,1)for a in Ts[10*i:10*i+10]]+[(1 if k else -1)*v(a,1)for a,k in zip(Ts[10-10*i:20-10*i],b)]
def impossible(A):
 try:return check3(gr(A))
 except ValueError:return False
def shrink(A):
 A=A.copy();random.shuffle(A)
 for x in A.copy():
    B0=[a for a in A if a!=x]
    if impossible(B0):A=B0
 return A
def addline(t0):
 A=[triangles[j] for j in t0]
 assert any(all((a,t)in X for a in A) for t in range(256)) and check3(gr(A))
 for T0 in sorted({tuple(sorted(p[i]for i in t0))for p in perms}):
    for z in (1,2,3):add(*(axis(triangles[i],z)for i in T0))
def ss(x,y):return int(bool(x and y and x!=y))
from functools import cache
import numpy as np,ctypes
lib=ctypes.CDLL(os.environ['ANGLE_LIB'])
@cache
def source(a):
 t=next(t for t in paths[a] if (a,t)in X)
 l,edges0,fs=side(a,t)
 tree0=tree([E[j]for j in edges0])[0]
 e=[h for i,h in enumerate(edges0)if i not in tree0];n=len(e)
 mx=sorted(set(actor(i) for f in fs for i,r in f))
 ix=np.array([[actor(i)for i,r in f]for f in fs])
 sg0=np.array([[r for i,r in f]for f in fs])
 arr=np.array([[e.index(i)if i in e else n for i,r in f]for f in fs])
 return ix,sg0,arr,n,mx
seen=set()
def parity_var(row):
 if len(row)==1:return row[0]
 i=len(row)//2
 u=parity_var(row[:i]);t=parity_var(row[i:]);z=v('aux2',row)
 if row not in seen:
    add(-u,-t,-z);add(-u,t,z);add(u,-t,z);add(u,t,-z)
    seen.add(row)
 return z
def reject(c,a):
 ix,sg0,arr,n,mx=source(a);m=len(ix)
 if len(mx)>31:return False
 k0=parity(c[x]for x in a);k1=k0 or 1
 u0=np.zeros(256,dtype=np.uint32);l0=u0.copy()
 cond=[*tag(a,k0),-h(a)]
 low=[]
 for j,x in enumerate(mx):
    u0[x]=ss(k1,c[x])
    l0[x]=2<<j
    cond.append(axis(x,k1)*(-1 if u0[x]else 1))
    low.append(v(x,0 if k1&1 else 1))
 u=u0[ix];l=l0[ix];d=1-u if k0 else np.ones_like(u)
 rhs=1^u[:,1]*l[:,0]^u[:,0]*l[:,1]
 for j in range(2):
    rhs^=((sg0[:,j]==sg0[:,j+2])*(d[:,j]^u[:,j]^((1-u[:,j])*l[:,j])))
 mat=np.zeros((m,n+1),dtype=np.int32)
 mat[np.arange(m)[:,None],arr]=sg0*(1-2*((np.cumsum(d,axis=1,dtype=np.int64)-(sg0>0)*d)&1))
 mat=mat[:,:n].copy()
 assert rhs.dtype==np.uint32 and rhs.flags.c_contiguous and mat.flags.c_contiguous
 r=lib.reduce_angles(m,n,ctypes.c_void_p(mat.ctypes.data),ctypes.c_void_p(rhs.ctypes.data))
 assert r>=0 and not mat[r:].any()
 p=upper([int(i)for i in rhs[r:]])
 if 0 in p:add(*cond);return True
 fail=False
 for k in p.values():
    row=tuple(low[i]for i in bits(k>>1))
    val=parity_var(row)
    add(*cond,(1 if k&1 else -1)*val)
    if parity(int(z in model)for z in row)!=k&1:fail=True
 return fail
order0=sorted(triangles,key=lambda a:-len(g[a]))
def cutmodel(c,p,k):
 z={a:parity(c[x]for x in a)for a in triangles}
 for t in [6,96,55,9,125,105,165,44,45]:
    for j in (1,2,3):
        A0=[a for a in triangles if (a,t)in X and z[a]in(0,j)]
        if impossible(A0):
            u=[idx[x]for x in shrink(A0)]
            print('cut',p,k,t,u,flush=True);addline(u);return True
 return False
def rank0(Y,bit):
 a=[v(x^y,0)for x,y in C(Y[1:],2)]
 b=[v(x^y,1)for x,y in C(Y[1:],2)]
 def aux(x,y):
    z=v(x,y,'and');add(-z,x);add(-z,y);add(z,-x,-y);return z
 w=0
 for i in range(6):
    u=aux(a[i],b[5-i])
    if not w:w=u;continue
    z=v('z',i);add(-w,-u,-z);add(-w,u,z);add(w,-u,z);add(w,u,-z);w=z
 add(w if bit else -w)
def basic(i,bit):
 Y=[BB,HH][i]
 for x,y in C(Y,2):add(v(x^y,0)if Y[0]not in (x,y) else -v(x^y,0));add(-v(x^y,1))
 def order(x,y):
    p=0
    for t,u in zip(x,y):
        add(*([-p]if p else []),-t,u)
        z=v('eq',t,u)
        add(*([-p]if p else []),t,u,z)
        add(*([-p]if p else []),-t,-u,z)
        p=z
 def tr(x):
    u=[x^i^j for i,j in C(HH,2)]
    return [v(a,b)*(-1 if b==0 and x!=BB[0] else 1)for b in (1,0)for a in u]
 # for C constant L shift all mixed by 1 via grade linear gauge, so ordered rows stay symmetric
 if not i:
    for x,y in zip(BB,BB[1:]):order(tr(x),tr(y))
 rank0([HH,BB][i],bit)
def test(n):
 global model
 i,b=list(cases0())[n];p=units0(i,b)
 w=Ts[10-10*i:20-10*i]
 p+=[-v(w[b.index(1)],0)]
 if n not in [14,20]:p+=[-h(a) for a,x in zip(w,b)if x]
 for k in range(100000):
    if not s.solve(assumptions=p):print('closed',n,k);break
    model=set(s.get_model())
    c={x:int(v(x,0)in model)+2*int(v(x,1)in model)for x in U}
    z={a:parity(c[x]for x in a)for a in triangles}
    if not k%100:print('phase',n,k,flush=True)
    for a in (order0 if n in [14,15,17,18,20] else []):
        if any(not ss(z[a],z[t])for t in g[a]) and reject(c,a):break
    else:
        if not cutmodel(c,n,k):
            print('survivor',n,k,''.join(str(c[x])for x in U));ban(c)
 else:raise AssertionError("incomplete")
def ban(c):
 for x0,y0 in allowed:
    t={x:c[h] for x,h in zip(U,x0)}
    for swap in (0,1):
        b=[t[x]for x in star]
        z=[t[x]^parity(b[j]for j in y) for x,y in zip(act,y0)]
        z=[q^(swap*(q>>1))for q in z]
        if tuple(z[:12]) not in pure:continue
        add(*(j for a,k in zip(act,z)for j in tag(a,k)))
def maps():
 G=elimination(star);D={a:list(bits(decompose(G,a)))for a in U}
 for y in permutations(HH):
    if set(y[:3])!=set(HH[:3]):continue
    for x in permutations(BB):
        z=[x[0]^u for u in x[1:]]+[y[0]^u for u in y[1:]]
        p={a:parity(z[j]for j in D[a])for a in U}
        assert set(p.values())==set(U) and all(edge(p[a],p[b])in Pset for a,b in P)
        yield [p[a]for a in U],[D[a]for a in act]
if __name__=='__main__':
 nums=list(map(int,sys.argv[2:]))
 i=int(nums[0]>=15)
 assert all(int(n>=15)==i for n in nums)
 basic(i,int(sys.argv[1]))
 perms=list(orbit())
 for tr in json.load(open('../20/sets.json'))+json.load(open('lines.json')):addline(tr)
 allowed=list(maps())
 for n in nums:
    p0=list(cases0())[n][1]
    pure=set()
    for lo in product((0,1),repeat=6):
        q=[l+2*j for l,j in zip(lo,p0)]
        pure.add(tuple(q+[1]*6 if i else [1]*6+q))
    test(n)
