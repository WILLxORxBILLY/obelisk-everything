"""Compare reference-side errors in both original-eight installations."""
from collections import defaultdict
from itertools import product
import json,runpy
from pathlib import Path
B=runpy.run_path('../gate/audit.py')['B']
assert __debug__
out={}
for tag,data in json.loads(Path('hybrid.json').read_text()).items():
    base=data['bank']
    p=8 if tag=='E' else 11
    x=[1 if tag=='E' else 14,16,96,99,100,36,67,p,128]
    assert sorted(x)==sorted(base)
    assert all(B(128,g) for g in x[5:8])
    full=x+[128^g for g in x[5:8]]
    basis=[124]+[(1<<8)|(1<<(5+i))|(1<<(9+i))for i in range(3)]
    columns=[sum(((r>>i)&1)<<j for j,r in enumerate(basis))for i in range(12)]
    for w in range(4096):
        grade=0
        for i,g in enumerate(full):
            if w>>i&1:grade^=g
        m=w
        for j in range(3):
            if m>>(9+j)&1:m^=basis[j+1]
        assert (grade==0)==(m in (0,124))
    refs=[0]+x[:8]+full[9:]
    c=[0]+columns[:8]+columns[9:]
    assert c==[0,0,0,1,1,1,3,5,8,2,4,8] and columns[8]==14
    groups=defaultdict(list);rows=[]
    for t,i in product(range(2),range(12)):
        r=(c[i]^(14*t));groups[r].append(refs[i])
        assert int((r>>1).bit_count()>=2)==t
        rows.append([t,refs[i],r])
    for shift,sizes in [(0,[1,1,1,1,2,3,3]),(1,[2,2,2,6])]:
        for t in range(2):
            counts=defaultdict(int)
            for a,f,b in rows:
                if a==t:counts[b>>shift]+=1
            assert sorted(counts.values())==sizes
    out[tag]=dict(slots=x,refs=refs,rows=rows,groups=groups)
# Only original slots may be sampled across the gap. A 3-row projection
# forgets a single nonzero direction k. k=0 denotes the full bank.
opt=[None]*16
for a,b in [(a,b) for a,b in product(range(1,4),repeat=2)if a!=b]:
    for j,l,m in product(range(4),repeat=3):
        if len({j,l,m})<3:continue
        for u,v,w,t in product(range(4),range(4),range(1,4),range(4)):
            ar=(a,b,j,l,m,u,v,w,t)
            weight=sum(bool(i) for i in ar)
            code=list(zip(c,(0,)+ar[:8]+(0,)*3))
            y=[(d^h*14,z^h*t)for d,z in code for h in range(2)]
            if len(set(y))!=24:continue
            forbidden={i^j for i,b0 in y for j,b1 in y if b0==b1 and i!=j}
            for k in range(16):
                if k not in forbidden and (opt[k] is None or weight<opt[k][0]):opt[k]=(weight,ar)
assert [v and v[0] for v in opt]==[5,None,None,8,None,8,None,None,None,None,None,7,None,7,None,None]
print('Minimum sampled originals with two carried parities by dropped direction',opt)
out['opt']=opt
Path('fault.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
