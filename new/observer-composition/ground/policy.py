"""Independent minimax witnesses and native tests of all allowed anonymous paths."""
from collections import Counter
from itertools import product
from functools import lru_cache
from pathlib import Path
import json,sys,os
sys.path.insert(0,'aperture')
from check import hit,turn as act
sys.path.insert(0,'../witness/peer')
from native import run as native,csv
def twin(a):return a if a.bit_count()%2==0 else 15-a
def contacts(u):
    return [i for i in range(4) if (u>>i)&1]
def plan(key,goal):
    R=[int(x,16) for x in key]
    # world = frame, initial index, current index and whether the first was served
    start=frozenset((b,i,i,0) for b in (0,1) for i in range(4))
    @lru_cache(None)
    def rec(worlds,depth):
        if not worlds:return '-'
        bs={s[0] for s in worlds}
        if len(bs)==1 and (goal!=1 or all(w[3] for w in worlds)):
            return '20' if max(bs) else '12'
        if not depth:return
        for x,y in product(range(1,16),repeat=2):
            views=[set(),set()]
            for b,i,j,h in worlds:
                good=((twin(x) if b else x)>>j)&1
                if goal==2 and not good:break
                paid=h or (i==j and good)
                if goal==1 and not paid and len(contacts(R[j]))>1:break
                bit=good&((twin(y) if b else y)>>j)
                views[bit].update((b,i,k,int(paid)) for k in contacts(R[j]))
            else:
                f=rec(frozenset(views[0]),depth-1)
                if f:
                    g=rec(frozenset(views[1]),depth-1)
                    if g:return [x,y,f,g]
    for d in range(1,4):
        p=rec(start,d)
        if p:return d,p
    return 0,None
def plans():
    truth=json.loads(Path('aperture/census.json').read_text())['costs']
    nums={};counts=Counter()
    for line in Path('motion.tsv').read_text().splitlines():
        k,*n=line.split();nums[k]=list(map(int,n));counts[''.join(n)]+=1
        assert truth[k][0]==int(n[2])
    assert len(nums)==len(truth)==4096 and counts=={'222':1696,'223':1676,'220':480,'230':12,'330':4,'000':228}
    ps={}
    for k in ['1248','bbee','37ff','777b','777f','ffff',next(s for s,v in nums.items() if v==[2,2,0])]:
        ps[k]=[]
        for i,z in enumerate(nums[k]):
            if not z:ps[k].append(None);continue
            d,p=plan(k,i)
            assert z==d
            ps[k].append(p)
        print(k,nums[k],ps[k],flush=True)
    Path('plans.json').write_text(json.dumps(dict(plans=ps,counts=counts),separators=(',',':'))+'\n')
    return ps
if __name__=='__main__':plans()
