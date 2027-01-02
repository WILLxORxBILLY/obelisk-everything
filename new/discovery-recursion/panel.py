import re,json,sys
A={int(x):json.loads(y) for x,y in re.findall(r'read ax(\d+) = (\[.*?\])',open(sys.argv[1]).read())}
L=sorted(set(tuple(x for x,y in A.items() if y[i]!=1) for i in range(4320)))
import itertools as it
import random
random.seed(0)
masks={x:0 for x in A}
for i,l in enumerate(L):
 assert len(l)==15
 for x in l:masks[x]|=1<<i
def trial(B):
 rem=set(B);cols={x:masks[x] for x in rem}
 rows=[{0} for l in L]
 out=[]
 while max(cols.values(),default=0):
    scores={x:m.bit_count() for x,m in cols.items()}
    a=max(scores.values())
    x=random.choice(sorted(y for y,z in scores.items() if z==a))
    out.append(x)
    for i in range(270):
        if cols[x]>>i&1:
            more={x^y for y in rows[i]};rows[i]|=more
            for y in more:
                if y in cols: cols[y]^=1<<i
    del cols[x]
 assert all(len(r)==16 for r in rows)
 return out
panels=[list(map(int,re.findall(r'ax(\d+)',s))) for s in open(sys.argv[1]) if 'covers([ax' in s]
best=list(A)
for j in range(12000):
 t=trial(panels[3])
 if len(t)<len(best):
    best=t
    print(j,len(t),t,flush=True)
 if len(t)<=38:break
assert len(best)==39
for y in best.copy():
 t=[x for x in best if x!=y]
 if len({bytes(A[x][i] for x in t) for i in range(4320)})==4320:best=t
print("after deletion sweep",len(best),best)
from history import native
assert len({bytes(A[x][i] for x in best) for i in range(4320)})==4320
txt='model FixedBank { case 4320 }\nread identity = '+str(list(range(4320)))+'\n'
for x in best:txt+=f'read ax{x} = {A[x]}\n'
for y in [None]+best:
    txt+=('prove' if y is None else 'refute')+' covers(['+','.join('ax'+str(x) for x in best if x!=y)+'],identity)\n'
native('Fixed',txt)
