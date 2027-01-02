"""Independent checks by literal image sizes and exhaustive legal endpoint search."""
import itertools,json,random
from collections import Counter
from functools import lru_cache
import flags as f
from temporal import challenge,greedy,prices
rng=random.Random(778133)
def apply(F,x):
    return sum((bin(x&r).count('1')%2)<<j for j,r in enumerate(F))
def size(F):
    return len({apply(F,x) for x in range(1<<len(F))})
def exhaustive(k,n):
    steps=[2<<i for i in range(k)]
    target=1+sum(steps)
    I=tuple(1<<i for i in range(n))
    @lru_cache(None)
    def search(F,i):
        if i==k:return (size(tuple(x^y for x,y in zip(I,F)))).bit_length()-1
        def options():
            for v in range(1,1<<n,2):
                G=tuple(x^(steps[i] if v>>j&1 else 0) for j,x in enumerate(F))
                if size(G)==1<<n:yield search(G,i+1)
        return min(options())
    hist=Counter()
    for rows in itertools.product(range(1<<n),repeat=n-1):
        F=(target,)+rows
        if size(F)!=1<<n:continue
        cert=f.optimal_return(F,1,steps)
        assert search(F,0)==cert['extra']
        hist[(cert['fixed_rank'],max(cert['defects']))]+=1
    return {str(a):v for a,v in sorted(hist.items())}

def split_check():
    count=0
    for M in itertools.product(range(8),repeat=3):
        if size(M)!=8 or M==(1,2,4):continue
        for z in range(1,8):
            x,y=f.split_rows([1,2,4],M,z,1)
            assert len({0,x[0],y[0],z})==4
            count+=1
    return count

def sample_basis(n):
    out=list(f.eye(n))
    for _ in range(4*n):
        i,j=rng.sample(range(n),2)
        out[i]^=out[j]
    return out

def graph_check():
    count=0
    for l in range(1,6):
        for extra in range(3):
            k=2*l+1+extra
            for _ in range(6):
                # Nullspace outside N allowed. Include cases with minimum change rank.
                M=sample_basis(k)
                N=sample_basis(k)[:2*l+1]
                if f.rank(f.mul(N,f.plus(M,f.eye(k))))<l:continue
                if count%2:
                    J=list(f.mul(f.inverse(N+f.add_independent(N,f.eye(k),extra)),f.mul(N+([0]*extra),M)))
                    M=J
                z=rng.randrange(1,1<<k)
                L,R=f.split_rows(N,M,z,l)
                def span(S):
                    out={0}
                    for x in S:out|={x^v for v in out}
                    return out
                assert span(L)&span(R)=={0} and z not in (span(L)|span(R))
                count+=1
            M=[(1<<i)^((1<<(l+i)) if i<l else 0) for i in range(k)]
            L,R=f.split_rows(list(f.eye(k))[:2*l+1],M,1,l)
            assert f.rank(L+R)==2*l
            count+=1
    return count

def arbitrary(history,F):
    a=history[-1][0]
    n=len(F)
    if rng.randrange(4)==0:
        return tuple([a]+f.add_independent([a],sample_basis(n),n-1))
    d=a^F[0]
    u=f.row(d,f.inverse(F))
    v=rng.randrange(1<<n)
    v^=f.solve([1,u],[1^f.dot(v,1),f.dot(v,u)])
    return f.plus(F,f.outer(v,d,n))

def results():
    sample=[]
    for t in range(2,10):
        for agent in (greedy,arbitrary):
            out=challenge(t,agent,exact=True)
            assert out['actual']>=out['minimum']==prices(t)['narrow']+2*t
            sample.append(out)
    return sample
def widths():
    from check_order import verify
    from temporal import compile_path
    checked=0
    for t in range(2,6):
        k=2*t+1
        for s in range(1,k+1):
            for agent in (greedy,arbitrary):
                path=challenge(t,agent,exact=True,surplus=s)
                low,high=f.bounds(t,s)
                assert path['minimum']==prices(t)['narrow']+2*low
                n=2*k+1+s
                b,*A=sample_basis(n)
                U,Y=A[:k],A[k:2*k]
                Q=list(f.mul(path['choices'],Y))
                z=Q.pop()
                p=f.reset_path(b,U,Y,Q,z,list(f.mul(path['return_basis'],Y)),n)
                verify(p)
                assert p['turns']==prices(t)['narrow']+2*t
                small=compile_path(b,U,Y,Q,z,list(f.mul(path['return_basis'],Y)),surplus=s)
                verify(small)
                assert small['requests']==p['requests']
                assert min(p['turns'],small['turns'])<=prices(t)['narrow']+2*high
                checked+=1
    return checked
if __name__=='__main__':
    print(json.dumps(dict(one=exhaustive(1,3),two=exhaustive(2,4),three=exhaustive(3,4),
                          split=split_check(),graph=graph_check(),paths=results(),widths=widths()),indent=2))
