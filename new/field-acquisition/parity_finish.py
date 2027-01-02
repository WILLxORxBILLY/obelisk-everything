"""A causal wide finish. 'Odd' means value one under the online functional."""
from continuous import *
from random import Random
from collections import Counter
import json

def finish(F,b,old,batches,due):
    n=len(F)
    assert len(batches)==len(due)>0
    label=row(b,F)
    R=basis([b,label]+old)
    initial=len(R)
    assert rank(R+list(plus(F,eye(n))))==initial
    delta=rank(plus(F,eye(n)))
    T=[];even=[];pivots=[];ops=[];frames=[]
    for i,(batch,target) in enumerate(zip(batches,due)):
        R=basis(R+list(batch))
        if not i:assert len(R)>initial
        assert target and label!=target and rank(R+[target])==len(R)
        color=solve(R,[1]*len(R))
        if not i or (not any(dot(target,x) for x in T) and dot(target,color)):
            T.append(color)
            pivots.append(i)
        if not any(dot(target,x) for x in T):
            T.append(solve([target],[1]))
            even.append(target)
        a=next(x for x in T if dot(label,x))
        c=next(x for x in T if dot(target,x))
        w=a if dot(target,a) else c if dot(label,c) else a^c
        d=target^label
        u=row(d,inverse(F))
        v=col(F,w)
        assert dot(b,v)==1 and dot(u,v)==0
        F=plus(F,outer(v,d,n))
        assert row(b,F)==target and rank(F)==n
        label=target
        ops.append([(u,v)]);frames.append(F)
    assert rank(even)==len(even) and len(pivots)<=len(R)-initial
    terminal=rank(plus(F,eye(n)))
    assert terminal<=delta+len(pivots)+len(even)
    return pivots,even,terminal,ops,F

def test():
    from check_continuous import verify
    rng=Random(981123)
    hist=Counter()
    for k in range(1,7):
        n=4*k+1
        axes=list(eye(n))
        old=[1]+[1^a for a in axes[1:k+1]]
        for mode in ('external','general'):
            for j in range(150):
                F=list(eye(n))
                if mode=='general' and j%2:F[0]^=2
                F=tuple(F)
                labels=[row(1,F)]
                for t in range(3*k):
                    hi=min(2*k,k+1+t)
                    y=1+2*rng.randrange(1<<hi) if mode=='external' else rng.randint(1,(2<<hi)-1)
                    if y==labels[-1] or (t==0 and y<(2<<k)) or (t==3*k-1 and y==1):
                        y=1^(1<<hi) if labels[-1]!=1^(1<<hi) else 3
                    labels.append(y)
                assert labels[1]>=(2<<k)
                batches=[[] for _ in labels[1:]]
                for t,x in enumerate(labels[1:]):batches[rng.randint(0,t)].append(x)
                P,E,h,ops,G=finish(F,1,old,batches,labels[1:])
                verify(dict(n=n,initial=F,sensor=1,blocks=ops,masks=labels,cleanup=factor(G,eye(n))))
                hist[mode]+=1
                if mode=='external':assert not E and h<=k
                else:
                    hist['even_pivots']+=len(E)
                    hist['odd_pivots']+=len(P)
                for i,jj in zip(P,P[1:]):
                    known=old+sum(batches[:i+1],[])
                    assert rank(known+[labels[jj+1]])>rank(known)
    return hist

if __name__=='__main__':print(json.dumps(test(),indent=2))
