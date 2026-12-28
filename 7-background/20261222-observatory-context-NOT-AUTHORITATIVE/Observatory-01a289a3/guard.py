import sys,json,itertools
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
from pathlib import Path
p=list(itertools.product(range(2),repeat=4))
l=['model Handoff { case ['+','.join('c'+str(i)for i in range(16))+'] }']
for j,t in enumerate(['gate','alice','bob','event']):l.append(kernel.col(t,[z[j] for z in p]))
l+=['read pooled = other(alice,bob)','read owner = change(gate,alice)','read partner = change(gate,bob)','read audit = change(gate,event)','prove covers([pooled,gate,owner,audit],[gate,owner,partner,audit])','refute covers([pooled,gate,audit],owner)','refute covers([pooled,gate,owner],audit)','refute covers([pooled,owner,audit],gate)','refute covers([pooled,gate,owner,audit],alice)']
s='\n'.join(l)+'\n';Path('Gate.obl').write_text(s)
v,h=kernel.run(s,'.')
for a in [0,1]:
 assert len(set(zip(*[[v[t][j] for j in range(16) if v['pooled'][j]==a] for t in ['gate','owner','partner','audit']])))==5
Path('gate.json').write_text(json.dumps([v,h],indent=1))
print(h)
