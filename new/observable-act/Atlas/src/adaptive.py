"""Exact fixed-order decision-tree minimax on complete words, multiple reads per stage."""
from check import *
from functools import lru_cache
import json
from pathlib import Path
def adaptive(menu,obj):
    cuts={}
    for t in range(1,10):
        for a,p in menu.items():
            m=sum(B(bank[h][t-1],p)<<i for i,h in enumerate(names))
            if m and m!=(1<<44)-1:cuts.setdefault((t,min(m,m^((1<<44)-1))),(m,a))
    tests=[(t,m,a) for (t,_),(m,a) in cuts.items()]
    first={t:next(k for k,v in enumerate(tests) if v[0]==t) for t,_,_ in tests}
    Y=sum(sign(h)<<i for i,h in enumerate(names))
    @lru_cache(None)
    def solve(X,start,d):
        if obj=='word' and X.bit_count()==1:return names[X.bit_length()-1]
        if obj=='sign' and ((X & Y)==0 or (X & ~Y)==0):return str(int(bool(X&Y)))
        if d==0 or (obj=='word' and X.bit_count()>2**d):return
        for j in range(start,len(tests)):
            t,m,a=tests[j]
            if not X&m or not X&~m:continue
            yes=solve(X&m,first[t],d-1)
            if yes is None:continue
            no=solve(X&~m,first[t],d-1)
            if no is not None:return [t,a,no,yes]
    for depth in range(10):
        tree=solve((1<<44)-1,0,depth)
        if tree is None:continue
        costs=[]
        for h in names:
            u=tree;c=0;last=0
            while isinstance(u,list):
                t,a,n,y=u;assert t>=last;last=t
                u=y if B(bank[h][t-1],menu[a]) else n
                c+=1
            assert u==(h if obj=='word' else str(sign(h)))
            costs.append(c)
        print(obj,len(menu),depth,Counter(costs))
        return dict(depth=depth,tree=tree,costs=costs)
if __name__=='__main__':
    out={name+' '+obj:adaptive(menu,obj) for obj in ['sign','word'] for name,menu in [('single',simple),('mixed',mixed)]}
    Path(__file__).resolve().parents[1].joinpath('evidence/adaptive.json').write_text(json.dumps(out))
