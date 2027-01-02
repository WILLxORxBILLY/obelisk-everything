"""Complete cover by residual image types after a chosen optimal coarsening."""
from itertools import combinations_with_replacement as choose, permutations
from collections import Counter
import json,sys
from pathlib import Path
def canon(a,b):
    def image(p,x):return p[x-1]if 1<=x<=3 else x
    return min((tuple(sorted(image(p,x)for x in a)),tuple(sorted(image(p,y)for y in b)))for p in permutations([1,2,3]))
def classify(a,b):
    # a singleton tags: 0 trivial, 1,2,3 lines, 4 full
    # b coupled tags: 4 symplectic, 5 isotropic
    if len(b)==2 and not any(b):return 'odd-phase'
    if 4 not in a:
        if not b:return 'quadratic'
        if not any(b):return 'single-line'
        if len(b)==2 and max(b)<=3 and sum(x>0 for x in b)==1:return 'one-pair-line'
    return 'unresolved'
def L(k):
    for t in range(1,16):
        if k==0:return [0]*16
        if k<4:return [(x&1)*k for x in range(16)]
        if (((t.bit_count()%2)^(t&1))==int(k==4))and t!=1:
            return [(x&1)|(((x&t).bit_count()%2)<<1) for x in range(16)]

G=[0,1,2,4,8,15]
# Compute the h-support of every base word over the exact Cartesian block.
def counts(a,b):
    cols=[(0,[0])]
    for t in a:
        g=[(x,[0] if x else ([0]if not t else [0,t] if t<4 else [1,2,3]))for x in range(4)]
        cols=combine(cols,g,2)
    for t in b:
        h=L(t)
        g=[(z,sorted({h[x]for x in G if x^z in G}))for z in range(16)]
        cols=combine(cols,g,4)
    assert len(cols)==1024
    return [sum(1<<x for x in hs) for z,hs in cols]
def combine(C,g,d):
    return [(x<<d|z,sorted({a^b for a in s for b in t}))for x,s in C for z,t in g]
if __name__=='__main__':
    assert L(4)!=L(5)and len(set(L(4)))==len(set(L(5)))==4
    # Test the coupled image types on all 256 linear maps.
    hist=Counter()
    for a in range(16):
        for b in range(16):
            table=[((a&x).bit_count()%2)+2*((b&x).bit_count()%2)for x in range(16)]
            if len(set(table))==1:t=0
            elif len(set(table))==2:t=max(table)
            else:t=4 if ((a&b).bit_count()+a.bit_count()*b.bit_count())%2 else 5
            hist[t]+=1
            pattern=sorted(table.count(j)for j in [0,1,2,3])
            assert pattern==sorted(L(t).count(j)for j in range(4))
            assert sorted(Counter(table[x]for x in G).values())==sorted(Counter(L(t)[x]for x in G).values())
    print('local pair maps by tag',sorted(hist.items()))
    # Check odd F coefficients and the common modulo-four phase contradiction.
    h=[sum((-1)**((x in G[1:])^((x&d).bit_count()%2))for x in range(16))//2 for d in range(16)]
    assert all(n%2==1 for n in h)
    assert all(sum((x&a).bit_count()%2 for x in G)%2==0 for a in range(16))
    r=[]
    for n in range(3):
        tags=set()
        for a in choose(range(5),5-2*n):
            for b in choose(range(6),n):
                if max(a+b)<4 and len(set(a+b)-{0})<2:continue
                tags.add(canon(a,b))
        for a,b in sorted(tags):
            C=counts(a,b)
            r.append(dict(singles=a,coupled=b,test=classify(a,b),attained=sum(x.bit_count()for x in C),h=C))
        print(n,'pairs',len(tags),sorted(Counter(x['test']for x in r if len(x['coupled'])==n).items()))
    p=Path('profiles.json');s=json.dumps(r,sort_keys=True,separators=(',',':'))+'\n'
    if '--write'in sys.argv:p.write_text(s)
    assert p.read_text()==s
    print('total',len(r),'pending',sum(x['test']=='unresolved'for x in r))
