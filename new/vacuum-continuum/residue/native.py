"""Unsigned panel, product refreshments and pulse-code witnesses."""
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
# Compare the first input's attributed changes under opposite timings.
def calc(name,cases,first=False):
    code=[book[0]]
    for k in range(8):
        for l,W in [('x',0),('y',1)]:
            code+=[f'read {l}{k} = '+arr(project(pair[W],pins)>>k&1 for pair in cases)]
    for j in range(4):
        a,b=f'x{2*j}',f'x{2*j+1}'
        c,d=f'y{2*j}',f'y{2*j+1}'
        code+=[f'read before{j} = '+xor([gate(a,b),gate(c,b)]),
               f'read after{j} = '+xor([gate(a,d),gate(c,d)]),
               f'read tag{j} = other(before{j},after{j})']
    code+=['read pulse = '+xor(f'before{j}' for j in range(4))]
    if first:
        for j in range(3):
            code+=['prove covers([tag0,tag1,tag2],'+arr(i>>j&1 for i in range(7))+')']
    else:code+=['prove covers([x0,x1,x2,x3,x4,x5,x6,x7,y0,y1,y2,y3,y4,y5,y6,y7],pulse)']
    v,js=run(name,code)
    for i,(x,y) in enumerate(cases):
        assert sum(v[f'tag{j}'][i]<<j for j in range(4))==shape(project(x^y,pins))
    return v
v=calc('Edges',[(85,85^(3<<i)) for i in range(7)],True)
labels=[sum(v[f'tag{j}'][i]<<j for j in range(3)) for i in range(7)]
print('native labels',labels)
cases=[(x,x^(1<<j)) for x in range(256) for j in range(8)]
v=calc('Pulse',cases)
D=[v['pulse'][8*x:8*x+8] for x in range(256)]
for x in range(256):
    for i in range(8):
        assert D[x][i]^D[x^(1<<i)][i]==1
        for j in range(i):
            assert D[x][i]^D[x^(1<<i)][j]^D[x][j]^D[x^(1<<j)][i]==1
print('native square and swap tests',2048,7168)
(out/'pulse.json').write_text(json.dumps(dict(D=D,labels=labels,pins=pins))+'\n')
code=[book[0],'read finalgrade = [0,0]','read serial = '+arr([D[1][1],D[2][0]]),
      'refute covers(finalgrade,serial)','prove covers(finalgrade,serial)']
v,js=run('Lost',code,[1])
assert js[0]['evidence']['collision']==[0,1]
print('orders 12,21',v['serial'])
