"""Replay the production graph, shortest spellings and lagged comparison rows. Word literals inherited from III."""
from pathlib import Path
from itertools import product
import subprocess,hashlib,sys,json
assert __debug__
exe=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
def run(name,lines,fail=()):
    src=out/(name+'.obl')
    src.write_text('\n'.join(lines)+'\n')
    def evaluate():
        r=subprocess.run([exe,'run',src],capture_output=True)
        assert r.returncode==(2 if fail else 0),(name,r.stderr[:400],r.stdout[:280])
        return r.stdout
    raw=evaluate()
    assert evaluate()==raw
    (out/(name+'.json')).write_bytes(raw)
    obj=json.loads(raw)['payload']
    assert obj['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
    res=obj['result']
    js=res['judgments']
    bad=[j['index'] for j in js if not j['satisfied']]
    assert bad==list(fail),(name,bad)
    print(name,len(js),'judgments, rejected',bad)
    return res['values'],js
def arr(xs):return '['+','.join(map(str,xs))+']'
import itertools
prior=Path('../closure/data/Transitions.obl').read_text().splitlines()
v,js=run('Hits',prior)
frame=[1,2,5,34,63,69,185,209]
def label(s):
    x=0
    for i,a in enumerate(frame):
        if s>>i&1:x^=a
    return x
idx={label(s):s for s in range(256)}
G=[]
for j in range(256):
    nbrs=[idx[v[f'u{i}a{j}']['coord']] for i in range(7)]
    G.append([k for k in nbrs if k!=j])
assert G==json.loads(Path('../closure/data/bank.json').read_text())['G']
(out/'graph.json').write_text(json.dumps(G)+'\n')
names=[s for s in Path('../selection/data/Witness.obl').read_text().splitlines() if s.startswith('word ')]
header=[prior[0],'read z = [0]']+names
def charge(a):return f'enact(enact({a},{a}),"sign")'
# Test both shortest spellings, including their different signs.
code=prior[:370]+names
for j in range(8):
    for i in range(8):
        a,b='g'+str(i),'g'+str(j)
        name=f'r{i}j{j}'
        code.append(f'{name} = turn(p{frame[j]},p{frame[i]})')
        if i!=j:
            c=f'enact({a},{b})'
            rev=f'enact({b},{a})'
            code+=[f'prove force(z,0,[{charge(u)}],1)' for u in [c,rev]]
            code+=[f'prove force(z,0,[other(enact({c},"sign"),enact({rev},"sign"))],1)',
                   f'prove force(z,0,[other(enact(enact({c},{b}),"sign"),enact({a},"sign"))],1)']
        else:code+=[f'prove force(z,0,[{charge(a)}],1)']
v,js=run('Frame',code)
for j,i in product(range(8),repeat=2):
    assert v[f'r{i}j{j}']['coord']==frame[i]^(frame[j] if i!=j else 0)
print('frame turns',64)
def tap(a):
    # six internal cuts, then endpoint 86, then two legal bounces
    w=[85]+[85^(3 if t%2 else 0)^(15 if a>>(t-1)&1 else 0) for t in range(1,7)]+[86,85,86]
    assert all(y in G[x] for x,y in zip(w,w[1:]))
    return w[1:]
paths=[tap(a) for a in range(64)]
def one(s):return (s&254).bit_count()%2
def value(w,r,k):
    v=w[:7+r]
    for _ in range(k):v=[x^(v[t-3] if t>=3 else 0) for t,x in enumerate(v)]
    return one(v[-1])
def term(w,t,k):
    if k==0 or t<3:return 's'+str(w[t])
    return f'other({term(w,t,k-1)},{term(w,t-3,k-1)})'
code=prior[:370]
cols=[]
for r,k in product(range(3),[1,2]):
    col=f'out{r}x{k}'
    cols.append(col)
    code.append('read '+col+' = '+arr('compare(p1,'+term(w,6+r,k)+')' for w in paths))
targets=[arr((a>>i)&1 for a in range(64)) for i in range(6)]
for t in targets:code+=['prove covers('+arr(cols)+','+t+')']
for j,col in enumerate(cols):code+=['refute covers('+arr(cols[:j]+cols[j+1:])+','+col+')']
v,js=run('Lag',code)
for col,(r,k) in zip(cols,product(range(3),[1,2])):
    assert v[col]==[value(w,r,k) for w in paths]
print('lag 3, rows',*[len(set(zip(*(v[c] for c in cols[:limit])))) for limit in [2,4,6]])
claim='covers('+arr(cols[:4])+','+targets[-1]+')'
v,js=run('Lost',code[:376]+['refute '+claim,'prove '+claim],[1])
i,j=js[0]['evidence']['collision']
assert (i^j)&32 and all(v[c][i]==v[c][j] for c in cols[:4])
print('missing last internal bit, collision',i,j)
# Test three single-turn spatial probes on every possible edge displacement.
code=prior[:370]
for i,a in enumerate([5,63,197]):
    code += [f'v{i} = turn(p{a},p1)',f'read edge{i} = '+arr(f'compare(v{i},s{3<<t})' for t in range(7))]
cols=[f'edge{i}' for i in range(3)]
for i in range(3):
    code+=['prove covers('+arr(cols)+','+arr(t>>i&1 for t in range(7))+')']
    code+=['refute covers('+arr(cols[:i]+cols[i+1:])+','+cols[i]+')']
v,js=run('Edges',code)
codes=[sum(v[c][t]<<i for i,c in enumerate(cols)) for t in range(7)]
assert codes==[7,1,5,6,2,0,4]
print('native edge labels',codes)
from tour import tour
letters=tour(8)
code=header+['word h0 = enact(g0,enact(g0,"inv"))','word b0 = enact(g0,g0)']
for t,i in enumerate(letters):
    for k in 'hb':
        code.append(f'word {k}{t+1} = enact({k}{t},g{i})')
code+=['prove force(z,0,[other(enact(h2048,"sign"),enact(b2048,"sign"))],1)']
v,js=run('Tour',code)
print('tour lengths',len(letters),'final sign gap',1)
