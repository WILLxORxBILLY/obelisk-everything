"""Cross-check printed data and the eight-vertex graph against the machine witness."""
from audit import *
m,f,neg=read()
doc=Path('README.md').read_text()
a=doc.split('one row at a time.')[1].split('Read the permutation')[0]
assert list(map(int,a.split()))==[v for i,t in enumerate(m,1) for v in [i,*t]]
b=doc.split('across successive rows.')[1].split('Set S')[0]
assert list(map(int,b.split()))==f
assert set(map(int,doc.split('precisely at ')[1].split('.')[0].split(',')))==neg
cycle=[10,16,13,19,11,17,15,25]
_,deps=elim(sum(bit(x) for x in l) for l in m)
assert deps==[sum(bit(i-1) for i in cycle)]
for i,j in combinations(range(8),2):
    assert len(set(m[cycle[i]-1])&set(m[cycle[j]-1]))==int(j-i in (1,4,7))
out=json.loads(Path('encodings.json').read_text())
assert set(i for i,e in enumerate(out) if e['qubits']==3)==set(cycle)
assert sum(e['qubits']==4 for e in out)==18
print('Printed lines, signs, permutation, eight-line dependency, shared labels and deletion groups passed.')
