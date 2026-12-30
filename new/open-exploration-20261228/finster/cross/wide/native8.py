"""Compare all profiles with the five axes, then apply the specified cubic measurement."""
import sys,tempfile,json
from pathlib import Path
import sympy as s
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
if not __debug__:raise SystemExit('enable assertions')
header=Path('../../triple/caps/Caps.obl').read_text().split('read r0')[0].replace('model Cap','model Modes')
axes=(1,2,7,11,15)
def bit(i,j):
    return sum(((i>>a)&1)*((j>>(a^1))&1) for a in range(4))%2
rows=[[bit(i,j) for j in axes] for i in range(16)]
p=Path('Modes.obl')
data=header+''.join(f'read r{i} = compare(x{i},frame)\nread t{i} = {v}\nread d{i} = other(r{i},t{i})\nprove force(blank,0,d{i},0)\n' for i,v in enumerate(rows))
if '--write' in sys.argv:p.write_text(data)
assert p.read_text()==data
with tempfile.TemporaryDirectory(dir='.') as t:out=check(p,Path(t))
assert rows==[out[f'r{i}'] for i in range(16)]
assert len(set(map(tuple,rows)))==16 and all(sum(v)%2==0 for v in rows)
U=s.Matrix([[1-2*b for b in v] for v in rows])
W=s.ones(16,1).row_join(U).row_join(s.Matrix([[u[i]*u[j] for i in range(5) for j in range(i)] for u in U.tolist()]))
assert W.T*W==16*s.eye(16)
M=U*U.T/5
K=M.applyfunc(lambda m:m**3-3*m/7)
e=[0]+[s.Rational(16,875)]*5+[s.Rational(6,125)]*10
assert K*W==16*W*s.diag(*e)
print('16 even signs, cubic eigenvalues per draw 0 (1), 16/875 (5), 6/125 (10)')
assert e[1]>s.Rational(1,1300)
assert s.Rational(1,5)**2+s.Rational(4,5)**2*s.Rational(1,4)==s.Rational(1,5)
data=json.dumps(dict(signs=U.tolist(),eigen=[str(x) for x in e]),default=int,indent=1)+'\n'
if '--write' in sys.argv:Path('modes.json').write_text(data)
assert Path('modes.json').read_text()==data
