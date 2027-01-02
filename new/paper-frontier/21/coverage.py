"""Independently check all reductions by explicit name transport."""
from pathlib import Path
import sys,ast
sys.path.insert(0,str(Path(__file__).resolve().parent))
from orbits import *
alltags=list(tags("s20.log"))
colors=list(map(code,alltags))
rows=Path("remaining.txt").read_text().splitlines()
orig=[''.join(str(c[x])for x in U)for c in alltags]
maps=list(orbit())
roots=[]
assert len(colors)==80 and len(maps)==1440 and len(rows)==40
for i,r in enumerate(Path('orbits.log').read_text().splitlines()[:-1]):
    a,b,k,p=r.split(maxsplit=3)
    assert int(a)==i
    b=int(b);perm=ast.literal_eval(p)
    assert sorted(perm)==[1,2,3]
    assert colors[i]==bytes(perm[colors[b][j]-1]for j in maps[int(k)])
    roots.append(b)
assert len(roots)==80 and len(set(roots))==20
closed={}
for j,row in enumerate(Path('planes.log').read_text().splitlines()):
    a,b=row.split(maxsplit=1)
    assert int(a)==j
    if b=='None':continue
    assert min(ast.literal_eval(b))>0
    closed[roots[orig.index(rows[j])]]=j
assert j==39 and set(roots)-closed.keys()=={58}
assert roots[orig.index(rows[28])]==58
print('Link classes, last direct UNSAT witness in remaining.txt, multiplicity')
for k in sorted(set(roots)):print(k,closed.get(k,'axis'),roots.count(k))
print('All 80 tables covered. Test the axis on row 28 separately.')
