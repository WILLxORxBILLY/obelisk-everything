from itertools import product,combinations
from collections import Counter
from functools import lru_cache
def braid(t,w):
    l=list(t)
    for i in w:
        a,b=l[i:i+2]
        l[i:i+2]=[(2*a-b)%3,a]
    return tuple(l)
def inv(w):return [i for i in w[::-1] for _ in range(2)]
def right(w):return [i+3 for i in w]
P=[0,1,1];Q=[1,1,0];K=[0,1,0];D=P*2
B=[2,3,4,1,2,3,0,1,2];S=B*3+right(D)
H=[q+right(inv(q))+S for q in [[],P,Q,K]]
Z=D+right(D)
seed=(0,0,1,1,1,0)
dim=(0,0,1,0,0,1)
pairs=list(combinations(range(6),2))
def read(t):return tuple(int(t[i]!=t[j]) for i,j in pairs)
def words():
    return {i:sum([w for j,w in enumerate(H+[Z]) if i>>j&1],[]) for i in range(32)}
def tag(t):
    a,b,c=t
    return (a-b+c)%3,(a-b)%3,(b-c)%3
U=[0,0,1,0,0,2,1,3,2,1]
V=[0,0,1,0,2,1,0,3,2,1]
def bits(t):return tuple(int(a!=b) for a,b in combinations(t,2))
def mul(a,b):
    return a^b^(16 if sum(((a>>i)&1)*((b&((1<<i)-1)).bit_count()) for i in range(4))%2 else 0)
W=words()
even=[m for m in W if (m&15).bit_count()%2==0]
def depth(answers,labels):
    @lru_cache(None)
    def d(rows):
        if len({labels[i] for i in rows})==1:return 0
        return 1+min(max(d(tuple(i for i in rows if answers[i][j]==k)) for k in [0,1])
            for j in range(len(pairs)) if len({answers[i][j] for i in rows})==2)
    return d(tuple(range(len(labels))))
def check():
    for n,s,gens,size in [(3,seed[:3],[P],2),(4,(0,0,1,0),[P,Q],8),(5,(0,0,0,1,0),[U,V],8)]:
        states=list(product(range(3),repeat=n))
        def act(w):return tuple(bits(braid(t,w)) for t in states)
        a=act([]);seen={a};todo=[[]]
        while todo:
            w=todo.pop()
            for g in gens:
                k=act(w+g)
                if k not in seen:seen.add(k);todo.append(w+g)
        assert len(seen)==size
        if n==5:
            assert act(U*2)==act(V*2)==act((U+V)*4)==a!=act((U+V)*2)
            assert bits(braid(s,U+V))!=bits(braid(s,V+U))
        print(n,size,s,[bits(braid(s,w)) for w in ([U+V,V+U] if n==5 else [[],P if n==3 else D])])
    states=list(product(range(3),repeat=6))
    A={m:{t:braid(t,w) for t in states} for m,w in W.items()}
    counts=Counter()
    for t in states:
        a,u,v=tag(t[:3]);b,r,s=tag(t[3:])
        assert braid(t,S)==((a+s)%3,(a-r+s)%3,(a-r)%3,(b+v)%3,(b-u+v)%3,(b-u)%3)
        assert A[15][t]==braid(t,D)
        for m in W:
            assert braid(A[m][t],inv(W[m]))==t
            for j in W:assert A[j][A[m][t]]==A[mul(m,j)][t]
        n=len({read(A[m][t]) for m in W})
        e=len({read(A[m][t]) for m in even})
        counts[n,e]+=1
        assert n<=16 and (read(A[16][t])!=read(t))==(a!=b and any([u,v,r,s]))
        assert (e==16)==(a!=b and any([u,v]) and any([r,s]))
    print('PASS 729 states x 1024 products and all inverses, orbit counts',sorted(counts.items()))
    assert len({(read(A[m][seed]),read(A[m][seed[:3]+(0,0,0)])) for m in W})==32
    C=[A[m][seed] for m in (0,16,15,31)]
    assert [(read(t)[4],read(t)[9]) for t in C]==[(0,0),(1,1),(1,0),(0,1)]
    for w in [[],*[ [j] for j in range(5) ],[2,1]]:
        tests=[p for p,vv in zip(pairs,zip(*(read(braid(t,w)) for t in C))) if vv in [(1,1,0,0),(0,0,1,1)]]
        assert bool(tests)==(len(w)==2)
        if tests:print('mark after',w,tests)
    ans=[read(A[m][seed]) for m in even]
    for idx,f in [([3,4,7,9,10],even),([0,4,9],[m&15==15 for m in even])]:
        assert depth(ans,f)==len(idx)
        assert all(x==y or any(l[j]!=r[j] for j in idx) for x,l in zip(f,ans) for y,r in zip(f,ans))
        print('fixed and adaptive depth',len(idx),[pairs[i] for i in idx])
    # Every affine linear test on the four moving coordinates of every free even orbit.
    hist=set()
    for t in states:
        if len({read(A[m][t]) for m in even})<16:continue
        rows=[(1,)+tag(A[m][t][:3])[1:]+tag(A[m][t][3:])[1:] for m in even]
        for h in product(range(3),repeat=5):
            hist.add(sum(sum(a*b for a,b in zip(h,row))%3==0 for row in rows))
    print('all affine equality counts',sorted(hist))
    assert 8 not in hist
if __name__=='__main__':check()
