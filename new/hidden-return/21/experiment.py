"""Exact products in the odd-stock signed algebra. All legs are issued, no clock."""
from install import *
from itertools import combinations
from collections import Counter
L=[(1<<i)|(c&((1<<i)-1))for i,c in enumerate(B)]
tri=[lin(L,x) for x in range(256)]
I=(0,0)
def g(x,s=0):return (x,s)
def inv(u):return u[0],u[1]^q(u[0])
def mul(u,v):return (u[0]^v[0],u[1]^v[1]^bit(tri[u[0]],v[0]))
def W(*vs):return reduce(mul,vs,I)
def sign(u):return u[1]
def hit(u,v):return b(u[0],v[0])
def rev(path):return [(a,t,1-d)for a,t,d in path[::-1]]
def step(V,t):
    a,j,d=t
    return mul(V[j],inv(V[a]) if d else V[a]) if hit(V[a],V[j])else V[j]
def run(V,path):
    for t in path:V[t[1]]=step(V,t)
def phase(A,B):return W(inv(A),B)
A,Bank=63,94
M=[63,94,97,104,134,176,185,209,216,238]
H=100
Z=sorted(span(M));F=sorted(set(Z)-set(M)-{0})
setup=json.load(open('data/install.json'))
def dump(f,x):Path('data',f+'.json').write_text(json.dumps(x,separators=(',',':'))+'\n')
def prepare(kind,mask=0):
    d=setup[kind];V=[g(x,(mask>>i)&1)for i,x in enumerate(d['initial'])]
    for i,j in d['steps']:
        assert hit(V[i],V[j])
        V[j]=mul(V[j],V[i])
    assert [u[0] for u in V]==d['installed'] and len(span(d['installed']))==256
    return V
# P, A, B, X, R, T. B uses a temporary first parent C B^{-1}.
def program(kind,svc,tap):
    p,a,c,x,r,t=setup[kind]['order']
    v=a if tap==63 else c
    front=[(a,p,0)]
    if svc==94:front.extend([(c,p,1),(c,p,0)])
    actual=front+[(p,x,0)]+rev(front)
    u=[(r,v,0),(t,v,0)]
    scan=[(v,8,0)]+u+[(v,8,0)]+rev(u)
    return actual,scan
def check(kind,svc,tap,mask=0,fail=None):
    d=setup[kind];p,a,c,x,r,t=d['order']
    initial=prepare(kind,mask)
    C=mul(initial[p],initial[a])
    assert C[0]==64
    V=initial+[C]
    snaps=[V.copy()];path=[];dots=[]
    for k,(s,z) in enumerate(zip(svc,tap,strict=True)):
        u,w=program(kind,s,z)
        for i in u:
            assert hit(V[i[0]],V[i[1]])
            if i[1]==x:assert V[i[0]]==C
            run(V,[i])
        assert all(V[i]==initial[i]for i in range(8) if i!=x)
        path+=u+w
        flags=[]
        for i in w:
            flags.append(hit(V[i[0]],V[i[1]]));run(V,[i])
        assert flags[0]+flags[3]==1 and sum(flags)==5
        dots.append(flags)
        snaps.append(V.copy())
    if fail is not None:V[fail]=mul(V[fail],g(0,1))
    ref=W(C,initial[a],initial[c],initial[r],initial[t])
    ans=phase(ref,V[8])
    if fail is None:
        undo=V.copy();run(undo,rev(path))
        assert undo==snaps[0]
        roots=undo[:8]
        run(roots,rev([(i,j,0)for i,j in d['steps']]))
        assert roots==[g(m,(mask>>i)&1) for i,m in enumerate(d['initial'])]
    return dict(answer=ans,path=path,snaps=snaps,taps=dots)
def pulse(v,z):
    a=g(z);d=g(100)
    v1=mul(v,mul(a,d))if hit(v,mul(a,d)) else v
    return mul(v1,a)if hit(v1,a)else v1
def compress(v):return W(g(64),v,g(100) if q(v[0])else I)
def census():
    assert len(Z)==16 and len(F)==5
    assert all(b(x,y)for x,y in combinations(F,2))
    P=[next([i,j]for i,j in combinations(range(5),2)if F[i]^F[j]==z)for z in M]
    assert all(b(x,y)==(len(set(P[i])&set(P[j]))==1)for i,x in enumerate(M)for j,y in enumerate(M))
    assert all(mul(g(i),g(i))==g(0,q(i))for i in range(256))
    assert all(W(g(x),g(y))==W(g(y),g(x),g(0,b(x,y)))for x in range(256)for y in range(256))
    for x,s,z in product(Z,[0,1],M):
        u=g(x,s);v=compress(u)
        assert q(v[0]) and pulse(v,z)==compress(mul(u,g(z)))
        assert pulse(pulse(v,z),z)==mul(v,g(0,1))
    def close(menu):
        states=[I];edges=[]
        for w in states:
            row=[]
            for a in menu:
                v=mul(w,g(a))
                if v not in states:states.append(v)
                row.append(states.index(v))
            edges.append(row)
        return dict(states=states,edges=edges)
    whole=close(M);pair=close(M[:2]);assert len(whole['states'])==32 and len(pair['states'])==8
    helpers={k:[t for t in combinations(M,k) if all(any(b(r,x)for r in t)for x in M)] for k in [1,2,3]}
    assert [len(v) for v in helpers.values()]==[0,0,80]
    # The shift sum of two hit banks is a third stock shift.
    groups={}
    for x,y in combinations(M,2):
        for s,t in product(range(2),repeat=2):
            groups.setdefault(x^y,[]).append([x,y,s,t,b(x,y)^s^t])
    assert sum(b(x,y)for x,y in combinations(M,2))==30
    return dict(labels=M,axes=F,incidence=P,cross=[[b(x,y)for x in M]for y in M],union=whole,pair=pair,
        helper=helpers[3],groups=groups,Q=[q(x)for x in range(256)],tri=tri)
if __name__=='__main__':
    obj=census()
    assert F==[9,54,87,143,231]
    paths={}
    for k in setup:
        p,a,c,x,r,t=setup[k]['order']
        h={}
        for m in range(256):
            for w in [(A,Bank),(Bank,A)]:
                f=check(k,w,w,m)
                assert f['answer']==g(0,int(w[0]==94))
                assert f['snaps'][2][x]==mul(f['snaps'][0][x],g(0,1))
                assert [row[8][0]for row in f['snaps']]==[64,36^w[0],69]
                # Swapping the provider while retaining the tap leaves every public cut intact.
                assert f['snaps']==check(k,w[::-1],w,m)['snaps']
                if m==0:h[str(w[0])]=f
        paths[k]=h
        U=h['63']['snaps'][-1];V=h['94']['snaps'][-1]
        assert U[:-1]==V[:-1] and sign(phase(U[-1],V[-1]))==1
        ok=[i for i in range(1,512) if not lin([v[0]for v in U],i)]
        assert ok==[sum(1<<i for i in [p,c,r,t,8])]
        print(k,'terminal kernel',ok,'schedule',len(setup[k]['steps']),'issued',len(h['63']['path']))
    obj['runs']=paths;obj['setup']=setup
    dump('experiment',obj)
    print('2 rosters × 256 root signs × both orders and substitution, paired undo verified')
    print('Signed states, pair and stock',len(obj['pair']['states']),len(obj['union']['states']))
    print('30 negative and 15 positive order tests on aligned banks')
