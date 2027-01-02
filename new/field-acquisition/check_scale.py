"""Cross-check against the full information game and literal actor simulator."""
import json
from itertools import combinations,product
from random import Random
from pathlib import Path
import return_paths as rp
from check_order import verify
import hidden

rng=Random(611)
def subsets(n):
    return [{j+1 for j in range(n) if x>>j&1} for x in range(1<<n)]

def audit():
    counts={}
    # No path restriction in the older solver. Index its calendar from zero.
    worlds=[[1,2,4,8,2],[1,2,4,8,4]]
    prices=[hidden.price(4,w,[0,0,1,3]) for w in ([worlds[0]],[worlds[1]],worlds)]
    assert [x['turns'] for x in prices]==[10,10,12]
    counts['table_game']=prices
    count=0
    for p in range(1,7):
        for r in product(*(range(1,i+1) for i in range(1,p+1))):
            def hits(H):
                return all(max(j for j in [0,*H] if j<i)+1>=t for i,t in enumerate(r,1))
            candidates=[H for H in subsets(p-1) if hits(H)]
            assert candidates==[H for H in subsets(p-1) if rp.legal(r,H)]
            A=rng.choice(candidates)
            B=rng.choice([H for H in candidates if len(H)==len(A)])
            H=rp.splice(r,A,B)
            assert hits(H)
            d=rng.randrange(p)
            sets=[set(rng.sample(range(1,p),d)) for _ in range(3)]
            sol=rp.optimum(r,sets,2*p)
            assert sol['exact'] and sol['turns']==2*(p+1+min(max(len(K|S) for S in sets) for K in candidates))
            n=rng.randrange(p+1,2*p+3)
            masks=[1<<i for i in range(n)]
            for _ in range(4*n):
                i,j=rng.sample(range(n),2)
                masks[i]^=masks[j]
            prefixes=[]
            for S in sets:
                P=rp.compile_path(n,masks[0],masks[1:p+1],r,sol['cuts'],S)
                verify(P)
                assert P['requests']==masks[1:p+1]+[masks[j] for j in sorted(S,reverse=True)]
                assert P['turns']<=sol['turns']
                prefixes.append(P['blocks'][:p])
            assert prefixes[0]==prefixes[1]==prefixes[2]
            count+=1
    counts['calendars']=count
    count=0
    for t in range(1,6):
        for a,b in combinations([''.join(w) for w in product('01',repeat=t)],2):
            R=[rp.binary(a),rp.binary(b)]
            H=rp.binary(rp.center(a,b))
            D=sum(x!=y for x,y in zip(a,b))
            sol=rp.optimum(rp.product_calendar([2]*t),R,2*t+2)
            assert sol['exact'] and sol['turns']==2*(3*t+2+(D+1)//2)
            assert max(len(H-S) for S in R)==(D+1)//2
            count+=1
    counts['two_words']=count
    for d in range(2,6):
        for t in range(1,6):
            R=[set(range(k,t*d+1,d)) for k in range(1,d+1)]
            sol=rp.optimum(rp.product_calendar([d]*t),R,t*d+2)
            assert sol['exact'] and sol['turns']==2*(t*d+2+2*t-t//d)
    counts['constant_letters']=20
    # Exhaust every nonempty subset of the eight signed clauses on three variables.
    clauses=list(product([-1,1],[-2,2],[-3,3]))
    hist={}
    for ix in subsets(8)[1:]:
        C=[clauses[i-1] for i in ix]
        R=[rp.clause_set(3,c) for c in C]
        def unsat(x,c):
            return sum(bool(x>>(abs(j)-1)&1)!=(j>0) for j in c)
        k=min(max(unsat(x,c) for c in C) for x in range(8))
        sol=rp.optimum(rp.product_calendar([2]*3),R,14)
        assert sol['turns']==22+2*k and sol['exact']
        hist[k]=hist.get(k,0)+1
    counts['three_variable_formulas']=hist
    cal,guards,demands=rp.guarded(3,clauses)
    full=set(range(1,19))
    omissions=[full-R for R in guards]
    assert all(len(M)==3 and len({(i-1)//2 for i in M})==3 for M in omissions)
    survivors=[]
    tried=0
    for positions in combinations(range(1,19),9):
        tried+=1
        K=set(positions)
        if any(M<=K for M in omissions):continue
        assert K==rp.binary(''.join(str(int(6*j+2 in K))*3 for j in range(3)))
        survivors.append(K)
    assert len(survivors)==8 and tried==48620
    for ix in subsets(8)[1:]:
        allowed=[K for K in survivors if all(len(K-demands[j-1])<=2 for j in ix)]
        assert len(allowed)==8-len(ix)
    assert rp.pivot_bound(cal,guards+demands)==76
    counts['guarded']=dict(guards=len(guards),tried=tried,survivors=len(survivors),menus=255)
    for t in range(1,9):
        choices=[{2*i+j+1 for i,j in enumerate(w)} for w in product((0,1),repeat=t)]
        for _ in range(100):
            d=rng.randrange(2*t+1)
            R=[set(rng.sample(range(1,2*t+1),d)) for _ in range(rng.randrange(1,9))]
            good=[H for H in choices if all(len(H-S)<=1 for S in R)]
            out=rp.one_extra(t,R)
            assert (out is None and not good) or (out is not None and set(out) in good)
    counts['implication_tests']=800
    plans=json.loads(Path('scale.json').read_text())
    for name,plan in plans.items():
        verify(plan)
        assert len(plan['reads'])==7
        assert plan['turns']==(18 if name.startswith('Hidden') else 16)
        # Remove the last pair, a genuine failure of restoration.
        last=plan['blocks'].pop()
        plan['turns']-=2
        plan['masks'].pop(-2)
        try:verify(plan)
        except AssertionError:pass
        else:raise AssertionError(name)
    counts['damaged_rejected']=len(plans)
    counts['arbitrary_prefixes']=projection_test()
    return counts

def projection_test():
    # Exact linear maps as full truth tables. Image size gives rank.
    def image(A,B):return {x^y for x,y in zip(A,B)}
    def add(U,V):return {x^y for x in U for y in V}
    def random_frame(n,i):
        base=[1<<i]
        span={0,base[0]}
        while len(base)<n:
            x=rng.randrange(1,1<<n)
            if x not in span:
                base.append(x)
                span=add(span,{0,x})
        return [sum(((x&a).bit_count()%2)<<j for j,a in enumerate(base)) for x in range(1<<n)]
    count=0
    for n in range(3,8):
        I=list(range(1<<n))
        for k in range(100):
            F=I
            U={0}
            G=set()
            pre=0
            for i in range(1,n):
                if rng.randrange(4)==0:
                    J=random_frame(n,i)
                else:
                    # Rank-one change. Choose a direction keeping the table injective.
                    u=rng.choice([x for x in I if F[x]&1 and x>>i&1])
                    J=[y^F[u] if (y^(x>>i))&1 else y for x,y in enumerate(F)]
                assert len(set(J))==1<<n
                V=image(F,J)
                pre+=len(V).bit_length()-2
                new=add(U,V)
                if i>1 and new!=U:G.add(i-1)
                F,U=J,new
            # Restrict M-I to the annihilator of the suffix differences.
            for R in subsets(n-2):
                values={F[x]^x for x in I if all(((x>>j)^x)&1==0 for j in R|{n-1})}
                assert len(G-R)<=pre+len(values).bit_length()-1
                count+=1
    return count

if __name__=='__main__':print(json.dumps(audit(),indent=2))
