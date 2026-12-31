"""Compile a chosen pop-row sign on a live 56-bit code without 54 product blanks.
The actor slots are addressed directly in a fixed script, with no data-dependent branch.
"""
from functools import cache
from collections import Counter
from itertools import product
import sys, os, json, subprocess
from pathlib import Path
from tempfile import TemporaryDirectory
sys.path.insert(0,str(Path('../../collapse/kit').resolve()))
from pulse import I,mul,pair,comm,inv,instructions,objects,turn
head='model Ports {\n port [p1,p2,p4,p8]\n compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]\n}\np3 = other(p1,p2)\np5 = other(p1,p4)'
from check import size
flip=mul(pair(1,2),pair(3,4))
names=objects()
def move(z,g):
    # Relabel an edge by the vertex permutation in execution order.
    h=mul(mul(inv(g),names[z]),g)
    return next(t for t in names if names[t]==h)
@cache
def choose(g,n):
    D,W=instructions()
    if n==1:return len(D[g]),None
    k=n//2
    return min((2*(choose(a,k)[0]+choose(b,n-k)[0]),(a,b)) for a,b in W[g])
def word(g,n,lo,reverse,starts,out):
    # starts[b] is the exact set of inputs seen when the local conjunction is b.
    sz,parts=choose(g,n)
    if n==1:
        w=instructions()[0][g]
        if reverse:w=w[::-1]
        p=[*map(set,starts)]
        for letter in w:
            if letter=='x':out.append(lo)
            else:out.append(letter)
            p=[{turn(1+i if letter=='x' else int(letter),z) for z in s}
               for i,s in enumerate(p)]
            yield len(p[0]|p[1])
        assert p[0]==starts[0]
        assert p[1]=={move(z,inv(g) if reverse else g) for z in starts[1]}
        return
    a,b=parts
    assert comm(a,b)==g
    k=n//2
    pieces=[(a,k,lo),(b,n-k,lo+k)]
    groups=[(i,j,starts[i*j].copy()) for i,j in product(range(2),repeat=2)]
    order=[1,0,1,0] if reverse else [0,1,0,1]
    for t,index in enumerate(order):
        letter,m,start=pieces[index]
        rows=[set(),set()]
        for row in groups:rows[row[index]].update(row[2])
        yield from word(letter,m,start,t>=2,rows,out)
        action=inv(letter) if t>=2 else letter
        groups=[(i,j,{move(z,action) for z in s} if (i,j)[index] else s) for i,j,s in groups]
    for i,j,s in groups:
        expected=inv(g) if reverse else g
        assert s==({move(z,expected) for z in starts[1]} if i*j else starts[0])
@cache
def plan():
    w=[]
    counts=list(word(flip,56,0,False,[{1,2},{1,2}],w))
    assert len(w)==len(counts)==choose(flip,56)[0]
    return w,max(counts)
def emit(query,code,acc=0,back=False):
    if not (0<=query<size(6,10,0) and 0<=code<2**56 and acc in (0,1)):
        raise ValueError('expected query, code and one-bit initial accumulator')
    target='p'+str(1+acc)
    slots=['p'+str(1+((code>>i)&1)) for i in range(56)]
    zeroes=[i for i in range(56) if not (query>>i)&1]
    lines=[head]
    for i in zeroes:
        lines.append(f't{i} = turn(p3,{slots[i]})')
        slots[i]=f't{i}'
    w=plan()[0]
    for j,c in enumerate(w[::-1] if back else w):
        actor=slots[c] if type(c)==int else 'p'+c
        lines.append(f'r{j} = turn({actor},{target})')
        target=f'r{j}'
    for i in reversed(zeroes):
        lines.append(f'b{i} = turn(p3,{slots[i]})')
        slots[i]=f'b{i}'
    lines.append('case output = ['+','.join([target]+slots)+']')
    for i in (1,2,4,8):lines.append(f'read o{i} = compare(p{i},output)')
    return '\n'.join(lines)+'\n'
def verify():
    w,p=plan()
    c=Counter(w)
    d=dict(letters=len(w),peak=p,liveUses=sum(c[k] for k in range(56)),
           fixedUses={k:c[k] for k in '358'},uses=[c[k] for k in range(56)])
    assert d['liveUses']+sum(d['fixedUses'].values())==d['letters']
    Path('probe.json').write_text(json.dumps(d,indent=2)+'\n')
    print('No-blank equality probe, excluding negative literals',d['letters'],p,d['liveUses'],d['fixedUses'])
    a,b=69353063684157,3448637544685005
    with TemporaryDirectory(dir='.') as tmp:
        f=Path(tmp)/'Probe.obl'
        for code,acc,back in [(a,0,False),(b,0,False),(a,1,True)]:
            f.write_text(emit(a,code,acc,back))
            z=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']['values']
            got=[sum((o*2 if o&5 else o//2)*z['o'+str(o)][i] for o in (1,2,4,8))
                 for i in range(57)]
            assert got==[1+(acc^(a==code))]+[1+((code>>i)&1) for i in range(56)]
    print('Actual .obl positive, nonmatch and reverse returned the expected 57 profiles')
if __name__=='__main__':
    if len(sys.argv)>1:print(emit(*map(int,sys.argv[1:])),end='')
    else:verify()
