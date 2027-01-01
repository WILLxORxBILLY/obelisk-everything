"""Finite comparison experiments on Blueprint 25. Python 3.10+, standard library."""
from itertools import combinations
from collections import Counter
rows=[22,41,73,134,97,146,148,104]
actors=dict(zip("ABCDE",[36,96,67,99,100]))
def B(x,y):
    return sum((r&y).bit_count() for i,r in enumerate(rows) if (x>>i)&1)%2
bank={}
def grow(h,x,log):
    if len(h)==9:
        assert x==128
        bank[h]=log
        return
    for a,v in actors.items():
        if len(h)==4:
            if a=='E' and not B(x,v):grow(h+a,x,log+[x])
        elif a!='E' and h.count(a)<2 and B(x,v):
            grow(h+a,x^v,log+[x^v])
grow('',128,[])
def sign(h):
    return sum(a>b for a,b in combinations(h.replace("E",""),2))%2
assert len(bank)==44 and Counter(map(sign,bank))=={0:28,1:16}
names=list(bank)
pairs={'sign':[(i,j) for i,j in combinations(range(44),2) if sign(names[i])!=sign(names[j])],
       'history':list(combinations(range(44),2))}
times=[1,2,3,4,6,7,8]
simple={a:actors[a] for a in 'ABCD'}
mixed={**simple,**{a+b:actors[a]^actors[b] for a,b in combinations('ABCD',2)}}
def signatures(menu,task):
    P=pairs[task]
    result=[]
    for t in times:
        cols={}
        for label,p in menu.items():
            v=[B(bank[h][t-1],p) for h in names]
            mask=sum(1<<k for k,(i,j) in enumerate(P) if v[i]!=v[j])
            if mask:cols.setdefault(mask,label)
        result.append(cols)
    return result
def optimal(menu,task):
    predicates={m:(t,lab) for t,c in zip(times,signatures(menu,task)) for m,lab in c.items()}
    full=(1<<len(pairs[task]))-1
    def solve(rem,available,depth):
        if rem==0:
            yield ()
            return
        if depth==0:return
        possible=0
        for m in available:possible|=m
        if rem & ~possible:return
        edge=min((b for b in small[task] if rem & b),key=lambda b:sum(bool(m&b) for m in available),default=rem&-rem)
        for m in list(available):
            if not (m&edge):continue
            available=tuple(n for n in available if n!=m)
            for rest in solve(rem&~m,available,depth-1):
                yield (predicates[m],)+rest
    for depth in range(12):
        wins=[tuple(sorted(x)) for x in solve(full,tuple(predicates),depth)]
        if wins:return sorted(wins)
small={t:[1<<k for k,(i,j) in enumerate(ps) if sum(a!=b for a,b in zip(bank[names[i]],bank[names[j]]))<=2] for t,ps in pairs.items()}

if __name__=='__main__':
    for task in pairs:
        for title,menu in [('installed',simple),('linear',mixed)]:
            choices=optimal(menu,task)
            print(task,title,len(choices[0]),len(choices),choices[0])
