# Independent check of E1, E3, E4. Own code: numpy-free, meanings = bitmasks, B from adjacency; closure and parity written afresh.
import itertools, random, collections, sys
def pc(x): return bin(x).count('1')
def rank(rows):
    piv={}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in piv: r^=piv[h]
            else: piv[h]=r; break
    return len(piv)
def Bf(adj,u,v):
    s=0
    while u:
        i=(u&-u).bit_length()-1; u&=u-1; s^=pc(adj[i]&v)&1
    return s
def tables(n,adj):
    N=1<<n; img=[0]*N
    for u in range(1,N):
        l=u&-u; img[u]=img[u^l]^adj[l.bit_length()-1]
    par=[0]*N
    for u in range(1,N):
        l=u&-u; r=u^l; i=l.bit_length()-1
        par[u]=par[r]^1^(pc(adj[i]&r)&1)
    return img,par   # B(u,v)=pc(img[u]&v)&1
def closure(start,img):
    X=set(start); todo=list(X)
    while todo:
        u=todo.pop()
        for v in list(X):
            if pc(img[u]&v)&1 and (u^v) not in X: X.add(u^v); todo.append(u^v)
    return X
def comps(n,adj):
    seen=0; out=[]
    for i in range(n):
        if seen>>i&1: continue
        c=1<<i
        while True:
            d=c
            for j in range(n):
                if c>>j&1: d|=adj[j]
            if d==c: break
            c=d
        seen|=c; out.append(pc(c))
    return tuple(sorted(out,reverse=True))
def graph(n,mask,pairs):
    adj=[0]*n
    for k,(i,j) in enumerate(pairs):
        if mask>>k&1: adj[i]|=1<<j; adj[j]|=1<<i
    return adj
for n in (2,4,6):
    pairs=list(itertools.combinations(range(n),2)); res=collections.Counter(); tot=0; bad=0
    for m in range(1<<len(pairs)):
        adj=graph(n,m,pairs)
        if rank(adj)<n: continue
        tot+=1; img,par=tables(n,adj); X=closure([1<<i for i in range(n)],img)
        bad+=any(par[u]==0 for u in X); res[(comps(n,adj),len(X),sum(par))]+=1
    print(f'n={n}: ALL {tot} independent labelled starts; an even one made in {bad}'); 
    for k,v in sorted(res.items()): print('   components',k[0],'reached',k[1],'of odd',k[2],':',v)
rnd=random.Random(20261226)
for n,T in ((8,1500),(10,250)):
    pairs=list(itertools.combinations(range(n),2)); res=collections.Counter(); tot=bad=0
    while tot<T:
        p=rnd.choice((.15,.22,.3,.5,.75)); m=sum(1<<k for k in range(len(pairs)) if rnd.random()<p)
        adj=graph(n,m,pairs)
        if rank(adj)<n: continue
        tot+=1; img,par=tables(n,adj); X=closure([1<<i for i in range(n)],img); bad+=any(par[u]==0 for u in X)
        c=comps(n,adj); res[(c,len(X),sum(par))]+=1
    print(f'n={n}: {tot} random independent starts; an even one made in {bad}')
    for k,v in sorted(res.items()): print('   components',k[0],'reached',k[1],'of odd',k[2],':',v)
