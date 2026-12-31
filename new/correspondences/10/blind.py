from itertools import combinations
from pathlib import Path
import json
from functools import lru_cache
A=range(16)
rows=[x for x in A if x.bit_count()==2]
cols=[x for x in A if x.bit_count()%2==0 and x]
def table(s,r):
    return sum(r<<(4*j) for j in range(4) if s>>j&1)
W=[(0,0,0)]+[(s,r,table(s,r)) for s in rows for r in cols]
def solve(full,zero):
    X=W if zero else W[1:]
    Q=[sum(1<<i for i,(_,_,x) in enumerate(X) if x>>j&1) for j in A]
    root=(1<<len(X))-1
    out={}
    for i,(s,r,x) in enumerate(X):
        k=(s,r) if full else r
        out[k]=out.get(k,0)|1<<i
    @lru_cache(None)
    def attempt(w,d):
        count=sum(bool(a&w) for a in out.values())
        if count<=1:return -1
        if count>1<<d:return None
        for j in sorted(A,key=lambda j:abs(2*(Q[j]&w).bit_count()-w.bit_count())):
            a=Q[j]&w
            if a and w!=a and attempt(w^a,d-1)!=None and attempt(a,d-1)!=None:return j
    for d in A:
        if attempt(root,d)!=None:break
    def works(z):
        mask=sum(1<<j for j in z);seen={}
        for s,r,x in X:
            y=(s if full else 0,r)
            if seen.setdefault(x&mask,y)!=y:return False
        return True
    for k in A:
        ans=next((z for z in combinations(A,k) if works(z)),None)
        if ans:break
    assert k==8 and d==7+int(zero)
    def tree(w,h):
        a=attempt(w,h)
        if a==-1:return {'result':next(k for k,v in out.items() if w&v)}
        return {'ask':a,'yes':tree(w&Q[a],h-1),'no':tree(w&~Q[a],h-1)}
    if full:
        T=tree(root,d)
        fname='with-zero.json' if zero else 'nonzero.json'
        data=json.dumps(T,separators=(',',':'))+'\n'
        if '--write' in __import__('sys').argv:Path(fname).write_text(data)
        assert Path(fname).read_text()==data
        for s,r,x in X:
            node=T
            while 'ask' in node:node=node['yes' if x>>node['ask']&1 else 'no']
            assert node['result']==(s,r)
    print('joint' ,full,'zero',zero,'depth',d,'fixed',k,ans,flush=True)
for full in [True,False]:
    for zero in [True,False]:solve(full,zero)
