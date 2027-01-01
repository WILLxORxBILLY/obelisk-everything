from pathlib import Path
import csv,runpy,tempfile
from itertools import product,combinations
assert __debug__
check=runpy.run_path('../../frames/native.py')['check']
rows=[tuple(map(int,x[3:]))for x in list(csv.reader(open('joint.csv')))[1:]]
types=sorted(set(rows))
assert len(rows)==680 and set(types)=={(*x,x[0]*x[1]*x[2])for x in product(range(2),repeat=3)}
print('Multiplicity of attained 000..111',*[rows.count(x)for x in types])
p=Path('Contacts.obl')
src=['model Local {',' port [r,s]',' compare = [[0,1],[1,0]]','}','case inputs = [r,r,r,r,r,r,r,r]']
names=['added','major','medium','failure']
for i,n in enumerate(names):src.append('read '+n+' = ['+','.join(str(z[i])for z in types)+']')
src+=['read together = change(added,major)','read denied = change(together,medium)',
 'read err = other(failure,denied)','read allcases = [1,1,1,1,1,1,1,1]',
 'prove force(allcases,1,err,0)','prove force(together,1,failure,"free")','prove force(together,0,failure,0)',
 'prove force(denied,1,failure,1)','prove covers(denied,failure)']
for i,j in combinations(names[:3],2):
 src+=['refute covers(['+i+','+j+'],failure)','refute derive(['+i+','+j+'],failure)']
src+=['prove covers([added,major,medium],failure)','prove derive([added,major,medium],failure)']
out='\n'.join(src)+'\n'
if not p.exists():p.write_text(out)
assert out==p.read_text()
with tempfile.TemporaryDirectory() as t:check(p,Path(t))
