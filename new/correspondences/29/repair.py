"""Optimal exception table. Check all deletions of up to two frames and emit native test."""
from pathlib import Path
import runpy,sys
from itertools import combinations
d=runpy.run_path('incidence.py')
P,B,M,A=[d[k] for k in 'PBMA']
E=[[i for i,v in enumerate(r)if v]for r in M]
C=[0,2,2,0,1,2,1,0,1,1,1,1,0,1,1,0,1,2,2,1,2,2,2,2,0,0,0,0]
S=[0,1,16]
alt={12:2,2:0,13:2,4:0}
assert [j for j,e in enumerate(E) if len({C[i]for i in e})<3]==S
assert all(4 in E[j]for j in S)
assert d['mul'](M,A)==[[1+2*(i==j)for j in P]for i in P]
total=0
for k in range(3):
    for s in combinations(range(28),k):
        total+=1
        patterns=[tuple(a[i]for i in s)for a in A]
        assert any(j not in s and len({patterns[i]for i in e})<3 for j,e in enumerate(E))
print('forced collisions for',total,'deletion sets')
rows=[]
for j,e in enumerate(E):
    triple=[alt.get(i,C[i]) if j in S and (i!=4 or j==16) else C[i] for i in e]
    assert sorted(triple)==[0,1,2]
    for i,v in zip(e,triple):rows.append([i,int(j in [0,1,17,25]),int(i in alt),v,C[i]])
edits=[(k//3,r[0],r[4],r[3])for k,r in enumerate(rows) if r[3]!=r[4]]
assert len(edits)==4 and {r[1]for r in edits}==set(alt)
print('frame, label, before, after',edits)
print('28 orthonormal frames, 84 incidences, four overrides')
def word(label,v):return 'read '+label+' = ['+','.join(map(str,v))+']'
src=[Path('Resident.obl').read_text().splitlines()[0]]
names=['lbl'+str(i)for i in range(5)]
for b,name in enumerate(names):src.append(word(name,[(r[0]>>b)&1 for r in rows]))
for i,name in [(1,'tag'),(2,'mutable')]:src.append(word(name,[r[i]for r in rows]))
src.append(word("invert",[int(r[0]in [4,13]) for r in rows]))
src+=["read polarity = other(tag,invert)","read toggle = change(polarity,mutable)"]
for b in range(2):
    bit=str(b)
    for name,col in [('base',4),('value',3)]:src.append(word(name+bit,[(r[col]>>b)&1 for r in rows]))
    src.append(word('flip'+bit,[int(r[0] in alt and ((alt[r[0]]^r[4])>>b)&1) for r in rows]))
    src+=['read act'+bit+' = change(toggle,flip'+bit+')',
          'read recovered'+bit+' = other(base'+bit+',act'+bit+')',
          'read err'+bit+' = other(recovered'+bit+',value'+bit+')']
src.append(word('unit',[1]*len(rows)))
for b in '01':
    src+=['refute covers(['+','.join(names)+'],value'+b+')',
          'prove covers(['+','.join(names+['tag'])+'],value'+b+')',
          'prove force(unit,1,err'+b+',0)']
out='\n'.join(src)+'\n'
if '--write' in sys.argv:Path('Repair.obl').write_text(out)
else:assert Path('Repair.obl').read_text()==out
