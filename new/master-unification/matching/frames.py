"""Derive simultaneous complementary terminal probes on the actual issued profile."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
cases=range(256)
charts={}
for k in 'EU':
    src=Path('../reset/data/Compare'+k+'.obl').read_text()
    v=test('Measure'+k,src)
    issued=test('Cycle'+k,Path('../reset/data/Cycle'+k+'.obl').read_text())
    T=[v[f'c{i}'] for i in cases]
    # Obtain terminal frame and compare against every member of its kernel.
    panel0=[next(x for x,r in enumerate(T) if r==issued[f'flip{j}']) for j in range(4)]
    null=[x for x in cases if not any(T[z][x] for z in panel0)]
    assert len(null)==16
    charts[k]=(src.split('read c0 =')[0],panel0,T,null)
    print(k,'terminal',panel0,'silent offsets',null)
roots=[1<<i for i in range(8)]
for k,(src,S,T,N) in charts.items():
    # Repair stage: evaluate the eight original axis probes on the nonzero kernel.
    src+='read zero = '+line(int(i==0) for i in cases)+'\n'
    for i,x in enumerate(S):src+=f'read old{i} = compare(p{x},bank)\n'
    for i,x in enumerate(roots):src+=f'read ax{i} = compare(p{x},bank)\n'
    masks=[s for n in range(5) for s in combinations(range(8),n)]
    for s in masks:src+='prove covers('+line(['old'+str(i) for i in range(4)]+['ax'+str(i) for i in s])+',zero)\n'
    v,checks=panel('Search'+k,src)
    works={tuple(roots[i] for i in s) for s,c in zip(masks,checks) if c['satisfied']}
    print(k,'old least pair',checks[0]['evidence']['collision'],'repairs',Counter(map(len,works)))
    assert works and min(map(len,works))==4
    common=works if k=='E' else common&works
path=min(common)
print('common',len(common),'first',path)
plans={}
for k,(src,S,T,N) in charts.items():
    src+='read zero = '+line(int(i==0) for i in cases)+'\n'
    names=[]
    for i,x in enumerate(S):
        src+=f'read d{i} = compare(p{x},bank)\n'
        names.append('d'+str(i))
    for j,x in enumerate(path):
        for i,g in enumerate(S):
            a=f'p{g}' if j==0 else f'z{j-1}g{i}'
            src+=f'z{j}g{i} = turn(p{x},{a})\nread a{j}g{i} = compare(z{j}g{i},bank)\n'
        l=names+[f'a{j}g{i}' for i in range(4)]
        src+='prove covers('+line(l)+',zero)\n'
    for j in range(8):src+='prove covers('+line(l[:j]+l[j+1:])+',zero)\n'
    v,checks=panel('Probe'+k,src)
    assert [c['satisfied'] for c in checks]==[False]*3+[True]+[False]*8
    planes=[[x for x in cases if not any(v[g][x] for g in subset)] for subset in [l[:4],l[4:]]]
    assert list(map(len,planes))==[16,16] and set.intersection(*map(set,planes))=={0}
    old=[g for g in S]
    for j,x in enumerate(path):
        old=[g^(x*T[x][g]) for g in old]
        assert all(T[g]==v[f'a{j}g{i}'] for i,g in enumerate(old))
    twins=[s['evidence']['collision'][1] for s in checks if not s['satisfied']]
    print(k,'new',old,'prefix and deletion twins',twins)
    plans[k]=dict(start=S,end=old,twins=twins,silent=planes)
save('probes',dict(charts=plans,chronological=path,alternatives=sorted(common)))
save('frames',receipts)
