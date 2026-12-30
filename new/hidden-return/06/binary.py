"""Stream a fair two-answer version of the whole guarded target.
Probe 0 is the common sign, 1+3*a+k is coordinate k of ternary name a.
The compact four-field rows give the agreement numerator on denominator 6.
"""
import json,hashlib,struct
from itertools import combinations,product
from fractions import Fraction as F
from collections import Counter
from pathlib import Path

def expand(doc,n):
    yield 'all',0,'1',0,6
    for a in range(n):
        names=[1+3*a+k for k in range(3)]
        for i in names:yield 'all',i,'',0,4
        for i,j in combinations(names,2):yield 'all',i,'',j,2
    for guard,rows in doc.items():
        for a,lag,b,d in rows:
            delta=F(d)
            for x,y in product(range(3),repeat=2):
                cell=delta/3 if x==y else (1-delta)/6
                code=2+12*cell
                assert code in (2,3,4,6)
                yield guard,1+3*a+x,lag,1+3*b+y,int(code)

def check():
    # Decode a supported cell, without a closure assumption about unseen words.
    for g in (-1,1):
        for v in product((-1,1),repeat=3):
            assert (sum(v)==g)==(v.count(-g)==1)
    data={}
    for d in (0,F(1,2),1):
        cells=[[d/F(3) if i==j else (1-d)/F(6) for j in range(3)] for i in range(3)]
        def corr(i,j):return 4*cells[i][j]-F(1,3)
        for i,j in product(range(3),repeat=2):
            counts=Counter()
            for x,y,g in product(range(3),range(3),(-1,1)):
                counts[g*(-1 if x==i else 1),g*(-1 if y==j else 1)]+=cells[x][y]/2
            for a,b in product((-1,1),repeat=2):assert counts[a,b]==(1+a*b*corr(i,j))/4
            assert (corr(i,j)+F(1,3))/4==cells[i][j]
        data[str(d)]=[[str((1+corr(i,j))/2) for j in range(3)] for i in range(3)]
    doc=json.loads(Path('data/guard.json').read_text())
    n=json.loads(Path('data/clock.json').read_text())['names']
    rows={};h=hashlib.sha256();ct=Counter()
    for context,i,k,j,c in expand(doc,n):
        assert i<1+3*n and j<1+3*n
        # Check collisions also across the root overlay and wildcard offsets.
        key=(i,k,j)
        assert rows.setdefault(key,c)==c
        ct[context]+=1
        h.update(struct.pack('<BIBIB',int(context=='initial'),i,{'':0,'1':1,'*':2}[k],j,c))
    for (i,k,j),c in rows.items():
        if k=='*':assert rows.get((i,'',j),c)==rows.get((i,'1',j),c)==c
    Path('data/binary.json').write_text(json.dumps(dict(matrix=data,sha256=h.hexdigest(),
        clauses=ct,names=1+3*n),sort_keys=True,indent=1)+'\n')
    print('fair binary expansion:',sum(ct.values()),'clauses including overlays;',3*n+1,'names')
if __name__=='__main__':check()
