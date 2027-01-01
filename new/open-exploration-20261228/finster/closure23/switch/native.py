from pathlib import Path
import runpy,csv,tempfile
assert __debug__
check=runpy.run_path('../../frames/native.py')['check']
rows=[(int(r['i']),int(r['j']),r['L']) for r in csv.DictReader(open('table.csv')) if int(r['i'])<10<=int(r['j'])]
assert len(rows)==160
V=[f'{i:05b}' for i in range(32) if i.bit_count()%2==0]
a=[i%2 for i,j,l in rows]
b=[int(V[j-10][i//2]) for i,j,l in rows]
c=[int(l=='21/100') for i,j,l in rows]
assert c==[x^y for x,y in zip(a,b)]
def array(x):return '['+','.join(map(str,x))+']'
s=['model Signs {',' port [r,s]',' compare = [[0,1],[1,0]]','}','case inputs = '+array(['r']*len(rows))]
for tag,x in [('axisbit',a),('cut',b),('closed',c),('allcases',[1]*len(a))]:
 s.append('read '+tag+' = '+array(x))
s+=['read mismatch = other(axisbit,cut)','read err = other(mismatch,closed)',
 'prove force(allcases,1,err,0)','prove force(mismatch,1,closed,1)','prove force(mismatch,0,closed,0)',
 'prove covers([axisbit,cut],closed)','refute covers(axisbit,closed)','refute covers(cut,closed)']
p=Path('Signs.obl')
out='\n'.join(s)+'\n'
if not p.exists():p.write_text(out)
assert p.read_text()==out
with tempfile.TemporaryDirectory() as t:check(p,Path(t))
print('160 declared encounters',sum(c),'closed')
