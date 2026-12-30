"""Controls for the six-name overlay and recurrent private event (§8)."""
from fractions import Fraction as F
from itertools import permutations,product
from recurrent import G,save
import json
from pathlib import Path
z=json.loads(Path('data/word5.json').read_text())
D=z['den'];W=z['words']
N=5
rows=[]
for i in range(N):
    t=(i+1)%N
    # All failures have the same potential mark, independent of the seed.
    mass=[0]*4
    for w,k in W:
        a=(w[i]>>2 ^ w[t]>>1)&1
        b=(w[i]>>3 ^ w[t]>>2)&1
        assert not (a or b) or t==0
        mass[a+2*b]+=k
        if t:assert w[t]>>1&1==w[i]>>2&1
    vals=[]
    for j in (0,2,3,4,5,6):
        g=F(sum(k*(1-2*((w[i]>>2 ^ w[t]>>j)&1)) for w,k in W),D)
        if t:assert g==G[1][j]
        vals.append(g)
    rows.append(dict(before=i,after=t,mask=int(not t),cases=[F(k,D) for k in mass],six=vals))
for i in (1,2):
    assert sum(row['cases'][i]+row['cases'][3] for row in rows)/N==F(3791,40960)
# Three-color symmetrization, then the fair triple decoder. Check every
# ordered pair of indices for each agreement value in the private gadget.
records=[]
for d in sorted({(g+1)/2 for r in G for g in r}|{F(0),F(1,2),F(1)}):
    for i,j in product(range(3),repeat=2):
        cell=prod=x=y=F(0)
        for p in permutations(range(3)):
            for flip in (-1,1):
                for same,w in ((True,d),(False,1-d)):
                    a,b=p[0],p[0 if same else 1]
                    u=flip*(1-2*(a==i));v=flip*(1-2*(b==j))
                    x+=u*w/12;y+=v*w/12
                    cell+=(a==i and b==j)*w/12;prod+=u*v*w/12
        assert x==y==0 and cell==(d/3 if i==j else (1-d)/6) and prod==4*cell-F(1,3)
        records.append([d,i,j,cell,prod])
save('variant',dict(rows=rows,encoding=records))
print(len(records),'symmetrized binary cells, six-name comparisons, private wrap flag at period five')
