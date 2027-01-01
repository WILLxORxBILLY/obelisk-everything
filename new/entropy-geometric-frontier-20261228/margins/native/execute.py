"""Compare, re-run, invert, then deliberately rewire one charge and one witness."""
from pathlib import Path
from collections import Counter
import os,hashlib,sys,json,re,runpy,subprocess,tempfile
assert __debug__
os.chdir(Path(__file__).resolve().parent)
full='--full'in sys.argv
md=lambda data:hashlib.sha256(data).hexdigest()
fmt=lambda d:json.dumps(d,separators=(',',':'),sort_keys=True)
src=Path('Margins.obl').read_text()
signals=json.loads(Path('wires.json').read_text())
panels=json.loads(Path('panels.json').read_text())
tape=json.load(open('../../cycles/data.json'))
states=json.load(open('../../rollback/ledger.json'))['node']
u=runpy.run_path('../../service/native/service.py')
def verify(V):
    for name,k in signals['G'].items():
        g=V[name];assert k==(1<<g['id']if g['kind']=='port'else g['coord'])
    for name,(g,a) in signals['S'].items():
        w=V[name];assert w['phase']==2*a
        for j in 'xz':assert w[j]==f"{u[j.upper()][g]:04b}"[::-1]
    for x in range(256):
        i=tape['X'].index(x%64);w=tape['routes'][i];a=x//128
        assert (-1)**V['answer'][x]==tape['S'][i]
        assert V['q'][x]+2*V['x5'][x]==tape['panels']['six']['F'][i]
        assert V['u'][x]+2*V['v'][x]==tape['panels']['rim']['F'][i]
        for k in range(10):
            row=states[w[:k]]
            assert V['inversion'+str(k)][x]==row['b']
            assert V['end'+str(k)][x]==row['b']^a^V['gauge'+str(k)][x]
            for j in range(8):assert V[f'view{k}p{j}'][x]==u['B'](1<<j,row['g'])
    for label,L in panels.items():
        assert V['test'+label]==[int(v['S']<0) for v in L*2+panels['00']*2]
decl=[t for t in src.splitlines()if t.startswith(('prove ','refute '))]
texts={'main':src,'reverse':re.sub(r'^(prove|refute) ',lambda m:'refute 'if m[1]=='prove'else 'prove ',src,flags=re.M),
       'sign':src.replace('read expected = other(other(other(x0,x1),x4),x5)','read expected = other(other(other(x0,x1),x4),zero)'),
       'rim':src.replace('read v = other(x2,x5)','read v = other(x4,x5)')}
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
        assert [j['evidence']['num_classes']for j in J if j['head']=='compile']==[10]
        verify(v)
    elif label=='reverse':assert failed==list(range(len(J)))
    elif label=='sign':assert len(failed)==1 and 'expected' in decl[failed[0]]
    elif label=='rim':assert failed==[65,*range(95,113),*range(114,130),137,139] and all(re.search(r'\bv\b',decl[i])for i in failed),failed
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
    toint=lambda bits:sum(z<<j for j,z in enumerate(bits))
    for k,b in signals["G"].items():assert toint(p.env[k][1])==b
    for k,(g,a)in signals["S"].items():
        x,y,z=p.env[k][1];assert (toint(x),toint(y),z)==(u["X"][g],u["Z"][g],2*a)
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
    print(label,'unsatisfied',len(fails),fails if len(fails)<len(decl) else 'all')
print(md(f.read_bytes()),f.name)
