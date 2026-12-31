"""Unary machine normal forms and a typed TwoBits replay on actual effective edges."""
from pathlib import Path
from collections import Counter
from control import B,act
cases=[(4,1),(4,9),(12,1),(12,9)]
for w in cases:assert act(4,1,w)
assert [tuple(B(4,2,a) for a in w) for w in cases]==[(0,0),(0,1),(1,0),(1,1)]
h=Path('Respell.obl').read_text().splitlines()[:16]
h[0]='model TwoBitsOnEdges {'
h[2]=' compare = [[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]]'
h+=['case before = [a,a,a,a]','case middle = [produce(c,a),produce(c,a),produce(cd,a),produce(cd,a)]',
    'case after = [produce(a,produce(c,a)),produce(ad,produce(c,a)),produce(a,produce(cd,a)),produce(ad,produce(cd,a))]',
    'read u = other(compare(b,before),compare(b,middle))',
    'read v = other(compare(b,middle),compare(b,after))',
    'read diff = other(u,v)','read both = change(u,v)',
    'prove force(diff,1,both,0)','prove force(diff,0,both,"free")',
    'refute covers(diff,both)','prove covers([diff,both],both)',
    'refute covers([diff,both],u)']
Path('persistence/TwoBitsOnEdges.obl').write_text('\n'.join(h)+'\n')

s=['model Halves {',' case ['+','.join('p'+str(i) for i in range(64))+']','}']
def col(k,f):
    s.append('read '+k+' = ['+','.join(str(f(i)) for i in range(64))+']')
for j in range(6):
    col('b'+str(j),lambda n:(n>>j)&1)
for j in range(1,6):
    # Include the promise as a visible flag. On invalid rows the answer is zero.
    name='prom'+str(j)
    col(name,lambda n:int(n%(1<<j)==0))
    val='asks'+str(j)
    s.append(f'read {val} = change({name},b{j})')
    old=','.join('b'+str(i) for i in range(j))
    s.append(f'refute covers([{old},{name}],{val})')
    s.append(f'prove covers([{old},b{j},{name}],{val})')
    s.append(f'prove force({name},1,{val},"free")')
Path('persistence/Halves.obl').write_text('\n'.join(s)+'\n')

def unique_response(read,answer,N):
    ys={}
    for m in range(1,N+1):
        r=read(m)
        if r in ys and ys[r]!=answer(m):return False
        ys[r]=answer(m)
    return True

counts=Counter()
for size in range(1,65):
    for tail in range(size):
        p=size-tail
        def R(n):return n if n<tail else tail+(n-tail)%p
        # For a stride k, after n>=tail the row repeats with period dividing p
        # and the target bit with period two. Two full periods of length p suffice.
        ok=True
        for h in range(7):
            ok=ok and unique_response(lambda m:R(m<<h),lambda m:m%2,tail+2*p)
            assert ok==(p%(1<<(h+1))==0)
            counts[h]+=int(ok)
        child=unique_response(lambda m:R(2*m),R,tail+2*p)
        assert not (child and p%2==0)
print('unary reachable forward machines up to relabeling',64*65//2)
print('passing every bit request through each depth',sorted(counts.items()))
print('passing original comparison and reusable first half',0)
print('split-coordinate trials from 1 at probe 2',cases)
