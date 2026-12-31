"""Native batch. Each site is evaluated in local coordinates of its orthogonal block."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from ring import *
raw=Path('../10/Switch.obl').read_text().split('case s4Wire')[0]
print(raw.replace("model Switch","model Joint").strip())
batch=[rows(9,*x) for x in frontier(9)]
for p in MATCH:
    batch.append(list(map(int,p))+[p.index(str(i)) for i in range(3)]+[0]*3)
def col(x):return '['+','.join(map(str,x))+']'
def emit(n):print(n)
z=col([0]*9)
def check(name,bits):emit(f'prove force({z},0,other({name},{col(bits)}),0)')
for i in range(9):
    q=[r[i] for r in batch]
    for k,r,a in [('x','sel',24),('y','sel',20),('w','sel',46),('u','z',16),('next','reuse',16)]:
        emit(f'case {k}{i}W = '+col([r+str(x) for x in q]))
        emit(f'read {k}{i} = compare(v{a},{k}{i}W)')
    emit(f'read d{i} = other(u{i},next{i})')
    check('d'+str(i),[int(x==3) for x in q])
for i in range(9):
    for j,letter in [(1,'y'),(3,'w')]:
        h=(i-j)%9
        emit(f'read delta{i}x{j} = other(x{i},{letter}{h})')
        check(f'delta{i}x{j}',[int((r[i] in (0,3))!=(r[h] in (OFF.index(j),3))) for r in batch])
for i in range(3):
    for j in range(3):
        a,b='xyw'[j]+str(i),'xyw'[i]+str(3+j)
        check(a,[int(r[i] in (j,3)) for r in batch])
        emit(f'read pair{i}x{j} = other({a},{b})')
        check(f'pair{i}x{j}',[int((r[i] in (j,3))!=(r[3+j] in (i,3))) for r in batch])
print('refute covers([x0,y0,w0],x1)')
