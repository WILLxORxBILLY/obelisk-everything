"""Exact shortest-word atlas. No choice of actor depends on a response."""
from gates import *
from collections import Counter
def explore(tables,seed=0):
    n=len(tables[0])
    start=(1<<seed,)*len(tables)
    queue=[start];writes={start:()}
    for a in queue:
        for j in range(n):
            b=tuple(T(M,1<<j,x)for M,x in zip(tables,a))
            if b not in writes:
                writes[b]=writes[a]+(j,)
                queue.append(b)
    return writes
def profile_pairs(G,H):
    a=explore([G,H]);r,c=[sorted(set(x[i] for x in a)) for i in range(2)]
    L=len(max(a.values(),key=len))
    assert len(a)==len(r)*len(c)
    hist=Counter(map(len,a.values()))
    print('pair',len(G),len(r),len(c),len(a),'last depth',L,hist[L])
    return dict(g=G,h=H,rows=r,cols=c,words=[[list(a[x,y]) for y in c] for x in r],
                hist=[hist[i] for i in range(L+1)])
def tern(X,b):
    # Binary planes. 1,2,3 represent colors 0,1,2. Zero is an extra profile.
    def act(v,w):
        return tuple(t^(s if t and s and t!=s else 0)for s,t in zip(v,w))
    q=list(dict.fromkeys(X))
    for a in q:
        for c in list(q):
            for d in (act(a,c),act(c,a))+((tuple(i^j for i,j in zip(a,c)),)if b else ()):
                if d not in q:q.append(d)
    return sorted(q)
def plane_census():
    X=list(itertools.product((1,2,3),repeat=2))
    masks=Counter()
    for n in range(1,10):
        for C in itertools.combinations(X,n):
            if all(len(set(p))==3 for p in zip(*C)) and len(tern(C,False))==n:masks[n]+=1
    assert masks=={3:6,9:1}
    triple=[(1,1,1),(2,1,2),(1,2,2)]
    R=tern(triple,False);all3=tern(triple,True)
    assert R==sorted((i+1,j+1,(i+j)%3+1)for i in range(3)for j in range(3)) and len(all3)==64
    for p,q in pairs(3):assert len(set((x[p],x[q])for x in R))==9
    print('plane relations',dict(masks),'triple',len(R),'with XOR',len(all3))
    return dict(roots=triple,points=R)
def active(G):
    S={0}
    for i in range(len(G)):
        S|=set(j for x in S for j in bits(G[x]))
    return S
def check():
    out={}
    for n in range(2,5):
        tabs=[table(n,j)for j in range(1<<len(pairs(n))) if len(active(table(n,j)))==n]
        sizes={G:len(explore([G]))for G in tabs}
        for G,H in itertools.combinations_with_replacement(tabs,2):
            assert len(explore([G,H]))==sizes[G]*(1 if G==H else sizes[H])
        print('connected pair census',n,len(tabs),len(tabs)*(len(tabs)+1)//2)
        out[n]=Counter((rank(G),s)for G,s in sizes.items())
        if n==3:
            # All seven visible pointed components together (including the isolate).
            M=[table(n,j)for j in range(8)]
            size=len(explore(M))
            assert size==3**4*2**4
            print('simultaneous n=3 fixed leaf orbit',size,'all terms',3*size)
    # distinct actor supports with equal ternary patterns
    for masks,expected in [([3,5,6,7],144),([3,5,6],72),([1,2,3,5,6],648)]:
        assert len(explore([table(3,j) for j in masks]))==expected
    return out
def actions():
    R=plane_census();check()
    K=banks()
    save_data('atlas',dict(plane=R,**{'R'+str(n):profile_pairs(K['E'+str(n)],K['U'+str(n)])for n in [6,8]}))
if __name__=='__main__':actions()
