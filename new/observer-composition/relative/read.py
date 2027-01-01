from orbit import *
from itertools import combinations as comb
from functools import lru_cache
import json
def targets():
    d=explore();codes=list(d)+[bytes([pair(0,0,u,v)])for u,v in product([1,2,3],repeat=2)if u!=v]
    answers={tag:[] for tag in ['Y','K','overlap','ray','point','frame']}
    for s in codes:
        if s not in d:
            for k in answers:answers[k].append(None)
            continue
        w,m=d[s];v=m[:,0];a,b,x,y=tuple(v)
        dy=H*Z+Z*H.T
        answers['Y'].append(int((v.T*dy*v)[0]))
        answers['K'].append((int(2*a),int(x+y)))
        answers['overlap'].append(int(4*a*a+2*(x+y)**2))
        answers['ray'].append(tuple(int(4*j)for j in m*Z*m.T))
        answers['point'].append(cut(s))
        answers['frame'].append(s[0])
    return d,codes,answers
def columns(codes,bank):
    out={}
    for i,j in comb(range(8),2):
        col=tuple(B(decode(s,bank)[i],decode(s,bank)[j])for s in codes)
        if len(set(col))>1:out[str(i)+str(j)]=col
    return out
def plans(cols,labels):
    n=len(labels);masks={k:sum(b<<i for i,b in enumerate(v[:n]))for k,v in cols.items()}
    full=(1<<n)-1
    rows=[sum((b==a)<<j for j,b in enumerate(labels)) for a in labels]
    @lru_cache(None)
    def cost(pop):
        if not pop:return 0
        i=(pop&-pop).bit_length()-1
        if not pop&~rows[i]:return 0
        return min([1+max(cost(pop&m),cost(pop&~m))for m in masks.values() if pop&m and pop&~m]or[99])
    opt=cost(full)
    def tree(pop):
        if not cost(pop):return [labels[(pop&-pop).bit_length()-1]]
        for k,m in masks.items():
            if pop&m and pop&~m and cost(pop)==1+max(cost(pop&m),cost(pop&~m)):return [k,tree(pop&~m),tree(pop&m)]
    gaps=[(a,b)for a,b in comb(range(n),2)if labels[a]!=labels[b]]
    def mask(k):return sum((cols[k][i]!=cols[k][j])<<l for l,(i,j) in enumerate(gaps))
    distinguishes={k:mask(k)for k in cols}
    import operator, functools
    fixed=next(c for ct in range(10)for c in comb(cols,ct) if functools.reduce(operator.or_,map(distinguishes.get,c),0)==(1<<len(gaps))-1)
    return dict(fixed=fixed,adaptive=opt,tree=tree(full))
def analyzers():
 d,codes,ans=targets()
 data={}
 for b,bank in banks.items():
    cols=columns(codes,bank)
    print(b,list(cols))
    for n in (48,54):
        for tag,v in ans.items():
            z=plans(cols,v[:n]);data[b+str(n)+tag]=z
            print(b,n,tag,' '.join(z['fixed']),z['adaptive'])
 return data
if __name__=='__main__':analyzers()
