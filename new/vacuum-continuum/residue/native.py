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
# Three settings with a shared first-argument baseline.
hs=[1<<i for i in range(8)]+[3<<i for i in range(7)]
program=[book[0]]
for i in range(8):
    program+=[f'read bit{i} = '+arr(project(h,pins)>>i&1 for h in hs)]
def mix(side,row):
    return xor(f'bit{2*j+side}' for j in range(4) if row>>j&1)
for j in range(4):
    program+=[f'read direct{j} = '+gate(f'bit{2*j}',f'bit{2*j+1}')]
    program+=[f'read dual{j} = '+gate(mix(0,[15,14,13,9][j]),mix(1,[11,9,6,12][j]))]
program+=['read settingA = other(direct0,direct2)','read settingB = other(direct0,direct1)',
          'read settingC = other(dual0,dual1)']
for i in range(3):
    program+=['prove covers([settingA,settingB,settingC,'+arr([0]*8+[1]*7)+'],'+arr((j%8)>>i&1 for j in range(15))+')']
v,js=run('Joint',program)
C=[sum(v['setting'+a][t]<<j for j,a in enumerate('ABC')) for t in range(15)]
assert len(set(C[:8]))==8 and len(set(C[8:]))==7
print('joint labels',C[:8],C[8:])
(out/'joint.json').write_text(json.dumps(C)+'\n')
# Evaluate both words over all terminal phases. Each column uses only unsigned pin values.
U='761616161616161616'
V='616161616161616167'
def cumulative(w):
    p=[0]
    for c in w:p.append(p[-1]^pins[int(c)-1])
    return p
paths=[cumulative(w) for w in [U,V]]
assert paths[0][-1]==paths[1][-1]
program=[book[0]]
cases=[(p,r,w) for p in [52,53] for r in range(p) for w in range(2)]
def val(z,side,row):
    return sum((z>>(2*j+side)&1)*(row>>j&1) for j in range(4))%2
for t in range(18):
    names=[]
    for j in range(4):
        name=f't{t}g{j}';names.append(name)
        a=[];b=[];c=[]
        for p,r,w in cases:
            lag=(17-t+r)%p
            setting={0:1,17:2,34:3}.get(lag,0)
            x,y=paths[w][t:t+2]
            l=[15,14,13,9][j] if setting==3 else 1<<j
            z=[11,9,6,12][j] if setting==3 else 1<<j
            a.append(val(x,0,l))
            c.append(val(y,0,l))
            b.append(val(y if [0,5,3,3][setting]>>j&1 else x,1,z))
        program.append('read '+name+' = '+xor([gate(arr(a),arr(b)),gate(arr(c),arr(b))]))
    program+=['read tick'+str(t)+' = '+xor(names)]
program+=['read terminal = '+xor('tick'+str(i) for i in range(18)),
          'prove covers(['+arr(p-52 for p,r,w in cases)+','+
          ','.join(arr(r>>i&1 for p,r,w in cases) for i in range(6))+','+arr(w for p,r,w in cases)+'],terminal)']
v,js=run('Terminal',program)
ans=v['terminal']
assert [cases[i][:2] for i in range(0,len(ans),2) if ans[i]!=ans[i+1]]==[(53,35)]
print('native 105-phase pair separated only at (53,35)')
