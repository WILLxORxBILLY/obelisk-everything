"""Independent evaluator and unmodified native compiler. Requires the pinned Git objects."""
import hashlib,json,os,re,runpy,subprocess,sys,tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
os.chdir(here)
assert __debug__
W=Path(os.environ['WORKDIR'])
bin=W/'verified/target/debug/obelisk-lang'
def digest(x):return hashlib.sha256(x).hexdigest()
def frozen(code):
    for entry in Path('pins.txt').read_text().splitlines():
        ref,h=entry.split()
        d=subprocess.check_output(['git','show',ref])
        assert h==digest(d)
        p=ref.split(':')[1]
        if p.endswith('obl_eval2.py'):code.write_bytes(d)
        if p.startswith('new/entropy-geometric'):assert (Path('../..')/p.split('/',2)[2]).read_bytes()==d
def nat(x):return sum(k<<i for i,k in enumerate(x))
def native(src,ids=None):
    path.write_text(src)
    r=subprocess.run([bin,'run',path],capture_output=True,cwd=tmp)
    assert r.returncode==(2 if ids or ids is None else 0),r.stderr[:300]
    ans=json.loads(r.stdout)['payload']
    assert ans['input']['source_sha256']==digest(src.encode())
    V=ans['result']['values'];judgments=ans['result']['judgments']
    refused=[k['index']for k in judgments if not k['satisfied']]
    if ids is not None:assert refused==ids
    return V,judgments,refused
def independent(src,J):
    p=Prog(src);fn=p.step;memo={}
    def step(dom,t,i):
        key=(id(dom),t,i)
        if key not in memo:memo[key]=fn(dom,t,i)
        return memo[key]
    p.step=step
    q=p.run()
    assert len(q)==len(J),(len(q),len(J))
    for x,y in zip(q,J):assert x[:3]==(y['head'],y['mode'],y['satisfied']),(x,y)
    return p
def evaluate(name):
    src=Path(name+'.obl').read_text()
    V,J,_=native(src,[])
    p=independent(src,J)
    n=len(J)
    d=json.loads(Path('tests.json').read_text())[int(name[-1])-4]
    if d['ladder']:
        for j,row in enumerate(d['ladder']):
            assert row['t']==V['test'+row['name']]
            h=J[-24+6*j+3]['evidence']['class_of']
            assert len(set(h))==20
            actual={}
            for k,u in enumerate(h):actual.setdefault(u,[0,0])[k%2]+=1
            assert list(actual.values())==row['cells']
    for k,(kind,v)in p.env.items():
        if kind in ('col','num'):assert V[k]==v
        if kind=="prof" and k not in p.atoms:assert (1<<V[k]['id']if V[k]['kind']=='port'else V[k]['coord'])==nat(v)
    # Reverse every verdict, including the claims which were originally negative.
    reverse=re.sub('^(prove|refute) ',lambda x:'prove ' if x[1]=='refute'else 'refute ',src,flags=re.M)
    A,R,refused=native(reverse,list(range(n)))
    assert A==V
    independent(reverse,R)
    assert [j['evidence']for j in J]==[j['evidence']for j in R]
    # Reverse a single sentinel in each fixture as well.
    sent=next(j['index'] for j in J if j['head']=='force' and j['evidence'].get('status')=='free')
    lines=src.splitlines(keepends=True)
    i=[i for i,l in enumerate(lines)if l.startswith(('prove ','refute '))][sent]
    lines[i]=reverse.splitlines(keepends=True)[i]
    assert native(''.join(lines),[sent])[0]==V
    print(name,n,'both engines, all judgments reversed together and isolated native sentinel',sent)
    result=dict(source=digest(src.encode()),judgments=J,reversed=refused,sentinel=sent)
    lamp='light0x0 = compare(h1,braid(e0,'
    assert src.count(lamp)==1
    wire=src.replace(lamp,lamp.replace('e0,','e1,'))
    V1,J1,bad=native(wire)
    assert V1['lamp0'][0]==0 and len(bad)==1 and J1[bad[0]]['head']=='force'
    result['miswire']=bad
    if name=='Subset6':
        key='read spinB = other(spin,m0)'
        assert src.count(key)==1
        V2,J2,bad=native(src.replace(key,'read spinB = other(spin,blank)'))
        assert V2['spinB']==V2['spin'] and sum(J2[i]['head']=='force'for i in bad)==20
        assert all(j['satisfied']for j in J2 if j['head']in ['compile','reuse'])
        result['changedTwist']=bad
        print('Flipping the selected twist keeps every compile and reuse verdict, rejects all 20 associated charge tests')
    return result
with tempfile.TemporaryDirectory(dir=W) as d:
    tmp=Path(d)
    path=tmp/'check.obl';code=tmp/'eval.py'
    frozen(code)
    Prog=runpy.run_path(str(code))['Prog']
    data={n:evaluate(n)for n in ['Subset4','Subset5','Subset6']}
    txt=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    if '--build' in sys.argv:Path('receipts.json').write_text(txt)
    assert Path('receipts.json').read_text()==txt
    print('Evidence digest',digest(txt.encode()))
