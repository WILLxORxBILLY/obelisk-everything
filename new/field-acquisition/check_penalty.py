"""Independent controller and exhaustive local checks. Run after penalty_native.py."""
from random import Random
from itertools import permutations,product
from collections import Counter
import json
from pathlib import Path
import penalty as p
import hidden,residual
from check_order import verify,turn
from check_pattern import independent,xor_rows,span
rng=Random(7331)

def arbitrary(n,b):
    bank={}
    def choice(H):
        if H not in bank:
            assert b==1
            out=[H[-1][0]]
            while len(out)<n:
                x=rng.randrange(1,1<<n)
                if independent(out+[x]):out.append(x)
            bank[H]=tuple(out)
        return bank[H]
    return choice

def check_game():
    cases=[]
    for k in (1,2):
        W,cal=p.paired(k)
        fixed=[W[0],W[len(W)//2]]
        for n in range(k+2,2*k+4):
            z=residual.solve_menu(n,W,cal)
            assert z['turns']==p.price(k,1,n)
            if k==1:assert hidden.price(n,W,cal)['turns']==z['turns']
            cases.append([k,n,len(W),z['turns'],residual.solve_menu(n,fixed,cal)['turns']])
    return cases

def all_local():
    # b=1, u=2, y=4. In three dimensions bF=b, yF=y, so precisely
    # four invertible starting frames are possible. Enumerate every frame
    # after each required rank-one movement using rows, without peel().
    def after(F,a):
        diff=F[0]^a
        for i,j in product((0,1),repeat=2):
            G=(a,F[1]^diff*i,F[2]^diff*j)
            if independent(G):yield G
    def suffix(S,word):
        for a in word:S=[G for F in S for G in after(F,a)]
        return S
    pairs=0
    prefixes=0
    failures=Counter()
    for a in (2,3,6,7):
        for F in suffix([(1,a,4)],[4,3]):
            prefixes+=1
            A=suffix([F],[1,4,1])
            B=suffix([F],[6,5,1])
            for L,R in product(A,B):
                okA=L[2] not in (4,5)
                okB=R[2] not in (4,5)
                assert okA or okB
                pairs+=1
                failures['both' if okA and okB else 'A only' if okA else 'B only']+=1
    return dict(prefixes=prefixes,branches=pairs,separating=failures)

def many():
    # Compare the black-box lower strategy to unstructured, costly controllers.
    tests=0
    vectors=0
    splits=Counter()
    for k in range(1,6):
        for t in range(1,k+1):
            U=[2<<j for j in range(k)]
            for width in range(2*k+2,2*k+3+t):
                cert=p.adversary(width,1,U,t,arbitrary(width,1))
                R=[]
                earlier=[]
                for a in cert['rounds']:
                    assert independent(a['images'])
                    assert a['images'][:-1]==earlier
                    assert all(bin(x&a['y']).count('1')%2==0 for x in earlier)
                    assert bin(a['images'][-1]&a['y']).count('1')%2
                    earlier=a['images']
                    vectors+=len(earlier)
                    splits[a['choice']]+=1
                    R.append((a['U'],a['y'],a['choice']))
                ans=p.witness(width,1,R,cert['finish'][0],cert['finish'])
                verify(ans)
                assert cert['original']>=cert['normalized']>=p.price(k,t,width)>=ans['turns']
                assert len(ans['reads'])==cert['observations']==t*(3*k+4)+1
                tests+=1
    return dict(controllers=tests,frozen_vectors=vectors,choices=splits)

def realizations():
    count=0
    payments=Counter()
    for k in range(1,10):
        # Exercise all q including the all-zero miss, in the same public coordinates.
        U=[2<<j for j in range(k)]
        n=2*k+2
        for q in range(1<<k):
            y=(q if q else 1<<k)<<(k+1)
            A,B=[p.witness(n,1,[(U,y,choice)],2) for choice in 'AB']
            verify(A);verify(B)
            assert A['blocks'][:2*k+2+(not q)]==B['blocks'][:2*k+2+(not q)]
            assert A['turns']==B['turns']==2*(3*k+6+int(q==0))
            payments[int(q==0)]+=2
            count+=2
    for t in range(1,8):
        for n in range(2*t+1,3*t+3):
            X=list(p.eye(n))
            for _ in range(n*5):
                i,j=rng.sample(range(n),2)
                X[i]^=X[j]
            rows=[(X[1:t+1],X[t+1+i],rng.choice('AB')) for i in range(t)]
            z=p.witness(n,X[0],rows,X[1])
            assert z['turns']<=p.price(t,t,n)
            verify(z)
    return dict(one_round_words=count,paid=payments)

def controls():
    data=json.loads(Path('penalty.json').read_text())
    for z in data.values():verify(z)
    z=data['TwoMisses']
    histogram=[]
    for omit in [[],[4],[15],[4,15]]:
        states=[s<<7 for s in range(128)]
        for i,[(u,v)] in enumerate(z['blocks']):
            if i not in omit:states=[turn(u|(v<<7),turn(u,x,7),7) for x in states]
        histogram.append(sum(x!=s<<7 for s,x in enumerate(states)))
    assert histogram[:3]==[0,64,64]
    # Test a full-rank unobserved shear. The only escaping evaluation is b.
    assert p.target(4,[1,2],(0,0,1,2),1)[1]==1
    return histogram

if __name__=='__main__':
    print(json.dumps(dict(local=all_local(),menus=check_game(),random=many(),physical=realizations(),
                          omissions=controls()),indent=2,sort_keys=True))
