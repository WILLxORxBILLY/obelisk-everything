from pathlib import Path
from collections import Counter
from itertools import permutations,combinations,product
import tempfile,runpy,sys
assert __debug__
I=range(6)
src=(Path('../../resolve26/charged/Bank.obl').read_text().split('read r1 =')[0]
     +'v0 = other(p1,p1)\n')
X=['v0','p1','p2','p10','p17','p112']
def fold(a):
    s,*tail=a
    for v in tail:s=f'other({s},{v})'
    return s
for i,j in permutations(I,2):
    h=fold([X[i],X[j]]+(['delta']if i>j else []))
    src+=f'w{i}{j} = {h}\nread b{i}{j} = compare(w{i}{j},grades)\n'
for i in I:
    src+=f'read pty{i} = '+fold([f'b{i}{j}' for j in I if j!=i])+'\n'
    src+=f'read l{i} = change(pty{i},live)\n'
for i in I:
    src+=f'read row{i} = [live,'+','.join(f'b{i}{j}' for j in I if j!=i)+']\n'
    if i:
        src+=f'read z{i} = other(pty0,pty{i})\nprove force(live,1,z{i},{i%2})\n'
        src+=f'prove covers(row0,row{i})\nprove covers(row{i},row0)\n'
        src+=f'refute covers(live,l{i})\n'
src+='read allp = [l0,l1,l2,l3,l4,l5]\nrefute covers(allp,row0)\n'
p=Path("Six.obl")
if '--write' in sys.argv:p.write_text(src)
assert p.read_text()==src
check=runpy.run_path('../../frames/native.py')['check']
with tempfile.TemporaryDirectory() as temp:
    vals=check(p,Path(temp))
live=[j for j,x in enumerate(vals['live']) if x]
assert len(live)==64
for i in I:
    rows=[tuple(vals[f'b{i}{j}'][a]for j in I if j!=i) for a in live]
    assert Counter(rows)=={b:2 for b in product(range(2),repeat=5)}
for a in live:
    P=[vals[f'pty{i}'][a]for i in I]
    assert sum(P)==3 and sum(P[i]==P[j]for i,j in combinations(I,2))==6
    assert all(vals[f'b{i}{j}'][a]!=vals[f'b{j}{i}'][a]for i,j in combinations(I,2))
assert all(sum(vals[f'pty{i}'][a]for a in live)==32 for i in I)
truth=[sum(p[i]==p[j]for i,j in combinations(I,2)) for p in product(range(2),repeat=6)]
assert min(truth)==6 and sum(truth)*2==64*15
print('All 64 live readers in each star, 32 doubled sign rows, six parity conflicts versus 15/2 iid')
