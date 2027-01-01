"""Independently reverse all 15 selected rows, one at a time."""
import runpy,tempfile,sys
from pathlib import Path
from functools import reduce
from itertools import combinations
assert __debug__
test=runpy.run_path('../../frames/native.py')['check']
arr=lambda v:'['+','.join(map(str,v))+']'
H=[36,67,96,99,100]
E=[(x,y) for x,y in combinations(H,2)]
labels=H+[x^y for x,y in E]
sets=[{x,0} for x in H]+[set(p) for p in E]
A=[22,41,73,134,97,146,148,104]
q=['model Profile {',' port '+arr('a'+str(i) for i in range(8)),' compare = '+arr(arr((v>>i)&1 for i in range(8)) for v in A),'}']
for x in labels:
 terms=['other(a0,a0)']+['a'+str(i) for i in range(8) if (x>>i)&1]
 q.append(f'x{x} = '+reduce(lambda a,b:f'other({a},{b})',terms))
q+=['case inputs = '+arr('x'+str(x) for x in labels),'read ones = '+arr([1]*15)]
for i,x in enumerate(labels):
 q+=[f'read left{i} = compare(x{x},inputs)',f'read expected{i} = '+arr(int(len(sets[i]&s)==1) for s in sets),
     f'read err{i} = other(left{i},expected{i})',f'prove force(ones,1,err{i},0)']
p=Path('Selected.obl')
if sys.argv[1:]==['--write']:p.write_text('\n'.join(q)+'\n')
assert p.read_text().splitlines()==q
with tempfile.TemporaryDirectory() as d:
 v=test(p,Path(d))
 for i in range(15):assert v['err'+str(i)]==[0]*15
print('225 signed-commutation bits on the declared profile model')
