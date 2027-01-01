"""Full replay regenerates native verdicts and cross-checks every Boolean column independently."""
from pathlib import Path
from collections import Counter
import os,hashlib,sys,json,re,runpy,subprocess,tempfile
assert __debug__
os.chdir(Path(__file__).resolve().parent)
full='--full'in sys.argv
md=lambda data:hashlib.sha256(data).hexdigest()
fmt=lambda d:json.dumps(d,separators=(',',':'),sort_keys=True)
src=Path('Clock.obl').read_text()
signals=json.loads(Path('wires.json').read_text())
d=json.loads(Path('traces.json').read_text())
starts=range(20)
def verify(V):
    for w,(bit,ms,hs) in signals['prefix'].items():
        for j in starts:
            u=j
            for a in w:u=d['steps'][ord(a)-65][u]
            assert V[bit][j]==u%2
            assert sum(V[y][j]<<i for i,y in enumerate(ms))==d['masks'][u//2]
            assert all(V[y][j]==(d['steps'][i][u]!=u)for i,y in enumerate(hs))
    for w,record in signals['sums'].items():
        for j in starts:
            actual={k:sum(V[col][j]<<i for i,col in enumerate(v))for k,v in record.items()}
            expected=d['stats'][d['words'].index(w)][j//2]
            assert 12-2*actual['minus']==(1-2*(j%2))*expected['issue']
            assert actual['paid']==expected['paid']
            assert actual['paid']-2*actual['paidMinus']==(1-2*(j%2))*expected['hit']
    assert all(V[f'lamp{i}']==[1]*20 for i in range(4))
decl=[(i,t)for i,t in enumerate(src.splitlines(),1)if t.startswith(('prove ','refute '))]
rewire='read returned = other(signABCABDCBDACD,blank)'
assert src.count(rewire)==1
texts={'main':src,'reverse':re.sub(r'^(prove|refute) ',lambda m:'refute 'if m[1]=='prove'else 'prove ',src,flags=re.M),
       'temporal':src.replace(rewire,'read returned = other(signABCABDCBDA,blank)'),
       'mask':src.replace('read parity = other(other(other(m0,m1),m2),m3)','read parity = other(other(other(m0,m1),m2),blank)')}
assert len(set(texts.values()))==4
def audit(label,r):
    a=r['payload']
    assert a['input']['source_sha256']==md(texts[label].encode())
    assert r['sha256']==md(fmt(a).encode())
    result=a['result'];v=result['values'];J=result['judgments']
    assert result['all_satisfied']==(label=='main')
    assert len(J)==len(decl)
    failed=[i for i,j in enumerate(J)if not j['satisfied']]
    if label=='main':
        assert not failed
        assert J[2]['evidence']['collision']==[0,1]and J[3]['evidence']['least_twin']==[0,1]
        assert [j['evidence']['num_classes']for j in J if j['head']=='compile']==[10,20,10,20]
        verify(v)
    elif label=='reverse':assert failed==list(range(len(J)))
    elif label=='temporal':assert len(failed)==1 and 'returned' in decl[failed[0]][1]
    elif label=='mask':assert len(failed)==8 and all('parity' in decl[i][1]for i in failed)
    return failed
def run(label):
    text=texts[label];script.write_text(text)
    results=[subprocess.run([binary,'run',script],capture_output=True)for _ in range(2)]
    assert results[0].stdout==results[1].stdout
    assert all(r.returncode==2*(label!='main')for r in results)
    data=json.loads(results[0].stdout)
    audit(label,data)
    p=Prog(text);fn=p.step;memo={}
    def step(dom,t,i):
        key=(id(dom),t,i)
        if key not in memo:memo[key]=fn(dom,t,i)
        return memo[key]
    p.step=step
    answers=p.run();v=data['payload']['result']['values'];J=data['payload']['result']['judgments']
    assert len(answers)==len(J)
    for k,j in enumerate(J):
        assert answers[k][:3]==(j['head'],j['mode'],j['satisfied']),(label,k,answers[k],j)
    for k,(kind,x)in p.env.items():
        if kind in ('col','num'):assert v[k]==x
    return data
f=Path('receipts.json')
if full:
    work=Path(os.environ['WORKDIR']);binary=work/'verified/target/debug/obelisk-lang'
    with tempfile.TemporaryDirectory(dir=work)as temp:
        tmp=Path(temp);script=tmp/'probe.obl';code=tmp/'ref.py'
        for line in Path('pins.txt').read_text().splitlines():
            ref,digest=line.split();raw=subprocess.check_output(['git','show',ref])
            assert md(raw)==digest
            path=ref.split(':')[1]
            if path.endswith('obl_eval2.py'):code.write_bytes(raw)
            if path.startswith('new/entropy-geometric'):assert (Path('../..')/path.split('/',2)[2]).read_bytes()==raw
        Prog=runpy.run_path(str(code))['Prog']
        data={label:run(label)for label in texts}
        if '--build'in sys.argv:f.write_text(fmt(data)+'\n')
        assert data==json.loads(f.read_text())
else:data=json.loads(f.read_text())
main=data['main']['payload']['result'];rev=data['reverse']['payload']['result']
assert main['values']==rev['values']
assert [j['evidence']for j in main['judgments']]==[j['evidence']for j in rev['judgments']]
print(len(decl),'judgments',dict(Counter(j['head']for j in main['judgments'])))
for label in texts:
    fails=audit(label,data[label])
    print(label,'unsatisfied',len(fails),fails if len(fails)<=10 else 'all')
print(len(signals['prefix'])*20,'signed prefix states from output wires checked')
print(md(f.read_bytes()),f.name)
