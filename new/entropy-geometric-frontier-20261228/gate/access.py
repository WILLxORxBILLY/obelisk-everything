"""Optimal chronological acquisition on a fixed known bank."""
import json
from pathlib import Path
from collections import Counter
from functools import cache
from itertools import combinations
assert __debug__
raw=json.load(open('routes.json'))
W=raw['words']
def solve(T,menu,history,unit):
    n=len(T)
    N=(1<<n)-1
    neg=sum(r['z']<<i for i,r in enumerate(T))
    def goal(s):
        return s.bit_count()<=1 if history else s&neg==0 or s&neg==s
    cols={}
    for k in range(1,8):
        if unit=='cut':
            vals=sorted(set(r['v'][k] for r in T))
            tests=[(0,[r['v'][k] for r in T])]
        else:tests=[(m,[(r['v'][k]&m).bit_count()%2 for r in T]) for m in menu]
        for m,v in tests:
            part=tuple(sorted(sum(1<<i for i,a in enumerate(v) if a==b) for b in set(v)))
            if len(part)>1:cols[k,m]=part
    @cache
    def adaptive(s,earliest):
        if goal(s):return (0,None)
        best=(99,None)
        seen=set()
        for (k,m),blocks in cols.items():
            if k<earliest:continue
            sub=tuple(sorted([b&s for b in blocks if b&s],key=lambda z:-z.bit_count()))
            if len(sub)<2 or sub in seen:continue
            seen.add(sub)
            c=1
            for u in sub:
                c=max(c,adaptive(u,k)[0]+1)
                if c>=best[0]:break
            if c<best[0]:best=(c,(k,m))
        return best
    def tree(s,k):
        d,t=adaptive(s,k)
        if d==0:return (s&-s).bit_length()-1
        return [t,[[str(s&b),tree(s&b,t[0])]for b in cols[t] if b&s]]
    opt=adaptive(N,1)[0]
    strategy=tree(N,1)
    # A fixed panel has to cover every opposite pair. Remove equal and dominated tests.
    diffs=set()
    tests=list(cols)
    for i,j in combinations(range(n),2):
        if not history and ((neg>>i^neg>>j)&1)==0:continue
        diffs.add(sum(1<<t for t,k in enumerate(tests) if all((b>>i&b>>j&1)==0 for b in cols[k])))
    assert 0 not in diffs
    small=[]
    for d in sorted(diffs,key=lambda d:(d.bit_count(),d)):
        if all(d&u!=u for u in small):small.append(d)
    @cache
    def cover(active):
        if not active:return ()
        choices=small[(active&-active).bit_length()-1]
        ans=None
        while choices:
            b=choices&-choices;choices-=b
            r=(b.bit_length()-1,)+cover(active&~covering[b.bit_length()-1])
            if ans is None or len(r)<len(ans):ans=r
        return ans
    covering=[sum(1<<i for i,d in enumerate(small) if d>>j&1) for j in range(len(cols))]
    p=[tests[i] for i in cover((1<<len(small))-1)]
    assert len(p)>=opt
    def follow(s,k,t):
        if type(t)==int:
            assert goal(s) and (s>>t)&1
            return 0
        (j,m),sub=t
        assert j>=k and {int(v) for v,_ in sub}=={b&s for b in cols[j,m] if b&s}
        return 1+max(follow(int(v),j,q) for v,q in sub)
    assert follow(N,1,strategy)==opt
    return dict(cost=[opt,len(p)],fixed=p,tree=strategy)
menus=Counter(tuple(t['menu']) for t in raw['layouts'][:270])
out={}
for name,T in [('broad',W),('distinct',[t for t in W if len(set(t['w'][:4]))==4])]:
    r={}
    for m in [(),*sorted(menus),tuple(range(1,8))]:
        a,b=[solve(T,m,i,'bit' if m else 'cut') for i in (False,True)]
        print(name,''.join(map(str,m)) or 'whole',menus[m],a['cost'],b['cost'],a['fixed'],b['fixed'],flush=True)
        r[''.join(map(str,m)) or 'whole']=dict(sign=a,word=b)
    out[name]=r
Path('access.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
