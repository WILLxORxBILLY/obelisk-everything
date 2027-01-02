"""Exact branching proof. Select the side with zero axis character, 0 or 1."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from space import *
import random
random.seed(21)
mode=int(sys.argv[1])
assert mode in (0,1)
def tag(a):return parity(1<<act.index(x)for x in a if x in act)
def prodm(x,y):
 return parity(1<<(max(i,j)*62+min(i,j))for i in bits(x)for j in bits(y))
def bar(x):
 return parity(1<<(i*63)for i in bits(x))
def link(a,b):
 return prodm(tag(a),tag(b))^bar(tag(a)&tag(b))
def basis():
 p=upper(link(a,b)for a,b in C(triangles,2)if a in g[b])
 assert len(p)==737 and len(upper([*p.values(),*(w>>1 for w in R)]))==802
 def reduce(x):
    for i in sorted(p,reverse=True):
        if x>>i&1:x^=p[i]
    return x
 r=upper(reduce(w>>1) for w in R)
 assert len(r)==65
 return list(r.values())
R=[w<<1 for w in basis()]
from pysat.solvers import Solver
s=Solver(name="cadical195")
V1={}
def v(*k):return V1.setdefault(k,len(V1)+1)
def add(*z):s.add_clause(z)
def xor(a,b,c):
 add(a,b,-c);add(-a,b,c);add(a,-b,c);add(-a,-b,-c)
def d(a):return v(a,0)
def l(a):return v(a,1)
for j in (d,l):
 for x in star:add(-j(x))
 for a in triangles:
    q=v('aux',j(a));xor(j(a[0]),j(a[1]),q);xor(q,j(a[2]),j(a))
for a in triangles:
 for b in g[a]:
    if a<b:
        for x,y in C((1,2,3),2):
            for i,j in [(x,y),(y,x)]:add(*[v(c,k)*(-1 if z>>k&1 else 1) for c,z in [(a,i),(b,j)]for k in range(2)])
def clause(t):add(*[d(triangles[i])for i in t])
def cases0():
 for i in [0,1]:
    for b in list(patterns(i==0))+[(1,)*10]:
        yield i,b
def units(i,b):
 w=Ts[10-10*i:20-10*i]
 return [-d(a)for a in Ts[10*i:10*i+10]]+[d(a)*(1 if t else -1)for a,t in zip(w,b)]+[-l(w[b.index(1)])]
def prod(i,j):
 a,b=d(act[i]),l(act[j])
 z=v('mul',i,j)
 add(a,-z);add(b,-z);add(-a,-b,z)
 return z
def caps():
 prod0={(i,j):prod(i,j) for i in range(62) for j in range(62)}
 for k,row in enumerate(R):
    terms=[]
    for u in bits(row>>1):
        i,j=divmod(u,62);terms+=[prod0[i,j],prod0[j,i]if i!=j else l(act[i])]
    x=terms[0]
    for n,y in enumerate(terms[1:]):
        z=v('chain',k,n);xor(x,y,z);x=z
    add(-x)
def indexed(a):
 return 0 if a in star else 2<<act.index(a)
def single(a):
 edge0={i:set()for i in range(len(E))if i not in dead and actor(i)==a}
 for f in F:
    if a not in (actor(f[0][0]),actor(f[1][0])):continue
    (i,h),(j,k)=[r for r in f if actor(r[0])==a]
    y=next(actor(t)for t,r in f if actor(t)!=a)
    z=indexed(y)^((1^indexed(a))if h==k else 0)
    edge0[i].add((j,z));edge0[j].add((i,z))
 req=[];m={}
 for root in edge0:
    if root in m:continue
    m[root]=0;q=[root]
    for i in q:
        for j,z in sorted(edge0[i]):
            if j in m:req.append(m[j]^m[i]^z)
            else:m[j]=m[i]^z;q.append(j)
 return list(upper(req).values())
def val(r):
 x=0
 for j in bits(r>>1):
    y=d(act[j])
    if not x:x=y;continue
    z=v('parity',x,y);xor(x,y,z);x=z
 return -x if r&1 else x
def ok(a):
 return v('ok',a)
def simp():
 for a in U:
    cond=single(a)
    if 1 in cond:add(-ok(a))
    else:add(ok(a),*[val(r)for r in cond])
    if a in act:add(-l(a),-ok(a))
 for j in (0,1):
    for a in U:
        r=v('sum',a,j)
        if j:xor(l(a),d(a),r)
        else:add(-r,l(a));add(r,-l(a))
        for x in (0,1):
            h=v('sup',a,j,x);add(-h,-ok(a));add(-h,r if not x else -r)
    for k in range(256):
        add(*[v('sup',a,j,dot(a,k))for a in U])
def impossible(A):
 try:return check3(gr(A))
 except ValueError:return False
def shrink(A):
 A=A.copy();random.shuffle(A)
 for x in A.copy():
    B0=[a for a in A if a!=x]
    if impossible(B0):A=B0
 return A
def lex(x,y):
 p=0
 for t,u in zip(x,y):
    add(*([-p]if p else []),-t,u)
    z=v('eq',t,u)
    add(*([-p]if p else []),t,u,z)
    add(*([-p]if p else []),-t,-u,z)
    p=z
def tr(x):
 return [d(x^i^j)for i,j in C(HH,2)]

caps()
simp()
perms=list(orbit())
assert len(perms)==1440
def addcut(T0):
 A=[triangles[j]for j in T0]
 assert any(all((a,t)in X for a in A)for t in range(256))
 assert check3(gr(A))
 tests={tuple(sorted(p[i]for i in T0))for p in perms}
 for t in (tests if mode else sorted(tests)):clause(t)
if not mode:
 for x,y in zip(BB,BB[1:]):lex(tr(x),tr(y))
for tpl in sorted(json.load(open('../20/sets.json')),key=len):
 if len(tpl)<=13+mode:addcut(tpl)
for num,(i,b) in enumerate(cases0()):
 if i!=mode:continue
 p=units(i,b)
 for k in range(100000):
    if not s.solve(assumptions=p):print('closed',num,k);break
    m=set(s.get_model())
    c=[int(l(x)in m)+2*int(d(x)in m)for x in U]
    print('test',num,''.join(map(str,c)))
    if mode and k<10:
        T0=[a for a in triangles if (a,6)in X and d(a)not in m]
        if impossible(T0):
            r=[idx[x]for x in shrink(T0)];print('cut',num,r);addcut(r);continue
    add(*[-d(x)if d(x)in m else d(x) for x in act])
 else:raise AssertionError("incomplete enumeration")
