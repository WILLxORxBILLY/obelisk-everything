import numpy as np, itertools
from collections import Counter
def B(r,x,y): return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(r))%2
def turn(r,a,x): return x^(a if B(r,a,x) else 0)
def group(r):
    gens=[tuple(turn(r,a,x) for x in range(4**r)) for a in range(1,4**r)]
    idt=tuple(range(4**r)); seen={idt}; st=[idt]
    while st:
        g=st.pop()
        for h in gens:
            k=tuple(h[v] for v in g)
            if k not in seen: seen.add(k); st.append(k)
    return seen
def orbits(G,N):
    left=set(range(1,N)); out=[]
    while left:
        o={g[min(left)] for g in G}; out.append(sorted(o)); left-=o
    return sorted(map(len,out))
for r in (1,2):
    G=group(r); N=4**r
    print(f'{r} pair(s): moves {len(G)}; kinds of non-nothing, nothing kept: {orbits(G,N)}; one meaning kept: {orbits([g for g in G if g[1]==1],N)}', end='')
    if r==2: print('; one silent set {1,4,5} kept as a set:',orbits([g for g in G if {g[1],g[4],g[5]}=={1,4,5}],N),'; the first pair kept as a pair:',orbits([g for g in G if {g[1],g[2],g[3]}=={1,2,3}],N))
    else: print()
# irreducible carriers of the signs: group of signed words {i^p W}, quaternion type
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex);I=np.eye(2,dtype=complex)
def closure(g):
    key=lambda m: tuple(np.round(m.flatten(),6)); e=np.eye(len(g[0]),dtype=complex); seen={key(e):e}; st=[e]
    while st:
        m=st.pop()
        for h in g:
            k=m@h
            if key(k) not in seen: seen[key(k)]=k; st.append(k)
    return list(seen.values())
key=lambda m: tuple(np.round(m.flatten()+0,6)+0)
for r,g in ((1,[1j*X,1j*Z]),(2,[np.kron(1j*X,I),np.kron(1j*Z,I),np.kron(I,1j*X),np.kron(I,1j*Z)])):
    G=closure(g); left={key(m):m for m in G}; cl=0
    while left:
        m=next(iter(left.values())); cl+=1
        for h in G: left.pop(key(h@m@np.linalg.inv(h)),None)
    print(f'{r} pair(s): signed words {len(G)}, kinds of carrier {cl}, of which {4**r} ignore the sign -> carriers that feel the sign: {cl-4**r}, with 2^{r} = {2**r} states ({4**r}*1 + {2**r}^2 = {4**r+4**r} = {len(G)})')
# a quarter turn about Z: when does a word, and when does a state, come back?
U=(I+1j*Z)/np.sqrt(2); w=X; p=I
for n in range(1,9):
    p=U@p; print(n,'quarter turns: word X back:',np.allclose(p@X@np.linalg.inv(p),X),'| state sign:',1 if np.allclose(p,I) else -1 if np.allclose(p,-I) else '-',end=' ; ' if n%2 else '\n')
SW=(np.eye(4)+np.kron(X,X)+np.kron(Y,Y)+np.kron(Z,Z))/2
print('swapping two carriers: signs',Counter(np.round(np.linalg.eigvalsh(SW)).astype(int)))
