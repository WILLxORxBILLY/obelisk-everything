"""Deterministic search for the two examples, independent of their verification."""
from linear import *
import random
from itertools import permutations
wedges=wedge
def sign(f,l):return phase(f(l[0]),f(l[1]))>>1
def case(n=3):
 r=2*n
 M=[(x,y,x^y) for x,y in combinations(range(1,4**n),2) if y<x^y and not B(x,y)]
 vec={l:wedges(*l[:2]) for l in M}
 nat=sum(wedges(1<<i,2<<i) for i in range(0,r,2))
 tried=0
 for k in range(1,1<<(r*(r-1)//2)):
    if rank(matrix(k,r))<r or rank(matrix(k^nat,r))<r:continue
    f=coordinates(matrix(k,r))
    L=[l for l in M if not bin(k&vec[l]).count('1')%2]
    p={l:sum(1<<a for a in l) for l in L}
    z={l:(p[l]<<2)|(phase(l[0],l[1])&2)|sign(f,l) for l in L}
    if tried<3:print('pencil',k,len(L),rank(p.values()),rank(z.values()),rank(vec[l] for l in L))
    tried+=1
    if rank(z.values())==(1<<r)-1-r:return k,L,p,z
def build():
 k,L,p,z=case(); rng=random.Random(5)
 best=100;goal=57
 for trial in range(80):
    rng.shuffle(L)
    bas=[]; span={}
    for l in L:
        x=z[l]
        while x:
            j=x.bit_length()
            if j not in span:span[j]=x;bas.append(l);break
            x^=span[j]
    for _ in range(50):
        _,ds=reduce_rows(p[l] for l in bas)
        u,v=ds
        bad=(1<<goal)-1-(u|v)
        if not bad:
            print('HIT',k,bin(u).count('1'),bin(v).count('1'),rank(wedges(*l[:2]) for l in bas))
            return bas
        if bin(bad).count('1')<best:best=bin(bad).count('1');print('best',best)
        piv,_=reduce_rows(z[l] for l in bas)
        opts=[]
        # new row is sum over mask d of old rows, exchange j with d[j]=1.
        for l in L:
            if l in bas:continue
            x=z[l];d=0
            while x:
                y,t=piv[x.bit_length()-1];x^=y;d^=t
            for g in [u&~v,v&~u,u&v]:
                if g&d:
                    h=(bad&~d)|(d&g)
                    opts.append((bin(h).count('1')-1,l,g&d))
        mn=min(s for s,l,t in opts);_,l,t=rng.choice([o for o in opts if o[0]==mn])
        bas[rng.choice(list(bits(t)))]=l
def pencil():
 k=13
 L=[(x,y,x^y) for x,y in combinations(range(1,256),2) if y<x^y and not B(x,y) and parity(k&(wedges(x%16,y%16)^wedges(x>>4,y>>4)))==0]
 p={l:sum(1<<a for a in l) for l in L}
 ff=coordinates(matrix(k,4));f=lambda a:ff(a%16)^(ff(a//16)<<4)
 z={l:(p[l]<<2)|(phase(l[0],l[1])&2)|sign(f,l) for l in L}
 return k,L,p,z
def seedgrids(L,p,z):
    L=set(L)
    l=sorted(L)[12]
    found={}
    for a,b in permutations(l,2):
        for c in range(1,256):
            if tuple(sorted((a,c,a^c))) not in L:continue
            for d in range(1,256):
                if rank([a,b,c,d])!=4:continue
                r=[[a,b,a^b],[c,d,c^d],[a^c,b^d,a^b^c^d]]
                G=[tuple(sorted(u)) for u in r+list(zip(*r))]
                if not all(t in L for t in G):continue
                sig=fold(z[t] for t in G)
                if not sig:continue
                for s in found:
                    if s!=sig:
                        seed=found[s]+G[1:]
                        if rank(z[t] for t in seed)==11:return seed
                found[sig]=G
def extend():
 k,L,p,z=pencil()
 seed=seedgrids(L,p,z)
 print('seed',seed)
 assert seed
 rng=random.Random(22)
 from functools import lru_cache
 @lru_cache(None)
 def splits(l):
    a,b,c=l;out=[]
    for t in range(1,256):
        ls=[tuple(sorted(l)) for l in [(a,t,a^t),(b,t,b^t),(c,a^t,b^t)]]
        if all(q in z for q in ls):out.append(ls)
    return out
 for trial in range(500):
    M=seed.copy()
    piv={}
    def add(x):
        while x:
            j=x.bit_length()
            if j not in piv:piv[j]=x;return j
            x^=piv[j]
    for l in M:add(p[l])
    while len(M)<247:
        rng.shuffle(M);nextg=None
        for j,l in enumerate(M):
            opts=splits(l);rng.shuffle(opts)
            for ls in opts:
                a=add(p[ls[0]])
                if not a:continue
                b=add(p[ls[1]])
                if not b:del piv[a];continue
                nextg=ls;break
            if nextg:break
        if not nextg:break
        M[j:j+1]=nextg
    print(len(M),rank(p[l] for l in M),rank(z[l] for l in M),rank(wedges(a,b) for a,b,c in M))
    if len(M)==247:return M

if __name__=='__main__':
    assert __debug__
    for k,search in [(57,build),(247,extend)]:
        M=search()
        assert list(map(list,M))==json.loads(Path(f'sharp{k}.json').read_text())
        print('Reconstructed',k)
