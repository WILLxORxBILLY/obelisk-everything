"""Finite Haah-type algebras. Coordinates are independently enumerated edges."""
from itertools import combinations,product
from collections import Counter
def basis(S):
    d={}
    for x in S:
        while x:
            i=x.bit_length()
            if i not in d:d[i]=x;break
            x^=d[i]
    return list(d.values())
def rank(S):return len(basis(S))
def parity(x):return x.bit_count()&1
def combine(word,S):
    v=0
    while word:
        b=word&-word;word-=b;v^=S[b.bit_length()-1]
    return v
def radical(rows):
    r={};z=[]
    for i,x in enumerate(rows):
        t=1<<i
        while x:
            k=x.bit_length()
            if k not in r:r[k]=x,t;break
            y,v=r[k];x^=y;t^=v
        else:z.append(t)
    return z
def grid(n,m,holes=(),torus=False,tri=False):
    def v(i,j):return (i%n,j%m) if torus else (i,j)
    F=[]
    for i,j in product(range(n),range(m)):
        if (i,j) in holes:continue
        a,b,c,d=v(i,j),v(i+1,j),v(i+1,j+1),v(i,j+1)
        if tri:F.extend([(a,b,c),(a,c,d)])
        else:F.append((a,b,c,d))
    return F
def edge(a,b):return tuple(sorted((a,b)))
def surface(F):
    adj={}
    for i,c in enumerate(F):
        for v,w in zip(c,c[1:]+c[:1]):adj.setdefault(edge(v,w),[]).append(i)
    R=list(adj);D=[e for e in R if len(adj[e])==2]
    V=sorted(set(sum(R,())));O=[e for e in R if e not in D]
    bd=set(sum(O,()));L=[];left=set(bd)
    while left:
        z=[min(left)];left.remove(z[0])
        while True:
            opts=[v for v in left if edge(z[-1],v) in O]
            if not opts:break
            z.append(min(opts));left.remove(z[-1])
        assert edge(z[0],z[-1])in O
        L.append([1<<R.index(edge(v,w))for v,w in zip(z,z[1:]+z[:1])])
    red=[sum(1<<V.index(x)for x in e)for e in R]
    blue=[sum(1<<j for j in adj[e])for e in D]
    G=[]
    for i,e in enumerate(R):
        G.append(sum(parity(red[i]&r)<<j for j,r in enumerate(red))+
                 (1<<(len(R)+D.index(e))if e in D else 0))
    for i,e in enumerate(D):
        G.append(sum(parity(blue[i]&b)<<(len(R)+j)for j,b in enumerate(blue))+(1<<R.index(e)))
    S=[sum(1<<j for j,e in enumerate(R)if i in adj[e]) for i in range(len(F))]
    S+=[sum(1<<(len(R)+j)for j,e in enumerate(D)if v in e)for v in V if v not in bd]
    h=(2-len(L)-len(V)+len(R)-len(F))//2
    return G,S,L,h,R
def trial(data,M):
    G,S,L,h,R=data;H=S+M
    images=[combine(t,G)for t in H]
    assert not any(parity(x&y)for x in H for y in images)
    d=rank(G);z=len(G)-d;s=rank(H);l=rank(images)
    k=len(L);e=sum(len(z)%2==0 for z in L);u=sum(map(len,L))-2*len(M)
    assert k and z==k+e and s==len(H) and s-l==1+(u==0)
    ell=2*h+max(0,(u+k-e)//2-1)
    assert d==2*(ell+l)
    return z,z-s+l,ell
def matching(l):
    for mask in range(1<<len(l)):
        if mask&(mask>>1) or mask&1 and mask>>(len(l)-1):continue
        yield [v for i,v in enumerate(l) if mask>>i&1]
def stress():
    # Compare the entire small support lattice with the component formula.
    G,S,L,h,R=surface(grid(2,2))
    for M in [[],L[0][:4:2],L[0][::2]]:
        H=S+M;Z=basis(H+radical(G));A=[combine(x,G)for x in H]
        for mask in range(1<<len(R)):
            bits=[1<<j for j in range(len(R)) if mask>>j&1]
            ker=radical([sum(parity(b&x)<<i for i,x in enumerate(A)) for b in bits])
            r=rank(Z+[combine(v,bits)for v in ker])-len(Z)
            B=set(sum([R[t.bit_length()-1]for t in L[0]],()))
            free=B-set(sum([R[t.bit_length()-1]for t in M],()))
            cc=[{v}for v in set(sum(R,()))]
            for x in M+bits:
                a,b=R[x.bit_length()-1]
                hits=[c for c in cc if a in c or b in c]
                for c in hits:cc.remove(c)
                cc.append(set.union(*hits))
            sizes=[len(c&free) for c in cc if c&free]
            assert r==len(free)-len(sizes)-int(bool(free)and all(t%2==0 for t in sizes))
    print('12288 disk support menus')
def main():
    count=0
    for w,h in [(1,1),(1,2),(2,2),(3,2),(3,3),(4,3)]:
        T=surface(grid(w,h));L=T[2][0];stats=Counter()
        for M in matching(L):
            z,r,t=trial(T,M);stats[t]+=1;count+=1
        print('disk',w,h,dict(stats))
    print(count,'disk matchings')
    for args in [(4,4,[(1,1)]),(6,4,[(1,1),(4,2)]),(5,5,[(1,1)],True),(5,5,[(1,1),(3,3)],True)]:
        T=surface(grid(*args))
        L=T[2]
        print('surface',T[3],list(map(len,L)),'empty / full',trial(T,[]),trial(T,sum([l[::2]for l in L],[])))
        for selected in product(*[[l[:2*j:2] for j in range(len(l)//2+1)] for l in L]):
            trial(T,sum(selected,[]))
    for F in [[(0,1,2)],grid(4,4,tri=True)[1:],grid(4,4,tri=True,torus=True)[1:]]:
        T=surface(F);L=T[2];print('odd',T[3],list(map(len,L)),trial(T,[]),trial(T,sum([l[:len(l)-1:2]for l in L],[])))
    stress()
if __name__=='__main__':main()
