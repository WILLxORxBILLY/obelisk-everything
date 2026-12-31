"""Cost-ordered indexing of the complete final-displacement record with faults."""
from terminal import PANELS,Machine,fold
from collections import Counter
from itertools import product
def classes(n,u):
    m=Machine(n,u,0,0,0)
    def turn(a,v):return v^m.b(a,v)*a
    words=range(1<<len(PANELS[n]))
    rows=[]
    for w in m.F:
        image={0}  # a blank last slot gives no signal
        for f,e in product(m.F+[0],range(2)):
            word=0
            for i,y in enumerate(PANELS[n]):
                before=turn(e*m.tv,turn(f,y))
                word|=m.b(w,before)<<i
            image.add(word)
        assert len(image)>len(words)//2 and 0 in image
        assert {a^b for a,b in product(image,repeat=2)}==set(words)
        rows.append([0 if not x else 1 if x in image else 2 for x in words])
    return rows
class Codec:
    """Rank/unrank the attainable union of the twins using two sets of partial words."""
    def __init__(self,n):
        self.n=n;self.k=len(PANELS[n]);self.base=1<<self.k
        self.cost=classes(n,0)
        assert self.cost==classes(n,1)
        self.groups=[]
        for first in [0,4]:
            r=range(first,4 if not first else n)
            group={};self.groups.append(group)
            for z in product(range(self.base),repeat=len(r)):
                price=lambda zz:sum(self.cost[i][v] for i,v in zip(r,zz))
                if first:key=price(z)
                else:
                    p=fold(z)
                    key=price(z),price([w^p for w in z])
                group.setdefault(key,[]).append(z)
        self.blocks=[]
        counts=Counter()
        for (a,b),xs in self.groups[0].items():
            for d,ys in self.groups[1].items():
                key=(a+d<=n,b+d<=n);count=len(xs)*len(ys)
                counts[key]+=count
                if any(key):self.blocks.append((min(a,b)+d,xs,ys,count))
        self.blocks.sort(key=lambda t:t[0])
        self.counts=counts
        self.total=sum(w for _,_,_,w in self.blocks)
        assert self.total==sum(counts.values())-counts[False,False]
    def rank(self,rows):
        j=0
        for _,xs,ys,t in self.blocks:
            if rows[:4] in xs and rows[4:] in ys:
                return j+xs.index(rows[:4])*len(ys)+ys.index(rows[4:])
            j+=t
        raise ValueError('unattainable transcript')
    def unrank(self,i):
        if not 0<=i<self.total:raise ValueError('padding')
        for _,xs,ys,t in self.blocks:
            if i<t:
                a,b=divmod(i,len(ys))
                return xs[a]+ys[b]
            i-=t
        raise AssertionError
if __name__=='__main__':
    from random import Random
    import json
    from checknative import root
    for n in (6,8):
        c=Codec(n);r=Random(n)
        print(n,'single-lane image sizes',[1+row.count(1) for row in c.cost])
        print('E only, U only, both, neither',*[c.counts[i] for i in [(1,0),(0,1),(1,1),(0,0)]])
        print('union',c.total,'packed bits',(c.total-1).bit_length(),'fixed linear bits',n*c.k)
        for i in [0,c.total-1]+[r.randrange(c.total) for _ in range(128)]:
            assert c.rank(c.unrank(i))==i
        for row in map(json.loads,(root/'evidence/terminal.jsonl').read_text().splitlines()):
            if row['n']!=n:continue
            z=tuple(sum((v>>j&1)<<i for i,v in enumerate(row['totals'])) for j in range(n))
            assert c.unrank(c.rank(z))==z
        print('indexed 130 sample and edge indices plus 14 native trials')

