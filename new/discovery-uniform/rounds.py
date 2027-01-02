from functools import lru_cache
from fold import *
from history import dump
import json
A=json.load(open('encoder/one.json'))['keys']
Q=json.load(open('access/adaptive.json'))['options']
cols=[sum(parity(x&m)<<i for i,x in enumerate(A)) for q,m in Q]
root=(1<<len(A))-1
def trial(size,r):
    @lru_cache(None)
    def solve(S,h,l):
        if S.bit_count()<=1:return ()
        if not l or S.bit_count()>1<<h:return None
        for k in range(h,0 if l>1 else h-1,-1):
            u=1<<(h-k)
            for I in itertools.combinations(range(size),k):
                B=[S]
                for i in I:
                    B=[z for b in B for z in (b&cols[i],b&~cols[i]) if z]
                if max(b.bit_count() for b in B)>u:continue
                if all(solve(b,h-k,l-1)!=None for b in B):return I
        return None
    p=solve(root,8,r)
    cert={}
    if p:
        def emit(S,h,l):
            I=solve(S,h,l);cert[str(S)]=I
            if not I:return
            groups={}
            for j,x in enumerate(A):
                if S>>j&1:
                    t=at([Q[i][1] for i in I],x);groups[t]=groups.get(t,0)|(1<<j)
            for s in groups.values():emit(s,h-len(I),l-1)
        emit(root,8,r)
        for x in A:
            s=root;cost=depth=0
            while s.bit_count()>1:
                I=cert[str(s)];cost+=len(I);depth+=1
                assert I
                for i in I:s &= cols[i] if parity(x&Q[i][1]) else ~cols[i]
            assert A[s.bit_length()-1]==x and depth<=r and cost<=8
    print(size,r,p,solve.cache_info(),flush=True)
    return dict(size=size,rounds=r,root=p,witness=cert,states=solve.cache_info().currsize)
out=[]
for size in (13,14,15):
    for r in range(2,9):
        out.append(trial(size,r))
        if out[-1]['root']:break
dump('rounds.json',out)
