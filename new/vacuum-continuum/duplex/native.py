"""Unsigned panel, two-order comparison, neutral impulses and serial response."""
from pathlib import Path
from itertools import combinations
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
J=[22,41,73,134,97,146,148,104]
def B(x,y):
    return sum((r&y).bit_count() for i,r in enumerate(J) if x>>i&1)%2
def q(x):
    return (x.bit_count()+sum((r&x&((1<<i)-1)).bit_count() for i,r in enumerate(J) if x>>i&1))%2
seeds=[1<<i for i in range(8)]
book=['model Bank { port '+arr('p'+str(i) for i in seeds)+' compare = '+str([[B(i,j) for i in seeds] for j in seeds])+' }','read z = [0]']
panel=set(seeds);tested=set()
while True:
    jobs=[p for p in combinations(sorted(panel),2) if p not in tested]
    v,_=run('round'+str(len(panel)),book+[f'a{k} = produce(p{x},p{y})' for k,(x,y) in enumerate(jobs)]+['prove force(z,0,z,0)'])
    size=len(panel)
    for k,(x,y) in enumerate(jobs):
        r=v[f'a{k}']['coord']
        assert r==((x^y) if B(x,y) else 0)
        if r and r not in panel:
            panel.add(r)
            book.append(f'p{r} = produce(p{x},p{y})')
    tested.update(jobs)
    print('production',size,'tests',len(jobs),'retained',len(panel))
    if size==len(panel):break
assert panel=={i for i in range(256) if q(i)} and len(tested)==7140
frame=[1,2,5,34,63,69,185,209]
pins=[110,109,112,135,87,184,192,191]
def project(x,cols):
    y=0
    for i,z in enumerate(cols):
        if x>>i&1:y^=z
    return y
def bits(v):return [(v>>i)&1 for i in range(8)]
def xor(a):
    a=list(a)
    while len(a)>1:a[:2]=['other('+a[0]+','+a[1]+')']
    return a[0]
def gate(a,b):return 'change('+a+','+b+')'
def parity(x):return x.bit_count()&1
def shape(x):return sum(((x>>(2*j)&3)==3)<<j for j in range(4))
assert len({project(x,pins) for x in range(256)})==256
prior=Path('../closure/data/Transitions.obl').read_text().splitlines()
v,js=run('Hits',prior)
idx={project(s,frame):s for s in range(256)}
G=[]
for s in range(256):
    nbr=[idx[v[f'u{i}a{s}']['coord']] for i in range(7)]
    assert nbr==[s^(3<<i) if s>>i&3 in (1,2) else s for i in range(7)]
    G.append([k for k in nbr if k!=s])
(out/'graph.json').write_text(json.dumps(G)+'\n')
# Read eight gate pins from the displayed positive frame by inverting its Gram matrix.
code=prior[:371]
for i,a in enumerate(frame):code.append(f'read f{i} = compare(p{a},all)')
for k in range(8):
    adj=[(x>>k)&1 for x in pins]
    code.append(f'read a{k} = '+xor(f'f{i}' for i,t in enumerate(adj) if t^(sum(adj)&1)))
code+=['read member = '+xor(gate(f'a{k}',f'a{k+1}') for k in range(0,8,2))]
code+=['read target = '+arr(int(project(s,frame) in panel) for s in range(256)),
       'read gap = other(member,target)','prove covers(['+arr([0]*256)+'],gap)']
v,js=run('Panel',code)
assert v['gap']==[0]*256
assert [sum(v[f'a{k}'][s]<<k for k in range(8)) for s in range(256)]==[project(s,pins) for s in range(256)]
# Native two orders on every charged pair. Reuse extracted gate coordinates.
S=[i for i in range(256) if v['member'][i]]
def coord(x,k):return v['a'+str(k)][x]
code=prior[:370]+['case pos = '+arr('s'+str(s) for s in S)]
for j in range(8):code+=['read col'+str(j)+' = '+arr(coord(s,j) for s in S)]
for i in S:
    A=xor('col'+str(j) for j in range(0,8,2) if coord(i,j+1))
    C=xor('col'+str(j+1) for j in range(0,8,2) if coord(i,j))
    code+=[f'read row{i} = {A}',f'read rev{i} = {C}',f'read cmp{i} = compare(s{i},pos)',
           f'read err{i} = other(cmp{i},other(row{i},rev{i}))']
v2,js=run('Roles',code+['prove covers([row1,rev1],cmp1)'])
D=[v2['row'+str(i)] for i in S]
for j,i in enumerate(S):
    assert not any(v2[f'err{i}'])
    assert v2[f'rev{i}']==[r[j] for r in D]
assert len(set(map(tuple,D)))==len(set(zip(*D)))==15
print('compared ordered pairs',len(S)**2,'role counts 15 and 15')
(out/'roles.json').write_text(json.dumps(dict(S=S,D=D),separators=(',',':'))+'\n')
# Check actual F18 turn on each column of a sheared split. y -> y+a_1 f_1.
def dot(x,h):return parity((project(x,pins)>>1)&project(h,pins)&85)
t=next(x for x in range(256) if project(x,pins)==2)
def shear(x):return x^(t if coord(x,0) else 0)
v3,js=run('Repair',prior[:371]+[f'out{x} = turn(s{t},s{x})' for x in range(256)]+['prove force(z,0,z,0)'])
turned=[idx[v3[f'out{x}']['coord']] for x in range(256)]
assert turned==[shear(x) for x in range(256)]
assert all(dot(shear(turned[x]),shear(turned[y]))==dot(x,y) for x in range(256) for y in range(256))
print('turn by uncharged mask',t,'repairs 65536 ordered values')
A=[12,20,31,36,68,132]
U=[x for x in range(256) if x not in S]
code=prior[:370]+['case sing = '+arr('s'+str(x) for x in U)]
names=[f'b{i}' for i in range(6)]
code+=[f'read b{i} = compare(s{x},sing)' for i,x in enumerate(A)]
goal=arr(int(x!=0) for x in U)
code+=['prove covers('+arr(names)+','+goal+')']
for i in range(6):code+=['refute covers('+arr(names[:i]+names[i+1:])+','+goal+')']
v3,js=run('Neutral',code)
for i,x in enumerate(A):
    assert v3[names[i]]==[B(project(x,frame),project(t,frame)) for t in U]
print('neutral collisions',[[U[x] for x in j['evidence']['collision']] for j in js[1:]])
# Every legal 4-hit return. Calculate time coefficients via scalar F9 on actual panel pins.
paths=[(85,)]
for _ in range(4):paths=[w+(x,) for w in paths for x in G[w[-1]]]
W=[tuple((x^y).bit_length()-1 for x,y in zip(w,w[1:])) for w in paths if w[-1]==85]
assert len(W)==109
def event(i):return 3<<(i-1)
def pulse(i,j,w):return coord(event(w[i]),j)
code=[book[0]]
def term(prefix,wds):
    n=len(wds[0])
    for i in range(n):
        for j in range(8):code.append(f'read {prefix}k{i}b{j} = '+arr(pulse(i,j,w) for w in wds))
    code.append('read '+prefix+' = '+xor(gate(f'{prefix}k{i}b{j+1}',f'{prefix}k{n-i-1}b{j}') for i in range(n) for j in range(0,8,2)))
term('base',W)
for j in range(1,8):
    for r in range(1,4):term(f'a{j}r{r}',[w+(j,)*r for w in W])
def menu(J):return arr(['base']+[f'a{j}r{r}' for j in J for r in range(1,4)])
tests=['prove covers('+menu(range(1,6))+','+arr(i>>b&1 for i in range(len(W)))+')' for b in range(7)]
resp,js=run('Serial',code+tests)
cols={k:v for k,v in resp.items() if 'k' not in k}
for choice in combinations(range(1,8),4):
    obs=[cols['base']]+[cols[f'a{j}r{r}'] for j in choice for r in range(1,4)]
    assert len(set(zip(*obs)))<len(W)
(out/'stops.json').write_text(json.dumps(dict(W=W,cols=cols),separators=(',',':'))+'\n')
i,j=map(W.index,[(3,3,2,2),(4,4,2,2)])
names=['base']+[f'a{a}r{r}' for a in range(2,6) for r in range(1,4)]
claim='covers('+arr(names)+',[0,1])'
lost=[book[0]]+['read '+k+' = '+arr([cols[k][i],cols[k][j]]) for k in names]
_,js=run('Lost',lost+['refute '+claim,'prove '+claim],[1])
assert js[0]['evidence']['collision']==[0,1]
print('native 109 returns, 35 failed four-edge menus, collision',W[i],W[j])
# The shortest once-through comparison on the original bank, with no ordered gate trace.
code=prior[:370]
for s in range(256):
    prev=f's{s}'
    for j in range(8):
        key=f't{j}x{s}'
        code.append(f'{key} = turn(p{1<<j},{prev})')
        prev=key
code+=['read charge = '+arr(f'compare(s{i},t7x{i})' for i in range(256)),
       'read actual = '+arr(int(i in S) for i in range(256)),
       'read delta = other(actual,charge)','prove covers(['+arr([0]*256)+'],delta)']
v4,js=run('Sweep',code)
T=[idx[v4[f't7x{i}']['coord']] for i in range(256)]
assert all(T[T[i]]==i^T[i] and v4['delta'][i]==0 for i in range(256))
tb=[project(T[idx[i]],frame) for i in range(256)]
assert all(B(x,tb[x])==q(x) for x in range(256))
print('native port images',[tb[1<<j] for j in range(8)],'order three, charge matches 256')
# Direct homogeneous response of one sweep and one F8 comparison per arrival pair.
code=prior[:370]
for i in range(1,8):
    code+=[f'one{i} = turn(p1,s{event(i)})']
    for j in range(1,8):code.append(f'u{j}x{i} = turn(p{1<<j},'+(f'u{j-1}x{i}' if j>1 else f'one{i}')+')')
# Replay the 3322 vs 4422 witness on each length and each repeated edge.
samples=[(w,k,r) for k in range(1,8) for r in range(1,4) for w in [(3,3,2,2),(4,4,2,2)]]
def terminal(w):
    return xor(f'compare(u7x{a},s{event(b)})' for a,b in zip(w,reversed(w)))
code+=['read stops = '+arr(terminal(w+(k,)*r) for w,k,r in samples),'read reference = '+
       arr(cols[f'a{k}r{r}'][W.index(w)] for w,k,r in samples),'read dif = other(stops,reference)',
       'prove covers(['+arr([0]*len(samples))+'],dif)']
v5,js=run('Echo',code)
assert v5['dif']==[0]*len(samples)
print('sweep vs gate calculation, identical terminal answers',len(samples))
# Native acquisition matrix for the 38 sweep maps.
census=json.loads(Path('census.json').read_text())
code=[book[0]]
for n,s in enumerate(census['orders']):
    for i in range(8):
        a=f'p{1<<i}'
        for j,c in enumerate(s):
            k=f'r{n}p{i}t{j}'
            code.append(f'{k} = turn(p{1<<(int(c)-1)},{a})')
            a=k
for k,(i,j) in enumerate(census['edges']):
    code+=['read col'+str(k)+' = '+arr(f'compare(r{n}p{i}t7,p{1<<j})' for n in range(38))]
fixed=[f'col{i}' for i in census['fixed']]
for bit in range(6):code+=['prove covers('+arr(fixed)+','+arr(i>>bit&1 for i in range(38))+')']
for name in fixed:code+=['refute covers('+arr(k for k in fixed if k!=name)+','+name+')']
vv,_=run('Identify',code)
assert [sum(vv[f'col{k}'][i]<<k for k in range(12)) for i in range(38)]==census['words']
print('matched 456 native port tests and seven-test decoder')
