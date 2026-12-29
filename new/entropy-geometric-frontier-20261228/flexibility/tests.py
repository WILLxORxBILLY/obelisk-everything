"""Minimum tests to force weights on one attainable support, exact arithmetic."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as F
import runpy
if not __debug__: raise RuntimeError('Enable assertions')
data=runpy.run_path(str(Path(__file__).resolve().parent/'build.py'))
globals().update({k:data[k] for k in ['dot','focus','star','pack','Y','diff']})
rows=sorted(focus)
def rank(vectors):
    basis={}
    for v in vectors:
        w=list(map(F,v))
        for i in range(len(w)):
            if not w[i]:continue
            if i not in basis:
                basis[i]=[z/w[i] for z in w]
                break
            w=[z-w[i]*q for z,q in zip(w,basis[i])]
    return len(basis)
def output(s,t,i,j):
    return star['reply'](pack(s,t),i,j)
def blocks(n):
    plane=[i for i in range(1,16) if not dot(n,i)]
    a,b=plane[:2]
    c=next(t for t in plane[2:] if t!=a^b)
    obs=[[output(s,t,i,j) for i,j in combinations([a,b,c],2)] for s,t in rows]
    return (a,b,c),[[int(r==list(w)) for r in obs] for w in product(range(2),repeat=3)]
B=[blocks(n) for n in range(1,16)]
for b,block in B:
    assert all(sum(w*focus[st] for w,st in zip(row,rows))==1 for row in block)
def sweep():
    for k in range(1,5):
        hist=Counter()
        ex=None
        for parts in combinations(B,k):
            r=rank(sum((block for _,block in parts),[]))
            hist[r]+=1
            if r==13 and ex is None:ex=[b for b,_ in parts]
        print(k,sorted(hist.items()),'first spanning',ex)
        if ex:return ex
if __name__=='__main__':
    print('All low tests incl. normalization',rank(sum((block for _,block in B),[])))
    print('Probe triples, counts by exact rank including normalization')
    sweep()
    A=[[1]*14]
    kept=[]
    for u,v in product(range(8),repeat=2):
        if dot(u,v):continue
        row=[(-1)**(dot(s,u)^dot(t,v)) for s,t in rows]
        if rank(A+[row])>len(A):
            kept.append((u,v))
            A.append(row)
    print('Scalar tests',kept)
    assert len(A)==13
    final=[(-1)**(dot(s,5)^dot(t,4)) for s,t in rows]
    assert rank(A+[final])==14
    print('Additional parity 5,4 rank',rank(A+[final]))
    for k in (0,1):
        assert sum((-1)**(dot(s,5)^dot(Y[s]^(k*diff(s)),4)) for s in range(8))==4*(-1)**k
    print('Four-probe parity means +1/2 and -1/2 on the two graphs')
