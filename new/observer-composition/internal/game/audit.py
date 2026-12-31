"""Independent audit of the first-role bound and every policy leaf.
The input policy table is the only import from the synthesis step.
"""
import json
from itertools import combinations
from pathlib import Path
from collections import Counter
here=Path(__file__).resolve().parent
policy=json.loads((here/'policy.json').read_text())
def inspect(n):
    V=range(1<<n);N=n*(n-1)//2
    A=[1<<i for i in range(n)]
    pairs=list(combinations(A,2))
    def lin(x,y):return (x&y).bit_count()&1
    def base(h,x):
        return sum(h>>j&1 for j,(i,k) in enumerate(pairs) if x&i and x&k)&1
    H=[]
    for h in range(1<<N):
        cols=[0]*n
        for i,(a,b) in enumerate(pairs):
            if h>>i&1:
                cols[a.bit_length()-1]^=b
                cols[b.bit_length()-1]^=a
        gen=[0]
        for c in cols:gen+=[x^c for x in gen]
        if len(set(gen))==1<<n:H.append(h)
    # Every alternating shift occurs as a difference of nonsingular laws.
    # Rank r alternating forms are GL-equivalent to adjacent pair blocks.
    for r in range(0,n+1,2):
        diff=sum(1<<pairs.index((a,a*2)) for a in A[:r:2])
        Hset=set(H)
        assert any((x^diff) in Hset for x in H)
    s=1<<(n//2);c=(1<<n)+s>>1
    fresh=(1<<(n-2))+s//2
    seen=set();stats=Counter();log=[]
    for h in H:
        vals=[base(h,x) for x in V]
        # The integer Hadamard spectrum gives the Gauss sign of each chart.
        G=[1-2*x for x in vals]
        for a in A:
            for i in V:
                if i&a:continue
                G[i],G[i+a]=G[i]+G[i+a],G[i]-G[i+a]
        assert set(G)=={-s,s}
        F=[j for j in V if G[j]==s]
        assert len(F)==c
        # Compute zero counts from a second transform of permitted offsets.
        R=[int(i in F) for i in V]
        for a in A:
            for i in V:
                if not i&a:R[i],R[i+a]=R[i]+R[i+a],R[i]-R[i+a]
        assert all((c+(1-2*vals[i])*R[i])==2*fresh for i in range(1,1<<n))
        for q in F:
            charges=[vals[x]^lin(q,x) for x in V]
            # Signed algorithm using authenticated roles alone. No polar hit flag.
            z={e:charges[e] for e in A}
            def ask(a,b):return charges[a^b]^z[a]^z[b]
            d={(a,b):ask(a,b) for a,b in combinations(A[:-1],2)}
            def p(a,b):return 0 if a==b else d[min(a,b),max(a,b)]
            # Odd restriction's radical. Use row recurrence on all subset sums.
            vec=[0]
            for a in A[:-1]:
                row=sum(b*p(a,b) for b in A[:-1])
                vec+=[k^row for k in vec]
            rad,=[i for i in range(1,len(vec)) if vec[i]==0]
            skip=rad&-rad
            missing=1
            for a in A[:-1]:
                if a!=skip:
                    d[a,A[-1]]=ask(a,A[-1])
                    if a&rad:missing^=d[a,A[-1]]
            assert len(z)+len(d)==n+N-1
            d[skip,A[-1]]=missing
            assert sum(1<<i for i,x in enumerate(pairs) if d[x])==h
            assert sum(x*z[x] for x in A)==q
            if n!=4:continue
            # Replay an exact finite policy on one true world. Check all rival worlds
            # after discarding every silent polar answer, ignoring order and timing.
            pc=0;polar=[];roles=[];steps=[]
            while pc!=-1:
                assert 0<=pc<len(policy) and len(steps)<11
                seen.add(pc)
                a,b,lo,hi=policy[pc]
                assert a in V and b in V and a!=0 and a!=b
                value=charges[a^b]^charges[a]^charges[b] if b else charges[a]
                steps.append([pc,a,b,value])
                if not b:roles.append((a,value))
                elif value:polar.append((a,b))
                pc=hi if value else lo
            assert len(polar)==4
            def matches(g):return all(base(g,x^y)^base(g,x)^base(g,y) for x,y in polar)
            assert [g for g in H if matches(g)]==[h]
            assert [u for u in F if all(vals[x]^lin(u,x)==y for x,y in roles)]==[q]
            stats[len(steps),len(roles)]+=1
            log.append([h,q,steps])
    if n==4:
        assert len(seen)==len(policy) and max(stats)[0]==11
        print('B positive certificate plus role evidence by (calls, roles)',sorted(stats.items()))
        (here/'traces.json').write_text(json.dumps(log,separators=(',',':'))+'\n')
    print('Rank',n,'laws',len(H),'charts per law',c,'first role zeros per law',fresh,
          'signed upper',n+N-1,'first-role lower',(2*len(H)*fresh-1).bit_length())
    assert (2*len(H)*fresh-1).bit_length()==n+N-1
    return len(H)*c

if __name__=='__main__':
    for n,m in ((4,280),(6,499968)):assert inspect(n)==m
