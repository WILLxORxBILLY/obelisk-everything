"""Rebuild a read circuit in the original language and replay both polarities."""
from group import *
import subprocess,json,hashlib
if len(sys.argv)>3:
    from nine import short as g
    mark=4
else:mark=112
exe=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
out.mkdir(parents=True,exist_ok=True)
def names(xs):return '['+','.join(f'g{x}' for x in xs)+']'
src=['model Selective {','port '+names(E),'compare = '+str([[int(bool(r&e)) for e in E] for r in ROWS]),'}']
for x,(a,b) in PARENTS.items():src.append(f'g{x} = produce(g{a},g{b})')
for x in V:
    if x not in A:src.append(f'g{x} = other(g{x&-x},g{x&(x-1)})' if x else 'g0 = other(g1,g1)')
src+=['case inputs = '+names(A),'case probes = '+names([6]*120)]
def line(expr):
    name=f'r{len(src)}'
    src.append(f'read {name} = {expr}')
    return name
def coords(bank):
    dual=[next(a for a in V if all(B(a,b)==(b==e) for b in E)) for e in E]
    return [line(f'compare(g{a},{bank})') for a in dual]
def xor(u,v):return line(f'other({u},{v})')
def mul(u,v):return line(f'change({u},{v})')
def hit(a,x):
    from functools import reduce
    return reduce(xor,[u for b,u in zip(E,x) if B(a,b)])
def test(x):return mul(hit(1,x),hit(7,x))
def add(x,a,r):return [xor(u,r) if a&b else u for u,b in zip(x,E)]
x=coords('inputs')
y=coords('probes')
track=[(x,y)]
jin=test(x)
for a in g:
    if a:
        x=add(x,a,hit(a,x))
        y=add(y,a,hit(a,y))
    else:
        j=test(x)
        x=add(x,6,j)
        for p in (1,7):y=add(y,p,mul(j,hit(p,y)))
    track.append((x,y))
jout=test(x)
jointly=mul(jin,jout)
ans=mul(jointly,hit(6,y))
src+=['read target = '+str([int(a==mark) for a in A])]
goals=[f'prove force({ans},1,target,1)',f'prove force({ans},0,target,0)',f'refute covers({jointly},target)']
for bad in (False,True):
    f=out/(('Wrong' if bad else 'Selective')+str(mark)+'.obl')
    lines=[('refute' if u.startswith('prove') else 'prove')+' '+u.split(' ',1)[1] for u in goals] if bad else goals
    f.write_text('\n'.join(src+lines)+'\n')
    r=subprocess.run([exe,'run',f],capture_output=True)
    if r.returncode!=(2 if bad else 0):
        raise ValueError((r.returncode,r.stdout[:350],r.stderr[:350]))
    obj=json.loads(r.stdout)
    p=obj['payload']
    assert hashlib.sha256(f.read_bytes()).hexdigest()==p['input']['source_sha256']
    assert hashlib.sha256(json.dumps(p,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()==obj['sha256']
    s=p['result']
    assert all(j['satisfied']!=bad for j in s['judgments'])
    v=s['values']
    for i,a in enumerate(A):
        for n,(xx,yy) in enumerate(track):
            assert tuple(sum(b*v[u][i] for b,u in zip(E,lst)) for lst in (xx,yy))==path(g[:n],a,6)
    assert v[ans]==v['target']
    print(f.name,'exit',r.returncode,'both hits',sum(v[jointly]),'selected',sum(v[ans]),'payload',obj['sha256'])
