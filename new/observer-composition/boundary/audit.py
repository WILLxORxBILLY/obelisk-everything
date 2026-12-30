"""Exhaust every reciprocal self-silent dictionary through six generators.
The cut after m compares the two blocks through their actual table entries.
No rank, locality, or detection assumptions are used to generate a table.
"""
from itertools import combinations, product
from collections import Counter
from pathlib import Path
import json
def dot(x,y):return (x&y).bit_count()&1
def extend(basis):
    vals=[0]
    for b in basis:vals.extend([x^b for x in vals])
    return vals
def tables(n):
    seq=list(combinations(range(n),2))
    for mask in range(1<<len(seq)):
        b=[0]*n
        for k,(i,j) in enumerate(seq):
            if mask>>k&1:
                b[i]|=1<<j
                b[j]|=1<<i
        yield extend(b)
def rank(S):
    size=len(set(S))
    assert size&(size-1)==0
    return size.bit_length()-1
def verify(row,m,n,stats):
    off=1<<m
    I=off-1
    J=((1<<n)-1)^I
    left=row[:off]
    right=row[::off]
    cross=set(t&J for t in left)
    k=rank(cross)
    if not k:
        stats['silent']+=1
        return
    stats['active']+=1
    leftSet=set(left)
    rightSet=set(right)
    H=leftSet & rightSet
    h=rank(H)
    assert h<=k
    # No counts of duplicate words. Keys are full parent meanings.
    fibres=Counter()
    for j in range(0,1<<n,off):
        if row[j] not in rightSet:continue
        rightSet.remove(row[j])
        for x in leftSet:
            if dot(x,j):fibres[x^row[j]]+=1
    assert sum(fibres.values())>0
    unique=max(fibres.values())==1
    assert unique==(k==1 or h==0)
    stats[f'k{k}_h{h}']+=1
    stats['ambiguous' if not unique else 'unique']+=1
    for z in range(1<<n):
        if row[z] in fibres:
            assert fibres[row[z]]==sum(not dot(a,z) for a in H)
    if k!=1:return
    # The other side supplies the test. No arbitrary mark.
    p=next(i&I for i in right if i&I)
    q=next(i&J for i in left if i&J)
    assert all((r&J)==dot(p,i)*q for i,r in enumerate(left))
    assert all((r&I)==dot(q,i*off)*p for i,r in enumerate(right))
    a=[v&I for v in left]; d=[v&J for v in right]
    u=int(p not in a); v=int(q not in d)
    mark=p|q
    w=int(mark not in row)
    assert w==u^v
    assert rank(row)+w==rank(a)+rank(d)+u+v
    stats[f'port{u}{v}']+=1
    ka=[x^(p*dot(p,i)) for i,x in enumerate(a)]
    kd=[y^(q*dot(q,j*off)) for j,y in enumerate(d)]
    assert p in ka and q in kd
    assert dot(ka.index(p),p)==u and dot(kd.index(q)*off,q)==v
    for j,z in enumerate(row):
        l=j&I; r=j>>m
        assert z^(mark*dot(mark,j))==ka[l]^kd[r]
        if dot(p,l) and dot(q,j):
            assert (z&I)^p==a[l] and (z&J)^q==d[r]
def main():
    data={}
    for n in range(2,7):
        s=Counter()
        count=0
        for row in tables(n):
            count+=1
            for m in range(1,n):
                verify(row,m,n,s)
        assert count==1<<(n*(n-1)//2)
        assert s['silent']+s['active']==count*(n-1)
        s['tables']=count
        data[n]=dict(s)
        print(n,'generators',count,'tables',s['active'],'active cuts',s['unique'],'injective',s['ambiguous'],'ambiguous',flush=True)
    # Endpoints q with a common centre. Each arm is an individual generator.
    stars=[]
    for n in range(1,9):
        mask=(1<<n)-1
        row=extend([mask^(1<<j) for j in range(n)])
        assert (mask in row)==(n%2==0)
        positive=[i for i in range(1,mask+1) if i.bit_count() in (1,2)]
        conflict=set(row[i] for i in positive if dot(i,mask))&set(row[i] for i in positive if not dot(i,mask))
        assert bool(conflict)==(n==3)
        stars.append(dict(arms=n,words=[dict(code=i,answers=r,bit=dot(i,mask),line=i in positive) for i,r in enumerate(row)]))
    print('Star kernels and actual line collisions checked at 1..8 arms')
    Path('evidence/answers.json').write_text(json.dumps(dict(cuts=data,stars=stars),separators=(',',':'),sort_keys=True)+'\n')
if __name__=='__main__':main()
