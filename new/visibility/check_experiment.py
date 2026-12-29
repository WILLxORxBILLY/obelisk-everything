"""Exercise the adaptive construction on all inputs and every useful budget."""
from audit import all_tables
from itertools import product
from experiment import Experiment, total, cap
import json, random
from collections import Counter

def check(D,A,G,H):
    e=Experiment(D,A,G,H)
    c,b,k=e.c,e.b,e.k
    N=e.plan.summary()['N']
    states=range(1<<len(D))
    d=b+k-c
    counts['systems']+=1
    counts['no_initial_information']+=int(c==0)
    counts['requires_production_to_light']+=int(b>c)
    counts['both_hidden_and_requires_production_to_light']+=int(b>c and k>0)
    curve=[]
    for r in range(1,max(1,d)+1):
        records={}
        worst=0
        for x in states:
            loss=set()
            t=e.tape(x,r,loss)
            worst=max(worst,len(loss))
            z=e.plan.record(x)
            assert records.setdefault(z,t)==t

            counts['input_runs']+=1
        assert len(records)==N
        if b>0 and r>=d:assert worst==d,(c,b,k,r,worst)
        # This global policy can spend copies to learn the lit signature.
        # Only the global count is asserted, not fibre optimality.
        m=len(set(records.values()))
        assert m==total(c,b,k,r),(D,A,G,H,c,b,k,r,m,total(c,b,k,r))
        assert (m==N)==(r>=d or N==1)
        curve.append(m)
        counts['budget_checks']+=1
    return dict(c=c,b=b,k=k,N=N,maximum_tapes=curve)

if __name__=='__main__':
    assert __debug__
    counts=Counter()
    for n in range(1,4):
        for D in all_tables(n-1):
            for cfg in product(range(4),repeat=n):
                A=[1<<i for i,c in enumerate(cfg) if c&1]
                G=[1<<i for i,c in enumerate(cfg) if c&2]
                for h in range(1<<n):
                    H=[1<<i for i in range(n) if h>>i&1]
                    check(D,A,G,H)
    small=counts['systems']
    rng=random.Random(3837)
    for _ in range(900):
        n=rng.randint(2,6)
        D=[0]*n
        for i in range(n):
            for j in range(i):
                if rng.random()<0.32:
                    D[i]|=1<<j
                    D[j]|=1<<i
        A,G,H=([rng.randrange(1<<n) for _ in range(rng.randint(0,m))] for m in [5,5,3])
        check(D,A,G,H)
    # Two orthogonal blocks. Include random dependent actors inside each.
    for _ in range(200):
        n=rng.choice([5,6,7])
        m=rng.randint(2,n-2)
        D=[0]*n
        for i in range(n):
            for j in range(i):
                if (i<m)==(j<m) and (i==j+1 or rng.random()<0.4):
                    D[i]|=1<<j
                    D[j]|=1<<i
        A=[1<<i for i in range(2,n)]
        G=[2,1<<m,rng.randrange(1,1<<(n-m))<<m]
        if rng.randrange(2):G.append(rng.randrange(1,1<<m))
        check(D,A,G,[1])
    # Long chain of productions, disconnected additional pairs, dependent rows.
    D=[2,5,10,4,32,16,128,64]
    chain=check(D,[4,32,128],[2,8,16,64],[1])
    same=[check([6,1,9,4],A,[2,4],[1]) for A in [[],[2,4]]]
    island=check([2,1,8,4,32,16],[1,2,4,8,16,32],[4,16],[1])
    print(json.dumps(dict(status="PASS",exhaustive=small,random=900,block_samples=200,seed=3837,
        counts=counts,chain=chain,same_state=same,three_pairs=island,
        live_fibre_example=[cap(4,r) for r in range(1,5)]),indent=2))
