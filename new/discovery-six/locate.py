"""Count first-hit depths on the old seventh-turn leaves, independent of occupation."""
from pathlib import Path
from collections import Counter
import json
roots={}
for line in Path('../discovery-seven/evidence/plan.txt').read_text().splitlines():
    f,r,*rest=line.split()
    if f!=r:continue
    counts=Counter()
    def walk(n,t,k):
        if n is None:
            if t>=7:counts[t,k]+=1
        elif n[0]<0:walk(n[1],t+1,k)
        else:
            if n[1] is not None:walk(n[1],t,k)
            walk(n[2],t,t if k is None else k)
    walk(json.loads(rest[-1]),0,None)
    if counts:
        print(f,dict(counts))
        assert set(counts)=={(7,3)}
        roots[f]=counts[7,3]
print('starts',len(roots),'leaves',sum(roots.values()))
