"""Native comparison controls for the alternative disclosure policy only."""
from packet import *
import os,sys
sys.path.insert(0,'../../witness/peer')
from native import run,csv,plus
axes=[1<<i for i in range(10)]
names=['p'+str(i) for i in range(10)]
src=['model Recode {',' port '+csv(names),' compare = '+csv([csv([beta(a,b)for b in axes])for a in axes]),'}','nilp = other(p0,p0)']
def lit(x):return plus([a for i,a in enumerate(names) if x>>i&1]) if x else 'nilp'
for i,a in enumerate(adapted):src.append('a'+str(i)+' = '+lit(a))
def word(y,prefix,rev):
    for j in (reversed(range(5)) if rev else range(5)):
        n=prefix+'u'+str(j)
        src.append(f'{n} = turn(a{j},{y})');y=n
    return y
def case(key,n):src.append('case '+key+' = '+csv(n))
for x in A:src.append('x'+str(x)+' = '+lit(x))
case('xs',['x'+str(i) for i in A])
case('zs',[word(f'x{i}',f'z{i}',False) for i in A])
expected={}
def obs(k,expr,ans=None):
    src.append(f'read {k} = {expr}')
    if ans is not None:expected[k]=list(ans)
def compare(k,a,c,ans=None):obs(k,'compare('+lit(a)+','+c+')',ans)
obs('ones',csv([1]*64))
for i,d in enumerate(D):compare('b'+str(i),d,'xs',[(x>>i)&1 for x in A])
obs('hold0','other(b3,b5)',[dot(40,x)for x in A])
for i in range(4):
    compare('t'+str(i),1<<(6+(i^1)),'zs',[dot(apply(F,R[i]),x)for x in A])
    obs('hold'+str(i+1),'other(t'+str(i)+',b0)',[dot(apply(F,R[i])^1,x)for x in A])
goals=[]
for j in range(5):
    pre='g'+str(j)
    back=[]
    for x in A:
        y=f'z{x}u4'
        if j<4:
            a='p'+str(6+j);b='p'+str(6+(j^1))
            d=f'w{j}x{x}'
            src.append(f'{d}a = other(turn({b},{y}),{y})')
            src.append(f'{d}b = other(turn({a},{d}a),{d}a)')
            src.append(f'{d}c = other({y},{d}b)');y=d+'c'
        back.append(word(y,pre+'x'+str(x),True))
    case(pre+'diff',[f'other(x{x},{y})' for x,y in enumerate(back)])
    eq='ones'
    for i in range(10):
        test=pre+'a'+str(i)
        compare(test,1<<i,pre+'diff')
        eq='change('+eq+',other(ones,'+test+'))'
    valid=[int(not (read(R,read(F,x))>>j&1)) for x in A]
    obs(pre+'ok',eq,valid)
    obs(pre+'shown','change('+pre+'ok,b0)',[a*(x&1)for x,a in enumerate(valid)])
    code=csv([pre+'ok',pre+'shown']+['hold'+str(i)for i in range(5)])
    goals.append('prove covers('+code+','+csv(['b'+str(i)for i in range(6)])+')')
    if j<4:
        obs(pre+'one',f'other({pre}shown,change(other(ones,{pre}ok),other(ones,hold{j+1})))',[x&1 for x in A])
        goals.append(f'prove force(ones,1,other({pre}one,b0),0)')
src+=goals+['refute covers([g0ok,g0shown,hold1,hold2,hold3,hold4],[b0,b1,b2,b3,b4,b5])']
raw=('\n'.join(src)+'\n').encode()
assert run(os.environ['B'],raw,expected)==10
file=Path('Recode.obl')
if '--write' in sys.argv:file.write_bytes(raw)
assert file.read_bytes()==raw
print('Recoding diagnostic 64 rows, clean and each one-bit erasure, ten judgments and reversed controls.')
print('Written counts:',{op:raw.count(op.encode()+b'(')for op in ['turn','other','change','compare']})
