"""Native repeated read synthesis."""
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
pin8='b84c4eef7eb3814eacf2364d138c9019d543bf6c:new/quaternionic-descent/'
test('OriginalReset',sp.check_output(['git','show',pin8+'reset.obl']).decode())
for f in ['Join','Return','occurrence']:test(f,Path('../continuity/data/'+f+'.obl').read_text())
base={};turn=[];cmp=[];stock=[]
axes=[1<<i for i in range(8)];V=range(256)
for k in 'EU':
    hist=Path('../continuity/data/Source'+k+'.obl').read_text()
    v=test('Source'+k,hist)
    test('Words'+k,Path('../continuity/data/Words'+k+'.obl').read_text())
    bank=list(axes)+[v[name]['coord'] for name in v if name.startswith('made')]
    if stock:assert sorted(stock)==sorted(bank)
    stock=sorted(bank)
    t=np.zeros((256,256),dtype=np.int16)
    for a in axes:t[a]=[v[f't{a}x{x}']['coord'] for x in V]
    turn.append(t)
    base[k]=hist.split('read r1 =')[0]
    src=base[k]+''.join(f'read c{i} = compare(p{i},bank)\n' for i in V)
    src+='prove force(c6,0,c32,"free")\nrefute covers(c6,c32)\n'
    v=test('Compare'+k,src)
    b=np.array([v['c'+str(i)] for i in V],np.int16)
    cmp.append(b)
    for a in axes:assert np.array_equal(t[a],np.arange(256)^(a*b[a]))

# Seven letter periods must span the bank with the single sensor.
paths=np.array([p for omit in [2,4] for p in permutations([a for a in axes if a!=omit])])
def issued(t):
    rows=[np.full(len(paths),6,dtype=np.int16)]
    for _ in range(7):
        x=rows[-1]
        for a in paths.T:x=t[a,x]
        rows.append(x)
    return np.stack(rows)
orbits=list(map(issued,turn))
def basis(z):
    keep=np.ones(len(paths),dtype=bool)
    for mask in range(1,256):
        keep&=np.bitwise_xor.reduce(z[[j for j in range(8) if mask>>j&1]],axis=0)!=0
    return keep
valid=list(map(basis,orbits))
common=valid[0]&valid[1]
sharp=common.copy()
for b,z in zip(cmp,orbits):
    for i in range(4):
        for j in range(i):sharp&=b[z[i],z[j]]==0
counts=[len(paths),*(int(q.sum()) for q in (*valid,common,sharp))]
assert counts==[10080,3744,4448,2592,368]
index=int(np.flatnonzero(sharp)[0])
cycle=paths[index].tolist()
print('basis candidates, E, U, both, sharp four',counts,'issued',cycle)
profile=[];modes=[]
for k,b,t,o in zip('EU',cmp,turn,orbits):
    src=base[k]+'read zero = '+line(int(x==0) for x in V)+'\n'
    z=o[:,index].tolist();src+='read d0 = compare(p6,bank)\n'
    u='p6';names=['d0']
    for j in range(1,8):
        for a in cycle:
            w=f's{j}p{a}';src+=f'{w} = turn(p{a},{u})\n';u=w
        names.append('d'+str(j))
        src+=f'read d{j} = compare({u},bank)\n'
    src+='prove force(d0,0,zero,"free")\n'
    for m in range(1,9):src+='prove covers('+line(names[:m])+',zero)\n'
    for n in names:src+='prove covers('+line(c for c in names if c!=n)+',zero)\n'
    unlock=line('turn(p'+str(i)+')' for i in axes)
    src+=f'prove reuse(bank,[d0],{unlock})\nprove compile(bank,d0,{unlock},256)\n'
    src+=f'prove reuse(bank,{line(names)},{unlock})\n'
    post=[6]
    for j in range(3):
        x=post[0]
        for a in cycle[::-1]:x=int(t[a,x])
        post.insert(0,x)
    for i,x in enumerate(post):src+=f'read flip{i} = compare(p{x},bank)\n'
    src+='prove covers([flip0,flip1,flip2,flip3],zero)\n'
    out,js=panel('Cycle'+k,src)
    assert [j['satisfied'] for j in js]==[True]+[False]*7+[True]+[False]*8+[False,True,True,False]
    assert all(out[f'd{i}']==list(b[x]) for i,x in enumerate(z))
    twins=[j['evidence']['collision'][1] for j in js[9:17]]
    for j,x in enumerate(twins):assert [int(b[a,x]) for a in z]==[int(i==j) for i in range(8)]
    profile.append([sum(out[f'flip{j}'][x]<<j for j in range(4)) for x in V])
    modes.append(dict(questions=z,post=post,twins=twins))
    print(k,'issued records',z,'deletion twins',twins,'terminal frame',post)
selected=[next(x for x in V if profile[0][x]==profile[1][x]==s) for s in range(16)]
corr=[next((x,y) for x in stock for y in stock if x^y==a) for a in selected]
src='model Restore { case 16 }\nread id = '+line(range(16))+'\n'
inputs=[]
for i in range(4):
    f='bit'+str(i);inputs.append(f)
    src+=f'read {f} = '+line((s>>i)&1 for s in range(16))+'\n'
for k,h in zip('EU',profile):
    for i,n in enumerate(inputs):
        w='match'+k+str(i)
        src+=f'read {w} = '+line(((h[x]^h[y])>>i)&1 for x,y in corr)+'\n'
        src+=f'read done{k}{i} = other({w},{n})\nprove covers({w},{n})\n'
        assert all((h[x]^h[y])==s for s,(x,y) in enumerate(corr))
src+='prove covers('+line(inputs)+',id)\n'
for n in inputs:src+='prove covers('+line(y for y in inputs if y!=n)+',id)\n'
_,js=panel('Restore',src)
assert [v['satisfied'] for v in js]==[True]*9+[False]*4
print('common terminal corrections',selected,'via',corr)
save('plan',dict(counts=counts,cycle=cycle,frames=modes,selected=selected,actors=corr))
save('native',receipts)
