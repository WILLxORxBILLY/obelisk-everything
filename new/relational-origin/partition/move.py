"""Render actual native profile composition and a 192-rail clean join/split."""
from trees import B,inspect,slots,expand,counts,encode
from model import T
from native import seq
from pathlib import Path
import sys,json,os,subprocess
root=Path(__file__).resolve().parent
copy='x35x5x3'

def bits(v):
    return [x>>i&1 for x in v for i in range(6)]

def build(tree):
    basis=[1,2,4,8,16,32]
    name=lambda x:'p'+str(x)
    f=['model Interleave {',' port '+seq(map(name,basis)),
       ' compare = '+seq(seq(B(x,y) for y in basis) for x in basis),'}']
    for x in range(1,64):
        if x not in basis:
            f.append(f'p{x} = other(p{x&-x},p{x^(x&-x)})')
    actual=[]
    expected=[]
    def compose(t):
        if isinstance(t,int):
            return name(t),t
        x,a=compose(t[0])
        y,b=compose(t[1])
        z='node'+str(len(actual))
        f.append(f'{z} = produce({x},{y})')
        actual.extend([z,f'turn({x},{z})'])
        expected.extend([a^b,b])
        return z,a^b
    top,z=compose(tree)
    assert z==3
    actual.extend([f'turn(p1,{top})',f'turn(p1,turn(p1,{top}))'])
    expected.extend([2,3])
    f.extend(['case joined = '+seq(actual),'case given = '+seq(map(name,expected)),
              'read nulls = '+seq([0]*len(actual))])
    for a in basis:
        f.append(f'prove force(nulls,0,other(compare(p{a},joined),compare(p{a},given)),0)')
    rows=[]
    for value in (1,2):
        x,y=value,1
        states=[(x,y)]
        for side,word in [(1,copy),(0,copy[::-1]),(0,copy),(1,copy[::-1])]:
            for k in word:
                if side:
                    y=T(x if k=='x' else int(k),y)
                else:
                    x=T(y if k=='x' else int(k),x)
                states.append((x,y))
        assert states[14]==(1,value) and states[-1]==(value,1)
        rows.append(states)
    assert max(len(set(z)) for a,b in zip(*rows) for z in zip(a,b))==2
    def apply(control,start,word):
        for k in word:
            start='turn('+(control if k=='x' else 'p'+k)+','+start+')'
        return start
    # Index first by physical child bank, then by its bit position.
    left,right=[bits(slots(t,5)) for t in tree]
    assert not any(left[96:]+right[96:])
    source=left[:96]+right[:96]
    target=bits(slots(tree,5))
    result=[None]*192
    for j,b in enumerate(source):
        slot,bit=divmod(j%96,6)
        i=6*(2*slot+j//96)+bit
        assert target[i]==b and result[i] is None
        result[i]=f'd{i}'
        f.extend([f'a{j} = p{b+1}',f'd{i} = '+apply(f'a{j}','p1',copy),
                  f'c{j} = '+apply(f'd{i}',f'a{j}',copy[::-1]),
                  f'e{j} = '+apply(f'd{i}',f'c{j}',copy),
                  f'g{i} = '+apply(f'e{j}',f'd{i}',copy[::-1])])
    for key,cases in [('outbox',result),('cleared',[f'c{j}' for j in range(192)]),
                      ('restored',[f'e{j}' for j in range(192)]),('emptybox',[f'g{i}' for i in range(192)])]:
        f.append('case '+key+' = '+seq(cases))
    for key,w in [('src',source),('goal',target),('blank',[0]*192)]:
        f.append('case '+key+' = '+seq('p'+str(1+b) for b in w))
    f.append('read nil = '+seq([0]*192))
    for a in [1,2,4,8]:
        for x,y in [('outbox','goal'),('cleared','blank'),('restored','src'),('emptybox','blank')]:
            f.append(f'prove force(nil,0,other(compare(p{a},{x}),compare(p{a},{y})),0)')
    f.extend(['read raw = compare(p1,outbox)','read back = compare(p1,restored)'])
    return '\n'.join(f)+'\n',source,target

if __name__=='__main__':
    tree=expand(6,3,5,counts(6,5)[5]-1)
    f=root/'Interleave.obl'
    text,src,goal=build(tree)
    if sys.argv[1:]==['--write']:
        f.write_text(text)
    assert f.read_text()==text
    result=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']
    assert result['all_satisfied']
    v=result['values']
    assert v['raw']==goal and v['back']==src
    print('Tree',tree,'root / size / index',inspect(6,tree),'dense code',encode(6,5,tree))
    print('9 native productions, each local reversal, mixed erasure, restoration')
    print('Parent',slots(tree,5))
    print('Native transfer of 192 bits in 2688 turns each way. Both controls at peak two checked.')
