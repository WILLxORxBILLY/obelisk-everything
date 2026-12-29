"""All successive positive exterior contacts from one pair, through dimension six.
Count labelled paths by comparing each offered partner against every
current member. The recursion uses no rank or radical test for admission.
"""
import json
from collections import Counter
from functools import cache
from math import comb

def run(n):
    V=frozenset(range(1<<n))
    B=[[( ((x & 0x5555)<<1 | (x & 0xaaaa)>>1) & y).bit_count()%2 for y in range(1<<n)] for x in range(1<<n)]
    steps=0
    @cache
    def info(S):
        sig={y:tuple(B[u][y] for u in sorted(S)) for y in V}
        inside={sig[y] for y in S}
        # A false negative on a genuine outside partner is possible exactly
        # when the signature is shared by some inside alternative.
        R=frozenset(y for y in S if not any(sig[y]))
        return {y:'H' if sig[y] in inside else 'D' for y in V-S}, R
    @cache
    def paths(S,x):
        nonlocal steps
        if S==V:return Counter({'':1})
        moves,R=info(S)
        result=Counter()
        for y,status in moves.items():
            if not B[x][y]:continue
            steps+=1
            enlarged=S.union(t^y for t in S)
            z=x^y
            assert z in enlarged and B[x][z] and B[y][z]
            _,newR=info(enlarged)
            assert len(newR)*(2 if status=='D' else 1)==len(R)*(2 if status=='H' else 1)
            for suffix,m in paths(enlarged,z).items():
                result[status+suffix]+=m
        return result
    S=frozenset(range(4))
    actual=paths(S,3)
    def predicted(r,h):
        if r==h==0:yield ''
        if h:
            for w in predicted(r+1,h-1):yield 'H'+w
        if r:
            for w in predicted(r-1,h):yield 'D'+w
    m=(n-2)//2
    assert set(actual)==set(predicted(0,m))
    assert len(actual)==comb(2*m,m)//(m+1)
    # Compare direct enumeration to the number of labels at each rank.
    for w,total in actual.items():
        s,r,count=2,0,1
        for j in w:
            H=(1<<(n-r-1))-(1<<(s-1))
            D=(1<<(n-1))-(1<<(n-r-1))
            count*=H if j=='H' else D
            r+=1 if j=='H' else -1
            s+=1
        assert count==total and r==0
    out=dict(n=n,initial_target='a+b',contacts_examined=steps,visited_pairs=paths.cache_info().currsize,
             distinct_patterns=len(actual),paths=dict(sorted(actual.items())),labelled_total=sum(actual.values()))
    if n==6:
        experiments=[]
        for word in [(6,18,8,32),(6,8,18,32)]:
            S=frozenset(range(4)); x=3
            roles='';targets=[x];rad=[0]
            for y in word:
                assert y not in S and B[x][y]
                roles+=info(S)[0][y]
                S=S.union(t^y for t in S)
                x^=y
                targets.append(x)
                rad.append(len(info(S)[1]).bit_length()-1)
            experiments.append(dict(actors=word,targets=targets,radical_dimensions=rad,pattern=roles))
        assert {z['pattern'] for z in experiments}==set(actual)
        assert len({z['targets'][-1] for z in experiments})==1
        out['examples']=experiments
    return out

if __name__=='__main__':
    assert __debug__
    print(json.dumps(dict(status='PASS',encoding='a,b,c,d,e,f have bits 1,2,4,8,16,32. H = hidden. D = detected.',
                          results=[run(n) for n in [2,4,6]]),indent=2))
