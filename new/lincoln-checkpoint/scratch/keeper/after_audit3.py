# My own recheck of the audit's counterexamples to K3, from the definitions. One pair, every word squares to -1. Both orders of a pair are kept apart.
from collections import Counter
S={(1,2):0,(2,1):1,(2,3):0,(3,2):1,(3,1):0,(1,3):1}           # sign of the product of two different meanings (is=1, isnt=2, both=3)
class It:
    n=0
    def __init__(s,m,g,lab): s.m,s.g,s.lab=m,g,lab; s.id=It.n; It.n+=1
def run(start,rounds,keep):
    X=[It(m,g,l) for m,g,l in start]; done=set(); hist=[list(X)]
    for _ in range(rounds):
        new=[]
        for a in X:
            for x in X:
                if a.m!=x.m and (a.id,x.id) not in done:
                    done.add((a.id,x.id)); new.append(It(a.m^x.m,(a.g+x.g+S[(a.m,x.m)])%2,keep(a,x)))
        X=X+new; hist.append(list(X))
    return hist
def tot(X,l): 
    t=Counter()
    for i in X:
        if i.lab==l: t[i.m]+=-1 if i.g else 1
    return tuple(t[k] for k in (1,2,3))
target=lambda a,x:x.lab
older=lambda a,x:(a if a.id<x.id else x).lab                   # the same one of the two keeps both orders
st=[((u,s,0),(v,t,1)) for u in (1,2,3) for v in (1,2,3) if u!=v for s in (0,1) for t in (0,1)]
mv=lambda k:sum(any(tot(h,0)!=tot(H[0],0) for h in H) for H in (run(list(s),2,k) for s in st))
print('target keeps: a part moves in',mv(target),'of',len(st),'starts | the same one keeps both orders: moves in',mv(older))
H=run([(1,0,0),(2,0,1),(2,1,2)],2,target); print('start is, isnt, minus isnt; part "is" by round:',[tot(h,0) for h in H])
print('items per round:',[len(h) for h in run([(1,0,0),(2,0,1)],3,target)])
