"""Informed experiment. No access to b. Check minimal delay by brute force."""
from cold import *
def add(S,v):return S|{w^v for w in S}
def advance(M,h,z,i):return (h^M[i],z^1<<i) if h>>i&1 else (h,z)
def shortest(M,h,S):
    pred={i:None for i in range(len(M)) if h>>i&1}
    q=list(pred)
    for i in q:
        if 1<<i not in S:
            w=[]
            while i!=None:
                w.append(i);i=pred[i]
            return w[::-1]
        for j in range(len(M)):
            if bit(M,i,j) and j not in pred:q.append(j);pred[j]=i
    return []
def check(k,r,a,w,J):
    M=masked(k,r);h=a;z=0;S={0}
    R={j for i in range(k) if a>>i&1 for j in reach(M,i)}
    for t,i in enumerate(w,1):
        h,z=advance(M,h,z,i)
        if t in J:S=add(S,z)
    assert z in S
    d=len(R)-(len(S).bit_length()-1);trials=[]
    for _ in range(d):
        p=shortest(M,h,S)
        assert 0<len(p)<=len(R)
        # Independent check against every shorter continuation by state expansion.
        states={(h,z)}
        for t in range(len(p)):
            assert all(u in S for g,u in states)
            states={advance(M,g,u,i)for g,u in states for i in range(k)}
        assert any(u not in S for g,u in states)
        for i in p:h,z=advance(M,h,z,i)
        assert z not in S
        S=add(S,z);trials.append((p,z))
    assert not shortest(M,h,S) and S=={v for v in range(1<<k) if all(i in R or not(v>>i&1) for i in range(k))}
    return trials
count=0
for k in range(1,5):
    for r in range(1<<math.comb(k,2)):
        for a in range(1<<k):
            for d in [0]+READ[k]:
                check(k,r,a,T[k][:d],READ[k]);count+=1
print('informed completion tests',count)
plan59=check(6,5267,22,T[6][:258],READ[6])
assert plan59==[([3],16)]
print('informed repair after 59 samples, local actor and displacement',plan59)
