"""A declared nonlinear boundary record on all 64 inputs, actual projected action."""
import json,sys
from pathlib import Path
from functools import reduce
if not __debug__:raise RuntimeError('use assertions')
def nest(f,t):
    if len(t)==1:return t[0]
    k=len(t)//2
    return f+'('+nest(f,t[:k])+','+nest(f,t[k:])+')'
def hard(f,a):return nest(f,a)
def vec(x):return nest('other',[f'p{i}'for i in range(10) if x>>i&1])if x else 'other(p0,p0)'
p=json.loads(Path('data.json').read_text())
q=json.loads(Path('descent.json').read_text())['records'][9]
assert q['action']==[0,2,1] and q['mass']==194
s=Path('native/Lift.obl').read_text().split('lift0 =')[0].replace('model Lift','model Colour')
out=s.strip().splitlines()
def write(tag,v):out.append(tag+' = '+v)
def tw(x):
    for a in p['word']:x='turn(a'+str(a)+','+x+')'
    return x
def arr(v):return '['+','.join(map(str,v))+']'
for i in range(64):
    write('x'+str(i),vec(i))
    write('y'+str(i),tw('x'+str(i)))
for a in 'xy':
    write('case '+a+'s',arr([a+str(i)for i in range(64)]))
    for j,v in enumerate(p['D']):write(f'read {a}b{j}','compare('+vec(v)+','+a+'s)')
    for j in range(2):
        v=[(z>>j)&1 for z in q['labels']]
        for k in range(6):
            for i in range(64):
                if i>>k&1:v[i]^=v[i^(1<<k)]
        assert not v[0]
        t=[hard('change',[f'{a}b{k}'for k in range(6)if m>>k&1])for m in range(1,64)if v[m]]
        write(f'read {a}c{j}',nest('other',t))
    write('read '+a+'h',nest('other',[a+'b'+str(k)for k in [0,1,4,5]]))
write('read one',arr([1]*64))
for j in range(2):
    write(f'read label{j}',arr([(z>>j)&1 for z in q['labels']]))
write('read liftC','compare(y63,ys)')
write('read baseC','compare(x15,ys)')
def equal(a,b):out.append('prove force(one,1,other('+a+','+b+'),0)')
for j in range(2):
    equal(f'xc{j}',f'label{j}')
    equal(f'xc{j}',f'yc{1-j}')
equal('xh','yh')
equal('xh','other(liftC,baseC)')
out.extend(['prove covers([xc0,xc1],[yc0,yc1])','refute covers([xc0,xc1],xh)','refute covers(xc0,yc0)'])
data='\n'.join(out)+'\n'
if '--build' in sys.argv:Path('Colour.obl').write_text(data)
assert Path('Colour.obl').read_text()==data
print('Colour.obl',len(data),'bytes,',data.count('turn('),'turns,',data.count('change('),'literal products')
