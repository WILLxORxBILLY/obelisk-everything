"""Build Lean arithmetic obligations from the exact certificate rows."""
from diagrams import *
from bridge import save
import json
s=['import Std','set_option maxRecDepth 8000','set_option maxHeartbeats 5000000','namespace Balance']
for bit in ['','18']:
    q,r=(18,18)if bit else (19,14)
    def get(n):return json.load(open('certificates/'+n+bit+'.json'))
    a=get('dual')
    terms=[(w,cut(q,r,k,v)) for w,(k,v)in zip(a['weights'],get('cuts'))]
    terms+=[(h,R[i])for i,h in a['repair']]
    assert len(terms)==112
    s+=['namespace Q'+str(q)]
    for i,(w,v) in enumerate(terms):
        s+=['def w'+str(i)+' : Int := '+str(w)]
        if i<21:s+=['theorem pos'+str(i)+' : 0 < w'+str(i)+' := by decide']
    s+=['def den : Int := '+str(a['den']),'theorem valid : 0 < den := by decide']
    for j in range(112):
        t=' + '.join(f'w{i} * ({v[j]})'for i,(w,v)in enumerate(terms) if v[j])
        s+=[f'theorem col{j} : {t} = '+('-den'if j==unit else '0')+' := by decide']
    s+=['#print axioms col81','end Q'+str(q)]
s+=['end Balance']
save('Balance.lean','\n'.join(s)+'\n')
