"""Exact geometric and parity checks. All masks are binary."""
from ground import *
def bit(a):return sum(1<<U.index(x)for x in a)
def eliminate(r,p):
 for i in sorted(p,reverse=True):
    if r>>i&1:r^=p[i]
 return r
def cut(k,verbose=False):
 L=[[tuple(a)for a in v]for v in json.load(open("cuts.json"))[k]]
 part=[Ts[:10],Ts[10:]][k]
 p=upper(map(bit,part)); values=[]; bases=[]
 for a,b in L:
    assert not (set(a+b)&(ax.pencil(BB[0])|ax.pencil(BB[1])))
    assert b in g[a]
    t=min(paths[a].keys()&paths[b].keys())
    assert all(i not in dead for h in (a,b) for i,s in paths[h][t])
    bases.append(t)
    values.append([eliminate(bit(h),p)for h in (a,b)])
 support=sorted(set(i for r in values for v in r for i in bits(v)))
 rows=[[sum(1<<support.index(i)for i in bits(v))for v in r]for r in values]
 if verbose:print('cut',k,'pairs',len(L),'coordinates',len(support),'rank',rank(x for r in rows for x in r),'bases',bases)
 return L,bases,rows,support
if __name__=='__main__':
 for k in [0,1]:cut(k,True)
 print(ax.check_slide());ax.period()
 print(ax.exterior(ax.pencil(BB[0])|ax.pencil(BB[1]))[:4])
