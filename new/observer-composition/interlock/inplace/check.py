"""Live F18 only. Construct the full endpoint gate for fixed proposal slots 0,1."""
from pathlib import Path
from itertools import permutations,combinations
from functools import lru_cache
from collections import Counter
from hashlib import sha256
from json import loads,dumps
import sys
BASE=(22,41,73,134,97,146,148,104)
R=range(8)
E=tuple(1<<k for k in R)
U=(14,13,11,7,16,32,64,128)
HERE=Path(__file__).resolve().parent
DEC=loads((HERE/'../../encounter/evidence/edge.json').read_text())
SEEDS=loads((HERE/'seeds.json').read_text())
def evalm(T,x):
    z=0
    while x:
        b=x&-x
        z^=T[b.bit_length()-1]
        x-=b
    return z
P=tuple(evalm(BASE,x) for x in range(256))
def B(x,y):return (P[x]&y).bit_count()&1
def T(x,y):return y^B(x,y)*x
def gram(g):return tuple(sum(B(x,y)<<j for j,y in enumerate(g)) for x in g)
def step(g,i,j):return g[:j]+(T(g[i],g[j]),)+g[j+1:]
def utter(s):return tuple(tuple(map(int,a)) for a in s.split())
def act(M,i,j):
    if not M[i]>>j&1:return M
    z=M[i]^(1<<j)
    return tuple(a^(z if k==j else 1<<j if z>>k&1 else 0) for k,a in enumerate(M))
def apply(M,w):
    for i,j in w:M=act(M,i,j)
    return M
def live(g,w):
    for i,j in w:g=step(g,i,j)
    return g
def trace(g,w):
    grade=set(g);hits=0
    for i,j in w:
        hits+=B(g[i],g[j]);g=step(g,i,j);grade.add(g[j])
    return g,hits,len(grade)
def labels(M):
    h=(1,)*8;buf=[]
    for _ in range(5):
        h=tuple(sum(h[i]for i in R if a>>i&1) for a in M)
        buf.append(h)
    return tuple(zip(*buf))
def shape(M):return tuple(sorted(labels(M)))
SEEN={shape(tuple(M)) for _,_,M,_ in DEC['states']}
def mapw(w,p):return tuple((p[i],p[j]) for i,j in w)
def perm(M,p):
    Q=[0]*8
    for i in R:Q[p[i]]=sum(((M[i]>>j)&1)<<p[j]for j in R)
    return tuple(Q)
@lru_cache(None)
def syms(M):
    z=labels(M)
    return [p for p in permutations(R) if all(z[i]==z[p[i]] for i in R) and perm(M,p)==M]
def rank(M,V):
    mask=sum(1<<v for v in V)
    H={0}
    for v in V:H|={w^(M[v]&mask) for w in H}
    return len(H).bit_length()-1
def tree(M,i,x,required):
    if isinstance(x,str):
        a,b=map(int,x)
        assert a<b and i not in (a,b)
        required.add((a,b))
        return ((a,i),(b,i))*(3-(M[a]>>b&1))
    if len(x)==3:
        assert x[2]=='conj'
        s=tuple((int(k),i) for k in x[0])
        assert all(j!=i for j,_ in s)
        return s+tree(M,i,x[1],required)+s[::-1]
    a,b=(tree(M,i,q,required) for q in x)
    return a+b+a[::-1]+b[::-1]
def seed(g,i,j):
    M=gram(g)
    assert rank(M,R)==8 and rank(M,[k for k in R if k not in (i,j)])==6
    assert M[i]>>j&1
    H=set()
    def row(a,b):
        return tree(M,a,SEEDS[('E' if g==E else 'U')+str(a)+str(b)],H)
    A=row(i,j);B0=row(j,i)
    assert H==set(combinations(R,2))-{(i,j)}
    X=apply(M,A[::-1]);Y=apply(M,B0[::-1])
    assert len({X,Y,M})==3 and not (X[i]>>j&1 or Y[i]>>j&1)
    c=A+B0+A[::-1]+B0[::-1]
    u=live(g,B0[::-1]);v=live(g,A[::-1])
    assert gram(u)==Y and gram(v)==X
    assert live(g,c)==u and live(u,c)==v and live(v,c)==g
    return X,Y,c,len(A),len(B0)
@lru_cache(None)
def seeds(g):
    M=gram(g)
    bank=[];coverage=set()
    for i,j in ([(0,1)] if g==E else [(0,1),(0,7)]):
        X,Y,c,_,_=seed(g,i,j)
        for p in syms(M):
            coverage.add((p[i],p[j]))
            bank.append((perm(X,p),perm(Y,p),c,p))
    assert coverage=={(i,j)for i,j in permutations(R,2)if M[i]>>j&1}
    return bank
def choose(g,prefix,edge):
    M=gram(g)
    # A silent detour at launch may move a spare chart.
    for delta in [()]+[((i,j),)for i,j in permutations(R,2) if not M[i]>>j&1]:
        path=delta+prefix
        for x,y,c,p in seeds(g):
            u=apply(x,path);v=apply(y,path)
            if shape(u)in SEEN or shape(v)in SEEN:continue
            if shape(act(u,*edge)) in SEEN or shape(act(v,*edge)) in SEEN:continue
            if v[edge[0]]>>edge[1]&1:
                if u[edge[0]]>>edge[1]&1:continue
                c=c[::-1];u,v=v,u
            # Centre goes to v. Require an actual miss, not just equal Gram.
            assert not v[edge[0]]>>edge[1]&1
            yield (u,v),path[::-1]+mapw(c,p)+path
def single(g,prefix,a):
    C=apply(gram(g),prefix);D=act(C,*a)
    assert shape(C)in SEEN and shape(D)in SEEN and C!=D
    for (x,y),r1 in choose(g,prefix,a):
        for (u,v),r2 in choose(g,prefix+(a,),a):
            if {u,v}&{x,y}:continue
            r=r1+r2
            w=(a,)+r+(a,)+r[::-1]
            assert apply(C,r)==y and apply(D,r)==v
            return w
    raise RuntimeError(prefix,a)
def block(name,k):
    """The k-th zero-based advance in one printed chart, also its inverse."""
    z=utter(DEC['words'][name])
    return single(E if name=='E' else U,z[:k],z[k])
def relabelings(a):
    for p in permutations(R):
        if (p[a[0]],p[a[1]])==(0,1):yield p
def schedule():
    # Every actual grant is covered by the printed template pair under permutations.
    assert len(SEEN)==len(DEC['states'])==39
    wanted=set()
    for n,k,M,links in DEC['states']:
        L=labels(tuple(M))
        ok={tuple(a[:2])for a in DEC['forward']+DEC['reverse']}
        assert set(map(tuple,links))=={(i,j)for i,j in permutations(R,2)
            if M[i]>>j&1 and (L[i][3],L[j][3])in ok}
        for e in links:
            for p in relabelings(e):wanted.add(perm(M,p))
    library={};program=[];done=set();turns=0
    for n,g in [('E',E),('U',U),('V',U)]:
        z=utter(DEC['words'][n])
        for k,a in enumerate(z):
            key=n+str(k)
            w=block(n,k)
            C=live(g,z[:k]);D=step(C,*a)
            assert live(C,w)==D and live(D,w)==C and live(g,w)==(D if not k else g)
            M=gram(C);N=gram(D)
            library[key]=w
            count=0
            for p in relabelings(a):
                X,Y=perm(M,p),perm(N,p)
                if X in done:
                    assert Y in done
                    continue
                assert Y not in done
                assert act(X,0,1)==Y and X!=Y
                done.update((X,Y))
                program.append((key,p))
                count+=1;turns+=len(w)
            print(key,len(w),'turns x',count,'pairs',sha256(dumps(w).encode()).hexdigest())
            if k==len(z)-1:
                print('  final block / effective, distinct, missed on launch',
                      trace(C,w)[1:],trace(g,w)[1:],len(w)-trace(g,w)[1])
    assert done==wanted and len(done)==2*len(program)
    return library,program,turns
def stream(library,program):
    for key,p in program:
        for i,j in library[key]:yield p[i],p[j]
def verify():
    for g in E,U:
        for i,j in ([(0,1)]if g==E else [(0,1),(0,7)]):
            X,Y,c,h,k=seed(g,i,j)
            print('seed',('E' if g==E else 'U'),i,j,h,k,'cost',len(c),'neighbours',X,Y)
    library,program,turns=schedule()
    print('total',len(program),'chart swaps',turns,'F18 offers',sum(map(len,library.values())),'template offers')
    data=dumps(program,separators=(',',':')).encode()
    print('dispatch bytes',len(data),'sha256',sha256(data).hexdigest())
    if len(sys.argv)>1 and sys.argv[1]=='--emit':
        dest=Path(sys.argv[2])
        dest.mkdir(exist_ok=True,parents=True)
        for name,w in library.items():(dest/(name+'.json')).write_text(dumps(w))
        (dest/'program.json').write_bytes(data)
    return library,program,turns
if __name__=='__main__':verify()
