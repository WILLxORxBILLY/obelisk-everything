"""Five sign and ten product characters on the D labels, over four free bits."""
from pathlib import Path
from itertools import combinations
import tempfile,sys
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
if not __debug__:raise SystemExit(2)
ports='abcd'
def expr(i):
 e='other(a,a)'
 for j,p in enumerate(ports):
    if i>>j&1:e=f'other({e},{p})'
 return e
def dual(i):return (i&5)*2+(i&10)//2
def bits(x):return '['+','.join(map(str,x))+']'
masks=[1,2,4,8,15]
masks+=[a^b for a,b in combinations(masks,2)]
assert sorted(masks)==list(range(1,16))
raw=['model Tags {',' port [a,b,c,d]',' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}']
raw += [f'x{i} = {expr(i)}' for i in range(16)]
def tag(i):return sum(((m&i).bit_count()%2)<<j for j,m in enumerate([3,4,8,48]))
raw+=["case points = ["+",".join("x"+str(tag(i)) for i in range(64))+"]","read zero = "+bits([0]*64)]
for m in masks:
 raw+=[f'read y{m} = compare(x{dual(m)},points)',f'read p{m} = '+bits([(m&tag(i)).bit_count()%2 for i in range(64)]),
       f'read z{m} = other(y{m},p{m})',f'prove force(zero,0,z{m},0)']
p=Path('Tags.obl');code='\n'.join(raw)+'\n'
if sys.argv[1:]==['--write']:p.write_text(code)
assert code==p.read_text()
with tempfile.TemporaryDirectory(dir='.') as t:v=check(p,Path(t))
rows=[v[f'y{m}'] for m in masks]
assert all(sum(row)==32 for row in rows)
for i,r in enumerate(rows):
 for j,t in enumerate(rows):
    assert sum((1-2*x)*(1-2*y) for x,y in zip(r,t))==64*(i==j)
A=list(zip(*rows[:5]))
assert len(set(A))==16 and all(sum(x)%2==0 for x in A)
for x in set(A):
 assert sorted(sum(i!=j for i,j in zip(x,y)) for y in set(A))==[0]+[2]*10+[4]*5
print('15 mutually orthogonal nonconstant character rows, D shells 1/10/5 at every label.')
