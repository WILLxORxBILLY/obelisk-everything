from panel import *
from functools import reduce
data=json.loads(Path('panels.json').read_text())
print(Path('Repair.obl').read_text().split('p3 =')[0].strip().replace('Repair','Charge'))
def vec(v):return '['+','.join(map(str,v))+']'
for i,j,x in data['ops']:print(f'p{x} = produce(p{i},p{j})')
print('z0 = other(p1,p1)')
for i in range(1,256):
 j=i&-i
 print(f'z{i} = other(z{i-j},p{j})')
print('read zero = '+vec([0]*16))
S=data['first']
L=bins(S)
for p,(reads,k) in enumerate(data['tail']):
 X=[x for x in V if L[x]==p]
 print(f'case c{p} = '+vec(f'z{x}' for x in X))
 print(f'read q{p} = '+vec(map(q,X)))
 r='zero'
 for a in reads:r=f'other({r},compare(p{a},c{p}))'
 print(f'prove force(zero,0,other(q{p},{r}),{k})')
 if reads:
  print(f'refute derive([zero],q{p})')
 else:print(f'prove derive([zero],q{p})')
