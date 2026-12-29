"""Build the glide action in a comparison register. Check the outputs
separately against integer endpoint arithmetic and all words of the packet."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
import runpy,sys,io,contextlib
if not __debug__: raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
examples=['Glide','ReturnPhase','Mirror']
def chain(terms,op='other'):
    t=terms[0]
    for u in terms[1:]: t=f'{op}({t},{u})'
    return t

def glide():
    text=(root.parent/'threshold'/'Reused.obl').read_text().split('case x = ')[0]
    bank=['a']
    for w in range(16):
        x='s'
        for j,actor in enumerate('bcde'):
            if w>>j&1:x=f'turn({actor},{x})'
        bank.append(x)
    text+='# a is inert. Four commuting turns reverse the four active glides.\n'
    text+='case x = ['+','.join(bank)+']\nread live = compare(a,x)\n'
    b=['g'+str(i) for i in range(4)]
    for col,p in zip(b,'pqrv'):text+=f'read {col} = compare({p},x)\n'
    text+=f'read parity = {chain(b)}\n'
    text+=f"read mid = {chain([f'change({x},{y})' for x,y in combinations(b,2)])}\n"
    text+=f"read top = {chain(b,'change')}\n"
    return text+'''# Low, high, sign of W/2 modulo eight. The first two bits encode the eighth turn.
read hi = other(live,other(parity,mid))
read neg = other(top,change(parity,mid))
read after = other(other(g0,g1),other(g2,other(g3,live)))
read zero = other(live,live)
prove force(zero,0,other(live,other(parity,after)),0)
prove force(live,0,parity,0)
prove force(live,1,parity,"free")
refute covers([parity,hi,neg],[live])
refute derive([parity],after)
prove derive([parity,live],after)
refute reuse(x,[parity],[turn(e)])
prove compile(x,[parity],[turn(b),turn(c),turn(d),turn(e)],3)
prove reuse(x,[live,parity],[turn(b),turn(c),turn(d),turn(e)])
refute reuse(x,[live,parity,hi],[turn(e)])
prove compile(x,[parity,hi],[turn(e)],9)
refute compile(x,[parity,hi],[turn(b),turn(c),turn(d),turn(e)],16)
prove compile(x,[parity,hi],[turn(b),turn(c),turn(d),turn(e)],17)
prove compile(x,[parity,hi,neg],[turn(b),turn(c),turn(d),turn(e)],17)
prove perp([live,g0,g1,g2,g3])
'''
def packet():
    with contextlib.redirect_stdout(io.StringIO()):
        return runpy.run_path(str(root.parent/'intrinsic'/'packet'/'check.py'))
data=packet()
def raw(w):
    v=data['view'](w)
    h=data['parity'](w,data['hidden'])
    return (1,0,sum(v),h,12-2*w.bit_count())
rows=sorted(set(map(raw,range(4096)))|{(0,b,0,0,0) for b in (0,1)})
assert len(rows)==42

def phase():
    text='# All attained (early, mixed, number of odd visible triples, hidden parity, endpoint) values.\n'
    text+=f'model ReturnPhase {{ case {len(rows)} }}\n'
    for col,func in fields.items():
        text+=f'read {col} = ['+','.join(str(func(*r)) for r in rows)+']\n'
    return text+'''read zero = other(early,early)
read ans = other(mixed,other(odd,hidden))
read next = other(mixed,other(odd,other(hidden,early)))
read pivot = other(ans,next)
prove force(zero,0,other(pivot,early),0)
prove force(zero,0,other(ans,other(mixed,low)),0)
prove force([early,mixed],0,ans,0)
prove force([early,mixed],1,ans,1)
prove force([early,mixed],2,ans,"free")
refute covers([low,high,third,fourth],[early])
refute covers([low,high,third,fourth],[ans])
prove derive([low,mixed],ans)
refute derive([ans,mixed],next)
prove derive([ans,early],next)
refute covers([early,mixed,odd,even],[ans])
prove derive([mixed,odd,hidden],ans)
refute covers([early,mixed,odd,even,hidden],[low,high])
prove perp([early,mixed,odd,even,low,high,third,fourth])
'''
fields=dict(early=lambda c,b,n,h,w:c,mixed=lambda c,b,n,h,w:b,odd=lambda c,b,n,h,w:n%2,
            even=lambda c,b,n,h,w:n//2,hidden=lambda c,b,n,h,w:h)
for i,name in enumerate(('low','high','third','fourth')):
    fields[name]=lambda c,b,n,h,w,i=i:(w//2>>i)&1

def mirror():
    return '''# Same pair of constructors as the midnight TwoBits example.
model Mirror { case 4 }
read a = [0,0,1,1]
read b = [0,1,0,1]
read record = other(a,b)
read y = change(a,b)
read forced = change(record,y)
prove force(record,0,y,"free")
prove force(record,1,y,0)
refute covers([record],[y])
refute derive([record],y)
prove derive([record,a],y)
refute perp([record,y])
prove perp([a,b])
prove force(forced,0,record,"free")
'''
def build(name):
    return dict(zip(examples,(glide,phase,mirror)))[name]()

def verify(name,v):
    assert (root/(name+'.obl')).read_text()==build(name)
    if name=='Glide':
        assert v['live']==[0]+[1]*16
        for i in range(4): assert v['g'+str(i)]==[0]+[w>>i&1 for w in range(16)]
        for i,k in enumerate(['parity','hi','neg']):
            assert v[k]==[0]+[((2-w.bit_count())>>i)&1 for w in range(16)]
        assert v['after']==[0]+[(w^8).bit_count()%2 for w in range(16)]
    if name=='ReturnPhase':
        assert v['ans']==[b^(w//2%2) for c,b,n,h,w in rows]
        assert v['next']==[b^(w//2%2)^c for c,b,n,h,w in rows]
        assert v['pivot']==[r[0] for r in rows]
        for k,f in fields.items(): assert v[k]==[f(*r) for r in rows]
    if name=='Mirror':
        assert v['record']==[0,1,1,0] and v['y']==[0,0,0,1]

if __name__=='__main__':
    for name in examples:
        f=root/(name+'.obl')
        if sys.argv[1:]==['--write']: f.write_text(build(name))
        assert f.read_text()==build(name)
