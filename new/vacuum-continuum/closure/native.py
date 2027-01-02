"""Native products, three comparison rows and matched Boolean costs; no signed-word literals."""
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
path=Path('Order.obl')
assert hashlib.sha256(path.read_bytes()).hexdigest()=='5a78d60be45f847dd896ee1e53dbabfbf08141df7c0cf654ebef15faed24d836'
v,_=run('Original',path.read_text().splitlines())
assert v['test']==[1,0]
prior=Path('../selection/data/Turns.obl').read_text().splitlines()
prefix=prior[:next(i for i,s in enumerate(prior) if s.startswith('case all'))]
frame=[1,2,5,34,63,69,185,209]
def actor(j):return 'p'+str(frame[j])
questions=prefix[:prefix.index('s0 = other(p1,p1)')]
for k,w in enumerate([[0,1,2,3,4,5,6,7],[2,3,0,1,4,5,6,7]]):
    other=w[1::-1]+w[2:]
    x=actor(w[0])
    def prod(u):
        v=x
        for i in u:v=f'turn({actor(i)},{v})'
        return v
    questions += [f'case q{k} = [{prod(w)},{prod(other)}]',
                  f'read a{k} = compare({x},q{k})',
                  f'read flat{k} = [0,0]',
                  f'refute covers(flat{k},a{k})',
                  f'prove force(flat{k},0,a{k},"free")',
                  f'prove force(z,0,[compare({x},{prod(w)})],1)',
                  f'prove force(z,0,[compare({x},{prod(other)})],0)']
v,js=run('Terminal',questions)
assert v['a0']==v['a1']==[1,0]
# Four independent input wires, all 16 truth rows. Costed functions in FORCE.
rows=list(product((0,1),repeat=4))
fields='left right mid tag'.split()
code=['model Prices { case 16 }']
for j,name in enumerate(fields):code.append('read '+name+' = '+arr(row[j] for row in rows))
code+=['read hit = other(left,right)',
       'read jump = other(tag,change(hit,mid))',
       'read swap = other(tag,other(change(other(left,mid),other(right,mid)),mid))']
for target in ['hit','jump','swap']:
    bank=arr(fields)
    term=arr(['right','left','tag' if target=='hit' else target,'hit'])
    code+=[('prove' if target=='hit' else 'refute')+f' build({bank},{term},0)']
    if target!='hit':code+=[f'prove build({bank},{term},1)']
v,js=run('Prices',code)
for j,(x,y,z,p) in enumerate(rows):
    assert v['jump'][j]==p^((x^y)*z)
    assert v['swap'][j]==p^((x^y)*z)^(x*y)
# Use actual production addresses in every F18 call. Values determine the adjacency below.
colors=[0]
for j in range(1,8):colors.append(colors[-1]^j)
probes=[]
for i in range(3):
    row=sum(((c>>i)&1)<<j for j,c in enumerate(colors))
    probes.append(row^(255 if row.bit_count()%2 else 0))
def fork(fail):
    code=prefix+['case all = '+arr('s'+str(i) for i in range(256))]
    for k,q in enumerate(probes):code+=[f'read f{k} = compare(s{q},all)']
    actions=[f'turn(p{frame[i]^frame[i+1]},s85)' for i in range(7)]
    code+=['case alt = '+arr(['s85']+actions)]
    for k,q in enumerate(probes):code+=[f'read c{k} = compare(s{q},alt)']
    code+=['refute covers([c0,c1],c2)','refute covers([c0,c2],c1)','refute covers([c1,c2],c0)']
    code+=[('prove' if fail else 'refute')+' covers([c0,c1],c2)']
    for j in range(3):
        code+=[f'prove covers([c0,c1,c2],{arr((k>>j)&1 for k in range(8))})']
    return code
v,js=run('Fork',fork(False))
assert js[0]['evidence']['collision']==[0,4]
run('Dropped',fork(True),[3])
panel=[sum(v[f'f{i}'][j]<<i for i in range(3)) for j in range(256)]
alt=[sum(v[f'c{i}'][j]<<i for i in range(3)) for j in range(8)]
assert [a^alt[0] for a in alt]==list(range(8))
# Replay the complete table from the earlier increment instead of replacing turns by scripted swaps.
v,js=run('Transitions',prior)
def label(s):
    x=0
    for i,a in enumerate(frame):
        if s>>i&1:x^=a
    return x
idx={label(s):s for s in range(256)}
G=[]
for j in range(256):
    nbrs=[idx[v[f'u{i}a{j}']['coord']] for i in range(7)]
    nbrs=[k for k in nbrs if k!=j]
    assert len({panel[k] for k in [j]+nbrs})==1+len(nbrs)
    G.append(nbrs)
assert sum(map(len,G))==896
(out/'bank.json').write_text(json.dumps(dict(G=G,panel=panel,probes=probes,colors=colors),sort_keys=True)+'\n')
print('J8 column labels',colors,'probe subsets',probes,'all 256 successor tests passed. Collision at 85, stay vs edge 4.')
