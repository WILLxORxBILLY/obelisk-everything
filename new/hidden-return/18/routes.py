"""A second inverse contract. Recover the exact streamed route inputs as well."""
from bank import banks,pulse,origin,first,tags,dot,B,add,save
from collections import defaultdict
from fractions import Fraction as F
from math import prod
Z=tuple(origin+[origin[0]])
M=[10-sum(dot(e,h) for h in first+[1]) for e in tags]
peak=prod(M)
def visit(a,x,j):
    if j==9 or not B(a,x[j]):return x
    return x[:j]+(x[j]^a,)+x[j+1:]
def rank_cases(d,W):
    P=[pulse(x,i) for i,x in enumerate(W)]
    null=[u for u in range(1,256) if not add(v for i,v in enumerate(P) if u>>i&1)]
    hist=[{Z:1}]
    for i,a in enumerate(P):
        D=defaultdict(int)
        for x,c in hist[-1].items():
            same=1
            for j in range(9):
                y=visit(a,x,j)
                if x==y:same+=1
                else:D[y]+=c
            D[x]+=same*c
        assert sum(D.values())==10**(i+1)
        assert max(D.values())==D[Z]==prod(M[:i+1])
        hist.append(dict(D))
    # Reverse interval decoder for every WRITE landing at the blank, plus
    # all honest prefixes and all ten single-symbol variations of each lane.
    def step(i,x,h,j):
        y=visit(P[i],x,j)
        start=sum(hist[i].get(visit(P[i],y,k),0) for k in range(j))
        assert 0<=h<hist[i][x] and start+h<hist[i+1][y]
        return y,start+h
    def pop(i,y,h):
        for j in range(10):
            x=visit(P[i],y,j)
            n=hist[i].get(x,0)
            if h<n:return x,h,j
            h-=n
        raise ValueError
    trials={tuple(range(i)) for i in range(1,9)}
    trials.update([tuple([i]*8) for i in range(10)])
    trials.update(tuple(j if k==i else k for k in range(8)) for i in range(8) for j in range(10))
    for i in range(8):
        x=Z
        for k in range(i):x=visit(P[k],x,k)
        for y in [Z,visit(P[i],x,i)]:
            h=0
            for j in range(10):
                z=visit(P[i],y,j)
                n=hist[i].get(z,0)
                if n:
                    for u in [0,n-1]:
                        assert step(i,z,u,j)==(y,h+u) and pop(i,y,h+u)==(z,u,j)
                    h+=n
            assert h==hist[i+1][y]
    examples=[]
    select=[tuple(range(8)),(9,)*8,(1,1,2,3,4,5,6,7),(8,1,2,3,4,5,6,7)]
    for w in sorted(trials):
        seq=[(Z,0)]
        for i,j in enumerate(w):seq.append(step(i,*seq[-1],j))
        if w in select:examples.append(dict(offers=w,states=seq))
        for i in reversed(range(len(w))):
            p,h,j=pop(i,*seq[i+1])
            assert j==w[i] and (p,h)==seq[i]
    return dict(null=null,width=[len(x) for x in hist],peak=[max(x.values()) for x in hist],
                trials=len(trials),examples=examples)
if __name__=='__main__':
    ratios=[prod([F(v+1,v) for v in M[i+1:]],start=F(1,m)) for i,m in enumerate(M)]
    assert max(ratios)<1 and peak==1088640
    W=banks()
    rows={d:rank_cases(d,W[d]) for d in sorted(W)}
    assert {d for d,x in rows.items() if x['null']}=={8,2,455,729}
    leak=[dict(p=p,q=q,numerator=232*q+200*p,denominator=2704*q) for q in [20] for p in range(q+1)]
    save('routes',dict(silent=M,ratios=list(map(str,ratios)),rows=rows,leak=leak))
    print('All 52 bank fibers counted through 10^8 offers each. Peak',peak,'at blank for every bank')
    print('Four dependent banks.',sum(x['trials'] for x in rows.values()),'exact chronological encoder and decoder tests')
