from statistics import median
from pathlib import Path
from fractions import Fraction as Q
import json
r=[s.split() for s in Path('compare.log').read_text().splitlines()[2:]]
t=[[float(z) for _,j,z in r if int(j)==i] for i in range(2)]
diff=[y-x for x,y in zip(*t)]
prev=Q(json.loads(Path('../discovery-internal/evidence/mean.json').read_text())['mean_turns'])
opt=Q(json.loads(Path('evidence/balances.json').read_text())['gain'])
print('turn reduction',float(1-opt/prev),'joint reduction',float(1-(opt+Q(23,2))/(prev+Q(23,2))))
print('dispatch minimum median maximum')
for z in t+[diff]:print(min(z),median(z),max(z))
print('paired faster',sum(x<0 for x in diff),'of',len(diff))
