"""Generate and exhaust a necessary Boolean system. All positions are actual grades."""
from angles import *
from pysat.solvers import Solver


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
extended=bool(os.environ.get('EXTRA_CUTS'))
if extended:s.configure({'check':1,'checkproof':3})
tag,anti,h,add,v=build(s)
def axis(a,c):return [v(a,1),v(a,0),v(a,'par')][c-1]
for a in triangles+U:
    x,y,z=[axis(a,c)for c in range(1,4)]
    add(-x,-y,-z);add(-x,y,z);add(x,-y,z);add(x,y,-z)
for a in Ts[:10]:add(v(a,1))
for a in Ts[10:]:add(v(a,0))
tetra()
def local_tests(maximum=100):
    perms=list(orbit())
    total=0
    templates=json.load(open('sets.json'))
    if extended:templates=sorted(templates+json.load(open('extra.json')),key=len)
    for L0 in templates:
        if len(L0)>maximum:continue
        A=[triangles[i]for i in L0]
        assert any(all((a,t)in X for a in A)for t in range(256))
        assert check3(gr(A))
        tests=sorted({tuple(sorted(p[i]for i in L0))for p in perms})
        total+=len(tests)
        for T0 in tests:add(*(axis(triangles[i],3)for i in T0))
    print('local tests',total,flush=True)
def parity_var(row):
 if len(row)==1:return row[0]
 i=len(row)//2
 u=parity_var(row[:i]);t=parity_var(row[i:]);z=v('aux2',row)
 if row not in seen:
    add(-u,-t,-z);add(-u,t,z);add(u,-t,z);add(u,t,-z)
    seen.add(row)
 return z
seen=set()
def forbid(c,a,guard):
 p=red(c,a)
 if not p:return False
 xs=setup(a)[4]
 cond=guard+[-v(a,0)]
 assert parity(c[U.index(x)]for x in a)==3
 for x in xs:cond.append(axis(x,3)*(-1 if c[U.index(x)]in(1,2)else 1))
 u,w=[x for x in BB if all(x0 not in a for x0 in [x^y for y in BB])]
 assert set(source(a)[0].ravel())==set(xs)|{u^w}|{x^y for x,y in C(HH,2)}
 cond.extend([v(u^w,j)*(-1 if c[U.index(u^w)]>>j&1 else 1)for j in range(2)])
 if 0 in p:add(*cond);return True
 good=True
 for k in p.values():
    r=tuple(v(xs[i],0)for i in bits(k>>1))
    val=parity_var(r)
    add(*cond,(1 if k&1 else -1)*val)
    if parity(c[U.index(xs[i])]&1 for i in bits(k>>1))!=k&1:good=False
 return not good
def run(selected,limit=3000):
    assert len(list(cases()))==82
    for num,(A,H,y) in enumerate(cases()):
        if num not in selected:continue
        P0=units(A,H,y)
        for j in range(limit):
            if not s.solve(assumptions=P0):
                print('closed',num,j,flush=True)
                break
            m=set(s.get_model())
            c=[int(v(x,0)in m)+2*int(v(x,1)in m)for x in U]
            for a,k in zip(Ts,A):
                if k and forbid(c,a,[-x for x in P0[10:20]]):break
            else:
                raise AssertionError(('survivor',num,c))
                break
        else:raise AssertionError(('limit',num))
if __name__=='__main__':
    local_tests()
    run(list(map(int,sys.argv[1:])) or list(range(82)))
