"""Minimal masks, simultaneous real frames and paid choice on private signs."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
probes=json.loads((dst/'probes.json').read_text())
stock=None;B={};src0={};start={}
for k in 'EU':
    raw=Path('../reset/data/Compare'+k+'.obl').read_text()
    v=test('Stock'+k,raw)
    src0[k]=raw.split('read c0 =')[0]
    B[k]=[v[f'c{i}'] for i in range(256)]
    items={1<<i:'p'+str(1<<i) for i in range(8)}
    items.update({v[z]['coord']:z for z in v if z.startswith('made')})
    if stock is None:stock=items
    assert items==stock
    start[k]=tuple(probes['charts'][k]['silent'][0][1:])
S=sorted(stock)
# The first returned obstruction of a one-actor mask selects pair extension.
singles=set(S)|{0}
def col(a,x):return 'read '+a+' = '+line(map(int,x))+'\n'
base='model Reach { case 256 }\n'+col('one',[1]*256)+col('short',[x in singles for x in range(256)])
base+='prove force(one,1,short,1)\n'
out,t=panel('Reach',base)
assert not t[0]['satisfied']
print('one actor missing',out['short'].count(0),'first',out['short'].index(0))
route={}
for x,y in combinations(S,2):route.setdefault(x^y,[x,y])
route[0]=[S[0]]*2
words=[route[i] for i in range(256)]
for k in 'EU':
    src='model Word'+k+' { case 256 }\n'
    for i in range(8):
        axis=1<<i
        for n in (0,1):src+=col(f'g{i}r{n}',[B[k][axis][w[n]] for w in words])
        src+=f'read f{i} = other(g{i}r0,g{i}r1)\n'+col(f't{i}',B[k][axis])
        src+=f'prove covers(f{i},t{i})\n'
    src+=col('zero',[1]+[0]*255)
    src+='prove covers('+line([f'f{i}' for i in range(8)])+',zero)\n'
    record=test('Word'+k,src)
    assert all(record[f'f{i}']==B[k][1<<i] for i in range(8))
    signs=1-2*np.array(B[k],dtype=np.int64)
    assert np.array_equal(signs@signs.T,256*np.eye(256,dtype=np.int64))
    print(k,'all 256 masked profiles, 65536 character products PASS')
save('mask',words)
def apply(t,a,k):return tuple(sorted(x^(a*B[k][a][x]) for x in t))
# Restrict to geodesics. A disjoint four-flat must lose one original dimension per turn.
initial=start['E'],start['U']
old=[set(t) for t in initial]
level={initial:()}
for i in range(4):
    nxt={}
    for (s,t),path in level.items():
        for a in S:
            x=apply(s,a,'E')
            if len(old[0].intersection(x))!=2**(3-i)-1:continue
            y=apply(t,a,'U')
            if len(old[1].intersection(y))!=2**(3-i)-1:continue
            nxt.setdefault((x,y),path+(a,))
    level=nxt
    print('common geodesic depth',i+1,'pairs',len(level),flush=True)
def clique(options,m):
    if not m:return []
    for i,u in enumerate(options):
        if len(options)-i<m:break
        p,q=u
        keep=[v for v in options[i+1:] if not set(p).intersection(v[0]) and not set(q).intersection(v[1])]
        if len(keep)>=m-1:
            v=clique(keep,m-1)
            if v is not None:return [u]+v
answer=clique(list(level),8)
assert answer
paths=[(1,1,1,1)]+[level[w] for w in answer]
print('simultaneous spread',paths)
plans={}
for i,k in enumerate('EU'):
    R=probes['charts'][k]['start']
    src=src0[k]+col('unit',[1]*256)+col('zero',[1]+[0]*255)
    membership=[]
    for j,path in enumerate(paths):
        names=[]
        for r,a in enumerate(R):
            t='p'+str(a)
            for m,x in enumerate(path):
                b=f'b{j}x{r}p{m}'
                src+=f'{b} = turn({stock[x]},{t})\n'
                t=b
            h=f'h{j}x{r}'
            src+=f'read {h} = other(unit,compare({t},bank))\n'
            names.append(h)
        a=functools.reduce(lambda x,y:f'change({x},{y})',names)
        src+=f'read in{j} = {a}\nprove force(in{j},1,zero,"free")\n'
        membership.append(f'in{j}')
        for m in range(j):src+=f'prove covers([in{m},in{j}],zero)\n'
    v=test('Spread'+k,src)
    sets=[[x for x in range(1,256) if v[w][x]] for w in membership]
    assert sets==[list(u[i]) for u in [initial]+answer]
    assert len(set(sum(sets,[])))==135
    plans[k]=sets
    print(k,'135 distinct nonzero silent grades; every frame pair forces identity')
# 7 signs. The product indicator is the unique all-ones case. The remaining
# 127 words are routed through an explicit, charged lookup, 14 or 15 to each frame.
src='model Decision { case 128 }\n'
for i in range(7):src+=col(f'd{i}',[(j>>i)&1 for j in range(128)])
src+='read live = '+functools.reduce(lambda x,y:f'change({x},{y})',[f'd{i}' for i in range(7)])+'\n'
src+=col('point',[0]*127+[1])+'prove covers(live,point)\n'
for i in range(7):src+='refute covers('+line(f'd{j}' for j in range(7) if i!=j)+',live)\n'
choice=[j%9 for j in range(127)]+[9]
src+='read path = '+line(choice)+'\nprove covers(path,live)\n'
for i in range(9):src+=f'prove force(path,{i},live,0)\n'
src+='prove force(path,9,live,1)\n'
v=test('Decision',src)
assert list(v['path'])==choice and v['live']==[0]*127+[1]
print('selector',sorted(Counter(choice).items()))
save('spread',dict(paths=paths,panels=plans,choice=choice))
save('mask-receipts',receipts)
