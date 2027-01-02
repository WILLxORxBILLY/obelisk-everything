"""Search native comparisons, mass, collisions and future closure before the operator lift."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
def read(s):return json.loads(Path(s).read_text())
def git(p):return sp.check_output(['git','show',p]).decode()
tips=read('open.json')['delta']
for i,f in [(4,'canonical/fixture/odd-crossing.obl'),(4,'canonical/fixture/interferometer.obl'),(10,'new/nonabelian-fusion/Bracket.obl')]:
    test(Path(f).stem,git(tips[i]['new']+':'+f))
tag=test('Tag',Path('../joint/activity/data/Tag.obl').read_text())
F=[i for i,b in enumerate(tag['a0']) if b]
assert set(F)=={1,2,4}
out={'F':F}
for k in 'EU':
    q=read('../joint/data/charts.json')[k]['q']
    s=Path('../joint/data/Original'+k+'.obl').read_text()
    v=test('Closure'+k,s)
    row={int(n[1:]):x for n,x in v.items() if re.fullmatch('m[0-9]+',n)}
    assert sorted(row)==[i for i,j in enumerate(q) if j]
    w=test('Group'+k,Path('../joint/data/Rules'+k+'.obl').read_text())
    assert np.bincount(np.array(q)+2*np.array(w['r5p0'])).tolist()==[68,60]*2
    # Find the first two charged comparisons with a joint minority of 64,
    # and a charged comparison that flips the first while keeping the second.
    a,c,t=next((a,c,t) for a in sorted(row) for c in sorted(row) if row[c][a]
        for t in sorted(row) if not row[t][a] and sum(x*y for x,y in zip(row[c],row[t]))==64)
    def name(i):return ('h' if i.bit_count()>1 else 'p')+str(i)
    menu=line('turn(p%d)'%(1<<i) for i in range(8))
    src=s.split('read m1 =')[0]+f"""read first = compare({name(c)},bank)
read second = compare({name(t)},bank)
read minus = change(first,second)
read danger = other(other(first,second),minus)
prove covers(first,minus)
prove covers(second,minus)
prove derive([first,second],minus)
prove force(first,0,minus,0)
prove force(first,1,minus,"free")
prove covers(first,danger)
prove covers(second,danger)
prove derive([first,second],danger)
prove reuse(bank,danger,{menu})
prove compile(bank,danger,{menu},256)
prove compile(bank,danger,{menu},255)
"""
    v,j=panel('Period'+k,src)
    print(k,'actor, tests',a,c,t,'reuse and compile',[(u['satisfied'],str(u['evidence'])[:130]) for u in j[-3:]])
    assert [u['satisfied'] for u in j]==[0,0,1,1,1,0,0,1,0,1,0]
    b=np.arange(256)
    P=np.array(v['minus']);D=np.array(v['danger'])
    assert np.array_equal((P[b[:,None]^b]!=P).any(axis=1),D)
    # All words. Also compute the first length exposing each translation.
    T=[b^(np.array(row[1<<i])<<i) for i in range(8)]
    depths=[];partition=P;seen=D;levels=[D.tolist()]
    while True:
        depths.append((len(set(partition)),256-sum(map(int,seen))))
        new=np.unique(np.stack([partition]+[partition[t] for t in T],axis=1),axis=0,return_inverse=True)[1].reshape(-1)
        nex=np.stack([seen]+[seen[t] for t in T]).max(axis=0)
        assert np.array_equal((new[b[:,None]^b]!=new).any(axis=1),nex)
        if len(set(new))==len(set(partition)):break
        partition=new;seen=nex;levels.append(nex.tolist())
    print(k,'future rows and safe grades',depths,'deletions',[j[h]['evidence']['collision'] for h in (0,1,5,6)])
    assert depths[-1]==(256,1)
    out[k]=dict(actors=[a,c,t],depths=depths,levels=levels,P=P.tolist(),axes=read('../joint/data/charts.json')[k]['axes'])
# Encode arbitrary retry strings using comparisons of the eight actual generators.
base=s.split('read m1 =')[0]
for n in range(2,9):
    ns=['bit'+str(i) for i in range(n)]
    src=base+''.join(f'read {b} = compare(p{1<<i},bank)\n' for i,b in enumerate(ns))
    src+='read joined = '+functools.reduce(lambda a,b:f'other({a},{b})',ns)+'\n'
    for i in range(n):src+='prove covers('+line(ns[:i]+ns[i+1:])+',joined)\n'
    src+='prove derive('+line(ns)+',joined)\nprove force(bit0,0,joined,"free")\n'
    v,j=panel('Retry'+str(n),src)
    assert [r['satisfied'] for r in j]==[0]*n+[1,1]
    assert set(Counter(zip(*(v[b] for b in ns))).values())=={256>>n}
    print(n,'omissions',[r['evidence']['collision'] for r in j[:-2]])
print('native judgments',sum(a[0] for n,a in receipts.items() if not n.endswith('-opposite')))
save('menus',out);save('receipts',receipts)
