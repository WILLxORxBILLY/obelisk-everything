"""Rational generator of the word constraints. Letters are characters in written order."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
import json
I={'':Q(1)}
def add(*terms):
    y=defaultdict(Q)
    for p in terms:
        for w,v in p.items():y[w]+=v
    return {w:v for w,v in y.items() if v}
def mul(p,a):
    return {w:v*a for w,v in p.items()}
def free(w):
    z=[]
    for c in w:
        if z and z[-1]==c:z.pop()
        else:z.append(c)
    return ''.join(z)
def times(*terms):
    x=I
    for p in terms:
        y=defaultdict(Q)
        for u,c in x.items():
            for v,d in p.items():y[free(u+v)]+=c*d
        x={w:v for w,v in y.items()if v}
    return x
def equations(questions,losses):
    N=sum(map(len,questions))
    assert sorted(i for x in questions for i in x)==list(range(1,N+1))
    m=2*N+1
    A={'':Q(1,2),'2020':Q(-1,4),'0202':Q(-1,4)}
    F={}
    for i in range(1,N+1):
        w='01'*i+'20'+'10'*i
        F[i]={'':Q(1,2),free(w):Q(1,4),free(w[::-1]):Q(1,4)}
    terms=[('mass',times(A,A),Q(1,m))]
    for j,x in enumerate(questions):
        L=add(mul(I,-1),*(F[i]for i in x))
        terms.append(('sum'+str(j),times(A,L,L,A),Q(0)))
    for i,j in losses:terms.append((f'loss{i}.{j}',times(A,F[i],A,F[j]),Q(0)))
    S={'','0','1','2','0'*max(16,m)}
    for _,P,_ in terms:S.update(P)
    W=sorted({w[:j]for w in S for j in range(len(w)+1)},key=lambda w:(len(w),w))
    return m,A,F,terms,W
def specimen():
    questions=[[1,2],[3,4],[5,6]]
    losses=[(i,j)for x in questions for i,j in product(x,repeat=2)if i!=j]+[(1,3),(3,1),(2,4),(4,2)]
    return equations(questions,losses)
def manifest():
    m,A,F,terms,W=specimen()
    ix={w:i for i,w in enumerate(W)}
    d=len(W)
    E=[(ix[w[:-1]],int(w[-1]),ix[w]) for w in W[1:]]
    def form(p):return [[ix[w],str(p[w])] for w in sorted(p)]
    return dict(m=m,d=d,edges=E,paths=W,equations=[[k,form(p),str(t)]for k,p,t in terms],
                c0=str(Q(100*d-101,100*d-99)),c1=str(Q(20,100*d-99)))
if __name__=='__main__':print(json.dumps(manifest(),sort_keys=True))
