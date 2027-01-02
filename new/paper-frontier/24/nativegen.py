from pathlib import Path
from functools import reduce
from operator import xor
G=[22,41,73,134,97,146,148,104];E=[1<<i for i in range(8)]
def B(x,y):return sum((g&y).bit_count() for i,g in enumerate(G) if x>>i&1)%2
def expr(x):
 if not x:return 'other(p1,p1)'
 return reduce(lambda a,b:'other('+a+','+b+')',[f'p{i}' for i in E if x&i])
def vec(v):return '['+','.join(map(str,v))+']'
stock=[i^3 for i in E]
cases=[0]+[next(x for x in range(256) if [B(x,y) for y in stock]==[int(i==j) for j in range(8)]) for i in range(8)]
out=['model Repair {',' port '+vec(f'p{i}' for i in E),' compare = '+vec(vec(B(i,j) for j in E) for i in E),'}','p3 = produce(p1,p2)']
out+=['case defects = '+vec(map(expr,cases)), 'case labels = '+vec(f'p{i}' for i in E)]
out+=['read empty = '+vec([0]*9)]
reads=[f'r{i}' for i in E]
for i,r in zip(E,reads):
 out.append(f'read {r} = other(compare(p{i},defects),compare(p3,defects))')
 out.append('prove force(empty,0,other('+r+','+vec(B(i^3,a) for a in cases)+'),0)')
for i,r in zip(E,reads):
 out.append('refute derive('+vec(t for t in reads if t!=r)+','+r+')')
 out.append('prove derive('+vec(reads)+f',compare(p{i},defects))')
# The full old affine chart has annihilator 255.
out+=['case ghost = [p1,other(p1,'+expr(255)+')]','read same = [0,0]']
for i in E[1:]:
 out.append(f'prove force(same,0,other(compare(p1,ghost),compare(p{i},ghost)),{B(1^i,1)})')
out.append('prove force(same,0,other(compare(p1,ghost),compare(p3,ghost)),"free")')
print('\n'.join(out))
