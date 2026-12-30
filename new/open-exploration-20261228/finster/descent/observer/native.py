"""Generate a test of the twelve paired turns. Mutate every judgment individually."""
from itertools import permutations,product
from pathlib import Path
from tempfile import TemporaryDirectory
import sys
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
if not __debug__:raise SystemExit("enable assertions")
P=range(5); F=[1,2,7,11,15]
def perm(i,j,k):
    return {0:j,j:i,i:0}.get(k,k)
def src():
    lines=['# Ordered pairs of F18 exchanges on five addresses. Rightmost first.',
        'model Even {',' port [a,b,c,d]',' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}',
        'p = other(a,b)','u = other(p,c)','v = other(p,d)','w = other(u,d)']
    names='abuvw'
    for i in range(1,5):lines.append(f'f{i} = other(a,{names[i]})')
    def arr(v):return '['+','.join(v)+']'
    lines.append('read zero = [0,0,0,0,0]')
    for i,j in permutations(range(1,5),2):
        lines.append(f'case out{i}{j} = '+arr(f'turn(f{i},turn(f{j},{t}))' for t in names))
        lines.append(f'case aim{i}{j} = '+arr(names[perm(i,j,k)] for k in P))
        for b in 'badc':
            lines.append(f'read r{i}{j}{b} = compare({b},out{i}{j})')
            lines.append(f'read d{i}{j}{b} = other(r{i}{j}{b},compare({b},aim{i}{j}))')
            lines.append(f'prove force(zero,0,d{i}{j}{b},0)')
    return '\n'.join(lines)+'\n'
p=Path('Even.obl')
if sys.argv[1:]==['--write']:p.write_text(src())
assert p.read_text()==src()
with TemporaryDirectory(dir='.') as t:
    vals=check(p,Path(t))
gens=[]
for i,j in permutations(range(1,5),2):
    bits=zip(*(vals[f'r{i}{j}{b}'] for b in 'badc'))
    f=tuple(F.index(sum(b<<m for m,b in enumerate(row))) for row in bits)
    assert f==tuple(perm(i,j,k) for k in P)
    gens.append(f)
G={tuple(P)}
while 1:
    new=G|{tuple(g[h[i]] for i in P) for h,g in product(G,gens)}
    if G==new:break
    G=new
assert G=={p for p in permutations(P) if sum(p[i]>p[j] for i in P for j in range(i+1,5))%2==0}
print('PASS 60 address images on frame',F,'and closure exactly A5')
