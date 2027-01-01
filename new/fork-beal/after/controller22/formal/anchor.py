"""Sharp two-terminal price on the denied grade-128 slice."""
from pathlib import Path
import json,sys
from itertools import permutations
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent.parent/'closure21'))
from native import run,array,plus
from search import save
assert here==Path.cwd()

def parity(x):return x.bit_count()&1

def forms(h,u,v):
    def available(a,b):
        return [j for j in range(1,16)if parity(j&(h^u))==a and parity(j&(h^v))==b]
    common=available(0,0)
    assert len(common)==3
    masks=[available(1,0)[0],available(0,1)[0],*common[:2]]
    def axes(x):
        return [1^parity((h^x)&m) for m in masks]
    assert len({tuple(axes(x)) for x in range(16)})==16
    for x in range(16):
        a,b,c,d=axes(x)
        assert (b&c&d)==int(x==h or x==u)
        assert (a&c&d)==int(x==h or x==v)
    return masks
trials=0
for h,u,v in permutations(range(16),3):
    forms(h,u,v)
    trials+=1
print('Complete ordered missing, positive, negative assignments',trials)

P=json.loads((here/'../../closure21/prefix.json').read_text())
sign={t['word']:t['sign'] for t in json.loads((here/'../../closure21/transfer/data.json').read_text())['rows']}
first=[P['signed'][-1].index(i)for i in range(85)]
I=[i for i in first if P['grade'][i]==128]
assert len(I)==15 and all(P['actions'][1][i] is None for i in I)
code=[P['packed'][i]for i in I]
h,=set(range(16))-set(code)
T=[sign.get(P['words'][i],-1)for i in I]
assert T.count(0)==T.count(1)==1
u,v=code[T.index(0)],code[T.index(1)]
masks=forms(h,u,v)
print('Report 21 rows',I,'packed',code)
print('Missing, positive, negative',h,u,v,'masks',masks)
source=['# Grade 128 and offer B are fixed. All rows deny and hold their state.',
        'model Anchor { case 15 }']
def read(k,z):
    source.append('read '+k+' = '+(z if isinstance(z,str)else array(z)))
    return k
read('one',[1]*15)
names=[read('x'+str(i),[(x>>i)&1 for x in code])for i in range(4)]
read('blank','other(x0,x0)')
read('positive',[int(t==0)for t in T])
read('negative',[int(t==1)for t in T])
for j,m in enumerate(masks):
    signals=[n for i,n in enumerate(names)if (m>>i)&1]
    if 1^parity(m&h):signals.append('one')
    read('z'+str(j),plus(signals))
read('shared','change(z2,z3)')
read('pos','change(shared,z1)')
read('neg','change(shared,z0)')
read('done','other(pos,neg)')
source+=['refute covers(blank,[positive,negative])',
         'prove force(blank,0,positive,"free")','prove force(blank,1,negative,"infeasible")',
         'prove force(one,1,other(positive,pos),0)','prove force(one,1,other(negative,neg),0)',
         'refute covers(done,[positive,negative])','prove force(done,1,negative,"free")',
         'prove covers([done,neg],[positive,negative])',
         'prove covers([positive,negative],[done,neg])',
         'prove force(done,0,negative,0)']
values,receipt=run(Path(sys.argv[1]).resolve(),'Anchor','\n'.join(source)+'\n')
assert values['pos']==values['positive'] and values['neg']==values['negative']
assert receipt['cost']['checker']==receipt['cost']['change']==3
save('anchor.json',dict(indices=I,packed=code,abc=[h,u,v],columns=masks,native=receipt))
