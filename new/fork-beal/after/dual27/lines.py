"""Contraction on all anchors and a native mixed-input control."""
from pathlib import Path
import sys
from itertools import product
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'fives26'/'probes'))
from probe import G,label,array,plus,run,save,rank,effective
def col(values):return int(''.join(str(int(x)) for x in values)[::-1],2)
Z=list(product(G,repeat=5));n=len(Z)
U=(1<<n)-1
taps=[col(z[i]>>b&1 for z in Z)for i in range(5) for b in range(4)]
q=[col(effective(z[i]) for z in Z)for i in range(5)]
from functools import reduce
from operator import xor
Q=reduce(xor,q)
assert rank([U]+taps+[Q,q[0]])==23
assert n==7776 and rank([U]+taps+q)==26
X=taps[0]
# Each line of the erroneous component is a scalar times a known column.
badA=[i for i in range(n) if X>>i&1]
badB=[]
for i in range(n):
    assert rank([U]+taps+[Q, q[0] if X>>i&1 else 0])==22+(i in badA)
    assert rank([U]+taps+[Q, X if q[0]>>i&1 else 0])==22
errors=q[0].bit_count()*len(badA)
print('independent wires 26. bad A lines',len(badA),'bad B lines',len(badB),'mixed errors',errors,'of',n*n)
W=[(a,b)for a,b in product(G,repeat=2)]
s=['model Lines { case 36 }']
for name,v in [('u',[label(a)[0]for a,b in W]),('v',[label(a)[1]for a,b in W]),('t',[b&1 for a,b in W]),
               ('axis',[int(a==0 or b==0)for a,b in W]),('expected',[effective(a)*(b&1)for a,b in W])]:
    s.append('read '+name+' = '+array(v))
s+=['read zero = other(u,u)','read leak = change(change(u,v),t)',
    'prove force(zero,0,other(expected,leak),0)','prove force(axis,1,leak,0)',
    'prove force(axis,0,leak,"free")','refute covers(axis,leak)',
    'prove derive([u,v,t],leak)']
val,r=run(Path(sys.argv[1]).resolve(),'Lines','\n'.join(s)+'\n')
assert val['expected']==val['leak'] and r['cost']['checker']==2
assert sum(val['leak'])*6**8==errors
save('lines.json',dict(inputs=W,first_mixed=W[val['leak'].index(1)],badA=len(badA),badB=0,errors=errors,native=r))
