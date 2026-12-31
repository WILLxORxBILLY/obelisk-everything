"""A closed lifted actor bank, one extra reader, raw and paired motion controls."""
from pathlib import Path
from model import B,Q,seeds,recipe
import os,subprocess,json,sys

root=Path(__file__).resolve().parent

def seq(xs):
    return '['+','.join(map(str,xs))+']'

def render():
    S=seeds(4)
    V=list(range(1,16))
    name=lambda i:'v'+str(i)
    names=[name(x) for x in S]+['lens']
    hat=lambda x:x+16*(1^Q(x))
    basis=[hat(x) for x in S]+[32]
    f=['model Lifted {',' port '+seq(names),
       ' compare = '+seq(seq(B(x,y) for y in basis) for x in basis),'}']
    for z,p in recipe(S).items():
        if p:
            f.append(f'v{z} = produce(v{p[0]},v{p[1]})')
    def case(n,xs):
        f.append('case '+n+' = '+seq(xs))
    case('bank',map(name,V))
    f+=['read init = compare(lens,bank)','read zero = '+seq([0]*15),
        'read expected = '+seq(1^Q(x) for x in V),
        'prove force(zero,0,other(init,expected),0)']
    for a in V:
        case('after'+str(a),(f'turn(v{a},v{y})' for y in V))
        f.append(f'p{a} = turn(v{a},lens)')
        f.append(f'read same{a} = compare(p{a},after{a})')
        f.append(f'prove force(zero,0,other(init,same{a}),0)')
        op='prove' if Q(a) else 'refute'
        f.append(f'{op} force(zero,0,other(init,compare(lens,after{a})),0)')
    f+=['prove reuse(bank,init,'+seq('turn(v'+str(x)+')' for x in V if Q(x))+')',
        'refute reuse(bank,init,[turn(v1)])',
        'looped = turn(v5,turn(v4,turn(v1,lens)))',
        'prove force(zero,0,other(init,compare(looped,bank)),0)']
    case('back',(f'turn(v1,turn(v1,v{y}))' for y in V))
    case('witnesses',['lens','looped','turn(v1,p1)'])
    f+=['read test = compare(lens,witnesses)','read none = [0,0,0]',
        'read goalbit = [0,1,0]','prove force(none,0,other(test,goalbit),0)']
    for u in names:
        f.append(f'prove force(zero,0,other(compare({u},bank),compare({u},back)),0)')
    return '\n'.join(f)+'\n'

if __name__=='__main__':
    f=root/'Lifted.obl'
    if sys.argv[1:]==['--write']:
        f.write_text(render())
    assert f.read_text()==render()
    result=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']
    assert result['all_satisfied']
    v=result['values']
    assert v['init']==[1^Q(x) for x in range(1,16)]
    assert v['test']==[0,1,0] and all(v[f'same{a}']==v['init'] for a in range(1,16))
    print('Native bank with five original actors and one reader. All 225 paired comparisons verified.')
    print('Reader before, after the three-turn loop, and after a doubled turn against original',v['test'])
