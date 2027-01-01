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
        if p.endswith('Comparator2.obl'):assert Path('Comparator2.obl').read_bytes()==d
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
def evaluate(name):
    src=Path(name+'.obl').read_text()
    V,J,_=native(src,[])
    p=Prog(src);q=p.run()
    assert len(q)==len(J) and all(z[2] for z in q)
    n=len(J)
    for k,(kind,v)in p.env.items():
        if kind in ('col','num'):assert V[k]==v
        if kind=="prof" and k not in p.atoms:assert (1<<V[k]['id']if V[k]['kind']=='port'else V[k]['coord'])==nat(v)
        if kind=='word':
            x,z,s=v
            assert nat(x)==int(V[k]['x'][::-1],2) and nat(z)==int(V[k]['z'][::-1],2) and s==V[k]['phase']
    # Reverse every verdict, including the claims which were originally negative.
    reverse=re.sub('^(prove|refute) ',lambda x:'prove ' if x[1]=='refute'else 'refute ',src,flags=re.M)
    A,R,refused=native(reverse,list(range(n)))
    assert A==V
    qr=Prog(reverse).run()
    assert len(qr)==n and all(not v[2]for v in qr)
    assert [j['evidence']for j in J]==[j['evidence']for j in R]
    # Reverse a single sentinel in each fixture as well.
    sent=next(j['index'] for j in J if j['head']=='force' and j['evidence'].get('status')=='free')
    lines=src.splitlines(keepends=True)
    i=[i for i,l in enumerate(lines)if l.startswith(('prove ','refute '))][sent]
    lines[i]=reverse.splitlines(keepends=True)[i]
    assert native(''.join(lines),[sent])[0]==V
    print(name,n,'both engines, all judgments reversed together and isolated native sentinel',sent)
    result=dict(source=digest(src.encode()),judgments=J,reversed=refused,sentinel=sent)
    if name=='Guard':
        key='word w17 = enact(w9,w16)'
        assert src.count(key+'\n')==1
        F,bad,idx=native(src.replace(key,'word w17 = enact(w16,w9)'))
        assert all(j!=k for j,k in zip(F['litE'],V['litE'])) and F['litU']==V['litU']
        assert all(j!=k for j,k in zip(F['zENow'],V['zENow']))
        result['reversedBirthRejected']=idx
        print('Reversed birth flips all 512 E answers and 20 E charges, untouched U. Rejected',len(idx))
    return result
with tempfile.TemporaryDirectory(dir=W) as d:
    tmp=Path(d)
    path=tmp/'check.obl';code=tmp/'eval.py'
    frozen(code)
    Prog=runpy.run_path(str(code))['Prog']
    data={n:evaluate(n)for n in ['Comparator2','Guard']}
    txt=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    if '--build' in sys.argv:Path('receipts.json').write_text(txt)
    assert Path('receipts.json').read_text()==txt
    print('Evidence digest',digest(txt.encode()))
