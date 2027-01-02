"""Drive the returning-record experiment through native comparisons."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product,permutations,combinations
from collections import Counter
import numpy as np
def panel(name,src):
    # No presumed covers. Read the collision or proof back, then certify and invert.
    p=dst/(name+'-probe.obl');p.write_text(src)
    def call():return sp.run([exe,'run',p],capture_output=True)
    r=call();s=call()
    assert r.returncode==s.returncode and r.stdout==s.stdout and r.returncode in (0,2)
    js=json.loads(r.stdout)['payload']['result']['judgments']
    it=iter(js)
    def checked(m):
        j=next(it)
        if j['satisfied']:return 'prove '
        assert j['verdict']=='refuted'
        return 'refute '
    src=re.sub('^prove ',checked,src,flags=re.M)
    assert next(it,None)==None
    out=test(name,src)
    return out,js

pin='3c80e1a8353ddde1f3fd09086e753d49e47e2ac2:new/quaternionic-descent/'
for name in ('nine','reachable'):
    test(name,sp.check_output(['git','show',pin+name+'.obl']).decode())
test('occurrence',Path('../continuity/data/occurrence.obl').read_text())
V=range(16);h=[]
for k in 'EU':
    a=test('Source'+k,Path('../continuity/data/Source'+k+'.obl').read_text())
    bank=sorted([1<<i for i in range(8)]+[a[n]['coord'] for n in a if n.startswith('made')])
    src=Path('../reset/data/Cycle'+k+'.obl').read_text()
    u=test('Cycle'+k,src)
    src=src.split('read zero =')[0]
    q='p6'
    for i in reversed(range(4)):
        if i<3:
            for x in (64,128,16,32,8,4,1):
                w=f'q{i}p{x}'
                src+=f'{w} = turn(p{x},{q})\n'
                q=w
        src+=f'read effect{i} = compare({q},bank)\n'
        src+=f'prove force(effect{i},0, effect{i},0)\n'
    v=test('Effect'+k,src)
    assert all(v['effect'+str(i)]==u['flip'+str(i)] for i in range(4))
    h.append({x:sum(v[f'effect{i}'][x]<<i for i in range(4)) for x in bank})
stock={0:[]}
for n in (1,2):
    for w in product(bank,repeat=n):
        a,b=[functools.reduce(int.__xor__,(c[x] for x in w)) for c in h]
        if a==b:stock.setdefault(a,list(w))
assert set(stock)==set(V)
print('first shortest common production words by translated label',[stock[i] for i in V])
maps=[]
for k,c in zip('EU',h):
    src='model Offset'+k+' { case 256 }'+ '\n'
    for j in range(4):
        src+=f'read v{j} = '+line(i>>j&1 for i in V for t in V)+'\n'
        src+=f'read a{j} = '+line((c[w[0]]>>j&1 if w else 0) for i in V for w in map(stock.get,V))+'\n'
        src+=f'read b{j} = '+line((c[w[1]]>>j&1 if len(w)>1 else 0) for i in V for w in map(stock.get,V))+'\n'
        src+=f'read s{j} = other(a{j},b{j})\nread u{j} = other(v{j},s{j})\n'
        src+=f'prove force(u{j},0,v{j},"free")\nprove covers([u{j},s{j}],v{j})\n'
    r=test('Offset'+k,src)
    maps.append([[sum(r[f'u{j}'][i*16+t]<<j for j in range(4)) for t in V] for i in V])
assert maps[0]==maps[1]==[[i^j for j in V] for i in V]
M=maps[0];allbits=(1<<16)-1
def pts(mask):return [i for i in V if (mask>>i)&1]
def shifts(mask):return [sum(1<<row[t] for row in (M[i] for i in pts(mask))) for t in V]
def best(a):
    c=list(dict.fromkeys(a))
    for k in range((15//c[0].bit_count())+1,len(c)+1):
        for tail in combinations(c[1:],k-1):
            if functools.reduce(int.__or__,tail,c[0])==allbits:
                return [0]+[a.index(x) for x in tail]
    raise AssertionError
def dim(mask):
    p=pts(mask)
    s={0}
    for i in p[1:]:s|={M[M[j][i]][p[0]] for j in s}
    return len(s).bit_length()-1
hist=Counter()
for mask in range(1,65536):
    a=shifts(mask)
    if min(a)==mask:
        w=best(a)
        hist[(5-dim(mask),len(w))]+=len(set(a))
assert sum(hist.values())==65535
print('count by minimum support (hidden kick, whole contact)',sorted(hist.items()))
results=[]
for tag,mask in [('Copy',1),('Plane',255),('Star',279),('Omit',65534)]:
    a=shifts(mask)
    src='model '+tag+' { case 17 }\nread target = '+line([0]+[1]*16)+'\n'
    for t in V:src+=f'read z{t} = '+line([0]+[a[t]>>i&1 for i in V])+'\n'
    for k in range(1,17):
        src+=f'prove covers('+line(f'z{t}' for t in range(k))+',target)\n'
    _,js=panel(tag+'Prefixes',src)
    c=[j['evidence']['collision'] for j in js if not j['satisfied']]
    assert all(row[0]==0 for row in c)
    w=best(a)
    def ask(ids,op='covers'):
        return 'prove '+op+'('+line(f'z{t}' for t in ids)+',target)\n'
    src+=ask(w)+ask(w,'derive')+'prove force(z0,0,target,"free")\n'
    if len(w)>1:
        for t in w:src+=ask(i for i in w if i!=t)
    _,js=panel(tag+'Repair',src)
    assert [j['satisfied'] for j in js[16:]]==[True]*3+([False]*len(w) if len(w)>1 else [])
    print(tag,'first missed labels',[p[1]-1 for p in c],'optimal',w)
    results.append(dict(tag=tag,mask=mask,choice=w,collisions=c))
save('routes',dict(words=stock,maps=M,histogram=[[*k,v] for k,v in sorted(hist.items())],examples=results))
save('native',receipts)
