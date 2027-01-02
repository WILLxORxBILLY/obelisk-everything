"""What the firing rule can ever make. A start is a set of items with a symmetric "other" graph; items are subsets (bit masks) of
an independent start. Rule: every other pair a, x adds a+x."""
import itertools
pc=lambda x:bin(x).count('1')
def frame(k,E):
    N=[0]*k
    for i,j in E: N[i]|=1<<j;N[j]|=1<<i
    def B(u,v):
        r=0
        for i in range(k):
            if u>>i&1: r^=pc(N[i]&v)&1
        return r
    q=lambda u:(pc(u)+sum(1 for i,j in E if u>>i&1 and u>>j&1))&1
    return B,q
def reach(start,B):
    S=set(start);todo=list(S)
    while todo:
        a=todo.pop()
        for x in list(S):
            if B(a,x):
                c=a^x
                if c not in S: S.add(c);todo.append(c)
    return S
def connected(k,E):
    seen={0};todo=[0]
    while todo:
        a=todo.pop()
        for i,j in E:
            for p,r in((i,j),(j,i)):
                if p==a and r not in seen: seen.add(r);todo.append(r)
    return len(seen)==k
tab={}
for k in range(2,7):
    P=list(itertools.combinations(range(k),2));cnt={}
    for bits in range(2**len(P)):
        if k==6 and bits%7: continue            # a seventh of the 32,768 graphs on six starts
        E=[P[i] for i in range(len(P)) if bits>>i&1]
        if not connected(k,E): continue
        B,q=frame(k,E);S=reach([1<<i for i in range(k)],B)
        odd={u for u in range(1,2**k) if q(u)}
        assert S<=odd and 0 not in S
        rad=sum(1 for u in range(2**k) if not any(B(u,1<<i) for i in range(k)))
        cnt[(rad,len(S),len(odd))]=cnt.get((rad,len(S),len(odd)),0)+1
    print(k,'starts, connected: (size of silent part, meanings ever made, odd meanings) of',2**k-1,':',dict(sorted(cnt.items())))
# 2. the two worlds the chain names: one pair (step 56), and the pair, its trace and its reader (step 59)
def show(k,E,names):
    B,q=frame(k,E);S=reach([1<<i for i in range(k)],B)
    nm=lambda u:'+'.join(names[i] for i in range(k) if u>>i&1)
    never=[u for u in range(1,2**k) if u not in S]
    print(names,': made',len(S),'of',2**k-1,'; never made:',[nm(u) for u in never] or 'none but "neither"')
    return B,S,never
show(2,[(0,1)],'uv')
B,S,never=show(4,[(0,1),(0,2),(1,2),(2,3)],'uvtW')
assert all(B(a,b) for a in never for b in never if a!=b);print('   the five never made are all other to each other')
assert all((a^b in never) for a in S for b in never if B(a,b));print('   firing a made meaning on one of the five gives one of the five')
print('   largest set of mutually silent made meanings:',max(len(c) for r in range(1,5) for c in itertools.combinations(sorted(S),r) if all(not B(a,b) for a in c for b in c)))
# 3. an i that commutes with everything: some set of starts whose sum is silent to every start, with (starts + other pairs) odd
def lab(n):
    m=2**n-1;return lambda u,v:pc((u&m)&(v>>n))+pc((u>>n)&(v&m))&1
def has_i(st,B):
    for r in range(1,len(st)+1):
        for c in itertools.combinations(st,r):
            t=0
            for x in c:t^=x
            if all(not B(t,s) for s in st) and (r+sum(B(a,b) for a,b in itertools.combinations(c,2)))%2: return True
    return False
def conn(st,B):
    seen={st[0]};todo=[st[0]]
    while todo:
        a=todo.pop()
        for b in st:
            if b not in seen and B(a,b): seen.add(b);todo.append(b)
    return len(seen)==len(st)
for n in(1,2):
    B=lab(n);res={}
    for r in range(2,4**n):
        for st in itertools.combinations(range(1,4**n),r):
            if conn(st,B):
                k=(r,has_i(st,B),len(reach(st,B)));res[k]=res.get(k,0)+1
        if n==2 and r==7: break
    print(f'3. pairs={n}, connected starts: (items in the start, an i exists, meanings made): number',dict(sorted(res.items())))
# 4. the same algebra by matrices: brackets of the made words, for the grown world
import numpy as np
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);I=np.eye(2)
w=lambda v:np.kron(np.linalg.matrix_power(X,v&1)@np.linalg.matrix_power(Z,v>>2&1),np.linalg.matrix_power(X,v>>1&1)@np.linalg.matrix_power(Z,v>>3&1)).astype(complex)
BB=lab(2);g=next((u,v,t,W) for u in range(1,16) for v in range(1,16) for t in range(1,16) for W in range(1,16) if BB(u,v)and BB(u,t)and BB(v,t)and BB(t,W)and not BB(u,W)and not BB(v,W)and t!=u^v)
def unit(v):
    m=w(v);return m if np.allclose(m@m,-np.eye(4)) else 1j*m
basis=[unit(v) for v in g];ok=lambda m,bs:np.linalg.matrix_rank(np.array([b.ravel().view(float) for b in bs+[m]]),tol=1e-9)>len(bs)
grew=True
while grew:
    grew=False
    for a in list(basis):
        for b in list(basis):
            c=a@b-b@a
            if ok(c,basis): basis.append(c/2);grew=True
kil=np.array([[-np.trace(a@b).real for a in basis] for b in basis])
print('4. grown world, real span of brackets: dimension',len(basis),'; all made words skew:',all(np.allclose(m.conj().T,-m) for m in basis),'; form positive:',bool(np.all(np.linalg.eigvalsh(kil)>0)))
print('ALL PASS')
