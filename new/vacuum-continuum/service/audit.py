"""Independent experiments and integer lower/upper certificates. No floating comparison determines a price."""
import numpy as np,itertools,json,math,sys
from pathlib import Path
from collections import Counter,defaultdict
assert __debug__
from itertools import combinations,permutations,product
def triple_matrix(n):
    F=[]
    for c in range(1,n):F.append((next(i for i in range(1,n) if i!=c),0,c))
    for a in range(n-1):F.append((a,n-1,next(i for i in range(n-1) if i!=a)))
    F.extend([(2,1,0),(n-1,2,1)])
    rows=[((1<<c) if a>b else 0)^((1<<(n+a)) if b>c else 0) for a,b,c in F]
    piv={}
    for r in rows:
        while r and r.bit_length() in piv:r^=piv[r.bit_length()]
        assert r
        piv[r.bit_length()]=r
    assert len(piv)==len(F)==2*n
    if n==8:
        counts=Counter(sum((r&x).bit_count()%2 for r in rows) for x in range(1<<16))
        assert counts=={j:math.comb(16,j) for j in range(17)}
        print('J8 minimal test triples in one-based names',*[100*a+10*b+c+111 for a,b,c in F])
for n in (4,6,8,10,32,128):triple_matrix(n)
for n in [3,4,6,8]:
    tests=[(i,k,i>j,j>k) for i,j,k in permutations(range(n),3)]
    good=[x for x in range(1<<(2*n)) if all(bool(x>>k&1)*a==bool(x>>(n+i)&1)*b for i,k,a,b in tests)]
    assert good==([0,33] if n==3 else [0])
    print('triple consistency',n,len(good))
for n in [4,6]:
    p=list(permutations(range(1,n+1)))
    U=np.array([[(m>>i)&1 for i in range(n+1)] for m in range(2**(n+1)) if m.bit_count()%2==0],dtype=np.int32)
    alive=np.ones((len(U),len(U)),dtype=bool)
    for w in p:
        v=(0,)+w
        M=(U[:,v]@U[:,v[1:]+v[:1]].T)%2
        odd=sum(i>j for i,j in combinations(w,2))%2
        if w==p[0]:ref=M
        alive&=((M^ref)==odd)
    assert not alive.any()
    print('fixed matrix entries ruled out',n,len(U)**2)
# Distance graphs in each sector. Check the exact observed fork condition over all binary linear sensors.
for n in (4,6,8,10,12):
    for k in range(1,n//2+1):
        sub=[x for x in range(1<<n) if x.bit_count()==k]
        for r in range(1,k+1):
            if 2*k==n and r==k:continue
            a,b=sub[:2]
            assert (a^b).bit_count()==2
            assert any((a^z).bit_count()==(b^z).bit_count()==2*r for z in sub)
    print('all nonexceptional distance links checked',n)
G=json.loads(Path("data/graph.json").read_text())
A=np.zeros((256,256),dtype=np.int64)
for i,g in enumerate(G):
    A[i,g]=1
    assert g==[i^(3<<j) for j in range(7) if ((i>>j)&3) in (1,2)]
assert (A==A.T).all() and A.sum()==896
# Construct online ranks and invert each reached predecessor through a nontrivial horizon.
def ranks(steps):
    table={85:[(85,)]}
    for _ in range(steps):
        new=defaultdict(list)
        for x in sorted(table):
            for y in G[x]:
                off=len(new[y])
                for j,w in enumerate(table[x]):
                    p=w+(y,)
                    assert j+off==len(new[y]) and table[x][len(new[y])-off]==p[:-1]
                    new[y].append(p)
        assert all(len(set(v))==len(v) for v in new.values())
        table=new
    return len(table[85]),sum(map(len,table.values()))
print('online ranks at 8 hits, returns and paths',*ranks(8))
groups=[np.array([x for x in range(256) if x.bit_count()==k]) for k in range(9)]
W=groups[4]; T=A[np.ix_(W,W)]
eig,V=np.linalg.eigh(T)
L=1/np.sin(np.pi/18)-1
gap=2*np.sin(np.pi/18)
v=abs(V[:,-1])
assert abs(eig[-1]-L)<1e-12
# Independent Slater determinant for all 70 amplitudes.
F=np.sqrt(2/9)*np.sin(np.pi*np.outer(range(1,9),range(1,5))/9)
wave=np.abs([np.linalg.det(F[[i for i in range(8) if x>>i&1]]) for x in W])
assert max(abs(v-wave))<1e-12
edges=[(int(x),int(y)) for x in W for y in G[x] if x<y]
masks=[3<<j for j in range(7)]
def marker(j):
    H=np.zeros_like(A)
    if j==7:
        x,y=85,86
        H[x,y]=H[y,x]=1
    else:
        for x in range(256):
            y=x^masks[j]
            H[x,y]=A[x,y]
    return H
marks=[marker(j) for j in range(8)]
assert np.array_equal(sum(marks[:7]),A)
target=[float(v@h[np.ix_(W,W)]@v) for h in marks]
assert abs(sum(target[:7])-L)<1e-12
def seed(m):
    # Floating point proposes a positive witness. Subsequent inequalities use Python integers only.
    _,u=np.linalg.eigh(m)
    return np.array([max(1,round(abs(t)*10**12)) for t in u[:,-1]],dtype=object)
def cert(M):
    blocks=[M[np.ix_(S,S)] for S in groups]
    p=[seed(b) for b in blocks]
    ans=[]
    for b in (1,2):
        q=[]
        for B,c in zip(blocks,p):
            d=B.astype(object)@c
            if b==2:d=B.astype(object)@d
            q.append(max((x+y-1)//y for x,y in zip(d,c)))
        Q=max(q)
        B=blocks[4].astype(object);c=p[4]
        a=B@c
        if b==2:a=B@a
        assert all((Q-1)*x<y<=Q*x for x,y in zip(c,a))
        ans.append(Q)
    return ans
def least(B,Q):
    # Monotone iteration certifies the minimum internal sizes, not just one feasible allocation.
    c=np.ones(len(B),dtype=np.int64)
    for t in range(100000):
        assert int(max(c))*int(max(B.sum(axis=1)))+Q<2**62
        d=np.maximum(c,(B@c+Q-1)//Q)
        if np.array_equal(c,d):return c,t
        c=d
    raise ArithmeticError(Q)
data=[]
for N in [1,2,4,8,16,32,64,128,256,512,1024,2048,4096]:
    q=cert(N*A)
    prices=[cert(N*A+h) for h in marks]
    assert q==[math.ceil(N*L),math.ceil((N*L)**2)]
    estimates=[(p[1]-q[1])/(2*N*L) for p in prices]
    err=max(abs(x-y) for x,y in zip(estimates,target))
    bound=1/(N*gap-2)+1/(N*L) if N*gap>2 else None
    assert not bound or err<bound
    c,t=least(N*T,q[0])
    tangent=lambda u:np.linalg.norm(u-v*(v@u))/(v@u)
    g=np.linalg.inv(q[0]*np.eye(len(v))-N*T)
    worst=max(tangent(u) for u in g.T)
    assert tangent(c)<=worst+1e-12
    data.append(dict(N=N,base=q,marks=prices,est=estimates,error=err,bound=bound,least=c.tolist(),sweeps=t,
                     worst=float(worst),angle=float(tangent(c)),slots=int(sum(c)),maximum=int(max(c))))
    print('N, Q1, Q2, marked 85-86, max error, half-sector internal sum/max',N,*q,*prices[-1],round(err,8),sum(c),max(c))
for b in (1,2):
    B=np.linalg.matrix_power(A,b)
    Q=data[0]['base'][b-1];c,t=least(B,Q)
    assert all(B@c<=Q*c)
    print('full bank b, emitted alphabet, internal sum/max, table entries, slots',b,Q,sum(c),max(c),sum(B@c),Q*sum(c))
    # Realize all arriving microstates in the inverse table directly.
    for y in range(256):
        visits=[(y,)]
        for _ in range(b):visits=[(x,)+s for s in visits for x in G[s[0]]]
        ins=[(p,j) for p in visits for j in range(c[p[0]])]
        book={divmod(i,Q):u for i,u in enumerate(ins)}
        assert len(book)==len(ins)==(B@c)[y] and all(t<c[y] and r<Q for t,r in book)
print('target grouped, then one edge',*[round(x,8) for x in target])
print('last marked estimate',round(data[-1]['est'][-1],9))
def rounded(x):
    if isinstance(x,dict):return {k:rounded(v) for k,v in x.items()}
    if isinstance(x,list):return [rounded(v) for v in x]
    if isinstance(x,float):return round(x,11)
    return x
out=dict(W=W.tolist(),v=v.tolist(),target=target,L=L,gap=gap,rows=data)
Path(sys.argv[1]).write_text(json.dumps(rounded(out),sort_keys=True,separators=(',',':'))+'\n')
print('PASS integer price certificates and independent controls')
