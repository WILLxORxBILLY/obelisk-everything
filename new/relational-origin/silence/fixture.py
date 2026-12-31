"""One endogenous native spine, plus its separate 64-table blind inverse."""
from bank import chart,parity,single,reduce_rows
from pathlib import Path
import sys
from functools import reduce

root=Path(__file__).resolve().parent
def combine(s,t):
    return f'other({s},{t})'
def lit(items):
    return '['+','.join(map(str,items))+']'
def forward():
    L=['model Spine {',' port [a,b,c,d]',
       ' compare = [[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]','}']
    names={1:'a',2:'b',4:'c',8:'d'}
    _,calls,_=single(4,41)
    for x,y,z in calls:
        names[z]='m'+str(z)
        L.append(f'{names[z]} = produce({names[x]},{names[y]})')
    L.append('case children = '+lit(names[z] for _,_,z in calls))
    L.append('case sums = '+lit(reduce(combine,[names[i] for i in [1,2,4,8] if i&z]) for _,_,z in calls))
    L.append('read nil = [0,0,0,0,0,0]')
    for p in 'abcd':
        L.append(f'prove force(nil,0,other(compare({p},children),compare({p},sums)),0)')
    return L

def inverse():
    pairs,M,_=chart(4)
    cols=['e'+str(i) for i in range(6)]
    tags=[3,6,7,12,14,15] # unordered set only, with no parents
    L=['model Blind {',' case '+lit('g'+str(i) for i in range(64)),'}']
    for i,s in enumerate(cols):
        L.append(f'read {s} = '+lit((v>>i)&1 for v in range(64)))
    L.append('read unit = '+lit([1]*64))
    tests=[]
    for z in tags:
        t=reduce(combine,[s for k,s in enumerate(cols) if M[z]>>k&1])
        if parity(z):
            t=combine(t,'unit')
        tests.append('ok'+str(z))
        L.append(f'read ok{z} = {t}')
    for z in [None]+tags:
        a=reduce(lambda a,b:f'change({a},{b})',[s for s in tests if s!='ok'+str(z)])
        if z is None:
            L.append('read allsix = '+a)
            for i,s in enumerate(cols):
                L.append(f'prove force(allsix,1,{s},{(41>>i)&1})')
        else:
            r=reduce_rows((M[x],1^parity(x)) for x in tags if x!=z)
            i=next(i for i in range(6) if not any(v==1<<i for v,b in r))
            L.append(f'prove force({a},1,{cols[i]},"free")')
    return L

for name,lines in [('Spine',forward()),('Blind',inverse())]:
    f=root/(name+'.obl')
    data='\n'.join(lines)+'\n'
    if sys.argv[1:]==['--write']:
        f.write_text(data)
    else:
        assert f.read_text()==data
print('Spine with six native calls, blind candidate table on 64 cases and six removals')
