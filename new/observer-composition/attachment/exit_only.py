"""Independent verification without coordinates carried across time."""
from law import *
from collections import Counter

def selfdual(n):
    # Enumerate all alternating row families G^2=I on labelled vertices.
    def gen(prefix):
        k=len(prefix)
        if k==n:yield prefix;return
        fixed=sum((col>>k&1)<<i for i,col in enumerate(prefix))
        for top in range(1<<(n-k-1)):
            x=fixed|(top<<(k+1))
            if x.bit_count()%2 and not any((x&y).bit_count()%2 for y in prefix):
                yield from gen(prefix+(x,))
    return gen(())
def update(A,i,j):
    change=A[i]^(1<<j)
    return tuple(v^(change if k==j else (change>>k&1)<<j)for k,v in enumerate(A))
def test():
    for n in (2,4,6,8):
        one=(1<<n)-1
        C=Counter()
        for A in selfdual(n):
            C['origins']+=1
            assert frame(A)
            for i,j in permutations(range(n),2):
                if not A[i]>>j&1:continue
                M=update(A,i,j)
                D=one^choose(one,M)
                if A[i]==1<<j:
                    C['isolated']+=1
                    assert A[j]==1<<i and M==A and not D
                else:
                    C['visible']+=1
                    XX=[k for k,x in enumerate(M) if (choose(x,M)^(1<<k))==D and D&x]
                    assert XX==[i]and M[i]^D==1<<j
                    assert update(M,i,j)==A and not frame(M)
        print('n',n,'self-inverse labelled matrices',C['origins'],'visible directed hits',C['visible'],'isolated',C['isolated'])
    for n,g in BANKS.items():
        t=run(g,'Y')
        @lru_cache(None)
        def f(x,r):
            if sum(i!=j for i,j in zip(x,t))>r:return Counter()
            if r==0:return Counter({0:1})
            out=Counter()
            for i,j in actions(x):
                p=(i,j)==(2,3)and x[i]==g[2]and x[j]==g[3]
                b=1 if p else 2 if {i,j}=={2,3} or {x[i],x[j]}=={g[2],g[3]} else 0
                for k,num in f(step(x,i,j),r-1).items():out[k|b]+=num
            return out
        cnt=[f(g,i)for i in range(1,5)]
        assert all(v[0]==0 for v in cnt[:3])and cnt[-1][0]and cnt[-1][1]
        print(n,'exact roster Y, lengths 1..4, avoiding both slots and grades together versus exact occurrence')
        print([(w[0],w[1]+w[3])for w in cnt])
        for seq in (((2,0),(3,0),(2,3),(3,0)),((2,0),(0,3),(2,0),(0,3))):
            v=g
            for p in seq:
                assert B(v[p[0]],v[p[1]])
                v=step(v,*p)
            assert v==t
if __name__=='__main__':test()
