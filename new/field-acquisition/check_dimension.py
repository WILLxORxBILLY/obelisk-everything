"""Independent small unrestricted minimax and tests of the constructive proofs."""
from itertools import product,permutations
from functools import lru_cache
from random import Random
from collections import Counter
import json
import dimension as dim
from residual import solve_menu
from return_paths import optimum,product_calendar
from check_order import verify
from check_pattern import xor_rows,span,independent

rng=Random(307)

def literal():
    # Three axes. Distances via cardinality of each map image on the full cube.
    I=(1,2,4)
    frames=[F for F in permutations(range(1,8),3) if independent(F)]
    choices={a:[F for F in frames if F[0]==a] for a in range(1,8)}
    dist={(F,G):2*(len(set(span([a^b for a,b in zip(F,G)]))).bit_length()-1)
          for F in frames for G in frames}
    peel=0
    for (F,G),cost in dist.items():
        if F[0]==G[0]:continue
        N,v=dim.peel(F,G,1)
        assert N[0]==G[0] and dist[F,N]==2 and dist[N,G]==cost-2
        peel+=1
    def exact(words,calendar):
        pool=list({tuple(xor_rows(a,F) for a in W[1:]) for W in words for F in choices[1]})
        @lru_cache(None)
        def minimax(slot,live,F):
            if slot==len(calendar):return dist[F,I]
            groups={}
            for j in live:
                event=tuple(x for x,r in zip(pool[j],calendar) if r==slot)
                groups.setdefault(event,[]).append(j)
            return max(min(dist[F,G]+minimax(slot+1,tuple(C),G)
                           for G in choices[pool[C[0]][slot]]) for C in groups.values())
        ans=minimax(0,tuple(range(len(pool))),I)
        minimax.cache_clear()
        return ans
    hist=Counter()
    for i in range(90):
        m=rng.randint(2,7)
        W=[]
        for _ in range(rng.randint(1,3)):
            w=[1]
            for j in range(m):
                w.append(rng.choice([x for x in range(1,8) if x!=w[-1] and (j<m-1 or x!=1)]))
            W.append(w)
        calendar=[rng.randrange(j+1) for j in range(m)]
        expected=exact(W,calendar)
        got=solve_menu(3,W,calendar)
        assert got['turns']==expected,(W,calendar,got,expected)
        low=expected
        for n in (4,5):
            result=solve_menu(n,W,calendar)
            assert result['turns']>=low
            low=result['turns']
            if result['visible']:assert solve_menu(n,W,calendar,False)['turns']==low
        hist[expected]+=1
    return dict(peels=peel,unrestricted=hist)

def adversarial():
    count=0
    checks=0
    for p in range(1,7):
        n=p+1
        for rel in product(*(range(1,i+1) for i in range(1,p+1))):
            def controller(i,pub,F):
                B=[pub[i-1]]
                while len(B)<n:
                    x=rng.randrange(1,1<<n)
                    if independent(B+[x]):B.append(x)
                return B
            t=dim.challenge(n,1,rel,controller)
            assert all(any(r<=j+1<=i for j in [0]+t['cuts']) for i,r in enumerate(rel,1))
            # Test simultaneous bound on original, unnormalized summit by image size.
            M=t['original'][-1]
            for mask in range(1<<(p-1)):
                R={i+1 for i in range(p-1) if mask>>i&1}
                forbidden=[t['requests'][j-1]^1 for j in R|{p}]
                vals=set()
                for x in range(1<<n):
                    if any(bin(x&d).count('1')%2 for d in forbidden):continue
                    vals.add(x^sum((bin(x&d).count('1')%2)<<j for j,d in enumerate(M)))
                assert len(set(t['cuts'])-R)<=len(vals).bit_length()-1+t['steps'][-1]['paid']-p
                checks+=1
            count+=1
    return dict(calendars=count,original_summit_checks=checks)

def permutations_test():
    hist=Counter()
    for p in range(1,7):
        for k in range(p):
            for order in permutations(range(1,p),k):
                n=p+1
                a=[1<<j for j in range(n)]
                for _ in range(n*3):
                    i,j=rng.sample(range(n),2)
                    a[i]^=a[j]
                H=[i for i in range(1,p) if rng.randrange(2)]
                r=[1+max([0]+[j for j in H if j<i]) for i in range(1,p+1)]
                z=dim.permute(n,a[0],a[1:],r,H,order)
                verify(z)
                assert z['requests']==a[1:]+[a[j] for j in order]
                assert z['turns']==2*(p+1+len(set(H)|set(order))+z['repair'])
                if list(order)==sorted(order,reverse=True):assert not z['repair']
                hist[z['repair']]+=1
    exact=[]
    for p in range(2,6):
        for order in permutations(range(1,p)):
            W=list(dim.eye(p+1))+[1<<j for j in order]
            r=list(range(p))+[p]*(p-1)
            z=solve_menu(p+1,[W],r)
            assert z['turns']==4*p+2*int(list(order)!=sorted(order,reverse=True))
            exact.append(z['turns'])
    return dict(compiled=hist,sequential=exact)

def gaps():
    # Old unrestricted pivots can select both points in the same cell.
    # Four binary words require every legal one-per-cell center to miss twice.
    from return_paths import binary,pivot_bound
    r=product_calendar([2,2])
    sets=[binary(w) for w in ('00','01','10','11')]
    assert pivot_bound(r,sets)==18 and optimum(r,sets,6)['turns']==20
    rows=[]
    for menu in [sets[:1],sets[::3],sets]:
        W=[list(dim.eye(6))+[1<<j for j in sorted(R,reverse=True)] for R in menu]
        for n in [6,7,11]:
            res=solve_menu(n,W,[x-1 for x in r]+[5,5])
            expected=optimum(r,menu,n)['turns']
            assert res['turns']==expected,(n,menu,res)
            rows.append(dict(n=n,worlds=len(menu),**res))
    return rows

def fork_test():
    import hidden
    W=[[1,2,1,4,2,5]]
    game=[]
    counts=[]
    for n in (3,4,5):
        res=hidden.price(n,W)
        assert solve_menu(n,W)['turns']==res['turns']==(12 if n==3 else 14)
        game.append(res)
        seen={}
        trials=0
        for x,y in permutations(range(2,1<<n),2):
            if not independent([1,x,y]):continue
            path=dim.fork(n,1,x,y)
            verify(path)
            assert seen.setdefault(x,path['blocks'][:2])==path['blocks'][:2]
            trials+=1
        counts.append(trials)
    return dict(original_solver=game,all_embeddings=counts)

def threshold():
    import hidden
    rows=[]
    count=0
    for k in range(2,10):
        for n in range(k+1,2*k+2):
            expected=2*(3*k+2+int(n>2*k))
            if k<=3:
                W,cal=dim.sharp_instance(k)
                table=solve_menu(n,W,cal)
                old=hidden.price(n,W,cal)
                assert expected==table['turns']==old['turns']
                rows.append(dict(n=n,old=old,table=table))
            for _ in range(3):
                A=list(dim.eye(n))
                for j in range(4*n):
                    a,b=rng.sample(range(n),2)
                    A[a]^=A[b]
                prefix=None
                for y in A[k:]+[A[k]^A[0]]:
                    plan=dim.sharp(n,A[:k],y)
                    assert plan['turns']==expected
                    if prefix is not None:assert prefix==plan['blocks'][:2*k]
                    prefix=plan['blocks'][:2*k]
                    verify(plan)
                    count+=1
    return dict(solvers=rows,literal_paths=count)

if __name__=='__main__':
    print(json.dumps(dict(fork=fork_test(),small=literal(),challenges=adversarial(),orders=permutations_test(),
                          paired=gaps(),threshold=threshold()),indent=2,sort_keys=True))
