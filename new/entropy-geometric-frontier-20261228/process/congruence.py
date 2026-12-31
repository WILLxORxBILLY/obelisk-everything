"""Least equivalence containing a collision under promised fusion and projected calibration."""
import json
from pathlib import Path
d=json.loads(Path('../marked/data.json').read_text())
def linear(A,x):
    y=0
    for i,v in enumerate(A):
        if x>>i&1:y^=v
    return y
def h(x):return (x&51).bit_count()&1
D=[linear(d['D'],x)for x in range(64)]
S=range(1,64)
pairs=[(x,y)for x in S for y in range(1,x) if (linear(d['B'],x)&y).bit_count()%2]
def close(i,j,cal=True):
    c=list(range(64))
    def merge(x,y):
        a,b=sorted([c[x],c[y]])
        if a!=b:
            for k,t in enumerate(c):
                if t==b:c[k]=a
    merge(i,j)
    while True:
        old=c[:]
        if cal:
            for x in S:merge(D[x],D[c[x]])
        r={}
        for x,y in pairs:
            key=tuple(sorted((c[x],c[y])))
            merge(r.setdefault(key,x^y),x^y)
        if len(set(c[1:]))==1 or old==c:return c
if __name__=='__main__':
    from collections import Counter
    for t in (True,False):
        K=Counter(len(set(close(i,j,t)[1:]))for i in S for j in S if h(i)<h(j))
        print(t,K)
        assert K==({1:992} if t else {47:512,48:480})
