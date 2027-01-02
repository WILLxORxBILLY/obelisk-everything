"""Reissue occurrence, production and comparison before either search."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
test('Closure',sp.check_output(['git','show','8de022d471f67a481a2bd96e3844c7040e960a61:canonical/fixture/closure.obl']).decode())
test('Occurrence',Path('../continuity/data/occurrence.obl').read_text())
for k in 'EU':
    raw=Path('../reset/data/Compare'+k+'.obl').read_text()
    v=test('Stock'+k,raw)
    t=test('Spread'+k,Path('../matching/data/Spread'+k+'.obl').read_text())
    V=range(256)
    B=[v['c'+str(i)] for i in V]
    common={v[n]['coord'] for n in v if n.startswith('made')}|{1<<i for i in range(8)}
    assert len(common)==88
    P={1<<i:'p'+str(1<<i) for i in range(8)}
    base=raw.split('made3 =')[0]
    depth=[len(P)]
    while True:
        step={}
        for a,b in combinations(sorted(P),2):
            if B[a][b] and a^b not in P:
                step.setdefault(a^b,(a,b))
        if not step:break
        for g,(a,b) in step.items():
            P[g]='h'+str(g)
            base+=f'h{g} = produce({P[a]},{P[b]})\n'
        depth.append(len(P))
    assert len(P)==120 and common.issubset(P)
    src=base
    for x in sorted(P):
        src+=f'read m{x} = compare({P[x]},bank)\nread check{x} = compare(p{x},bank)\nprove covers(m{x},check{x})\n'
    src+='prove covers('+line('m'+str(1<<i) for i in range(8))+',m3)\n'
    table=test('Closure'+k,src)
    assert all(table['m'+str(x)]==B[x] and (name.startswith('p') or table[name]['coord']==x) for x,name in P.items())
    s=json.loads(Path('../matching/data/spread.json').read_text())['panels'][k]
    assert s==[[x for x in range(1,256) if t['in'+str(i)][x]] for i in range(9)]
    assert set(P)==set(V)-{0}-set(sum(s,[]))
    print(k,'production',depth,'charged',len(P),'shared',len(common),'symmetric',len(sum(s,[])))
    save('stock'+k,dict(rows=[B[1<<i] for i in range(8)],common=sorted(common),charged=sorted(P),depth=depth,frames=s))
save('stock-receipts',receipts)
