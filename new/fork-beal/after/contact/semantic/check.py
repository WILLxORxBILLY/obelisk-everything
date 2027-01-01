"""Report 20, signed-word boundary. No network, no checkout mutation."""
import hashlib, itertools, json, os, re, subprocess as sp, sys, tempfile
from pathlib import Path

here = Path(__file__).resolve().parent
src = '4c81047f170bcc0ee74dfa3381156a393cdfd3c2'
lang = '3c7ccfe4f8a025c30eb146bb9a4a9d58c10a84fb'
base = '1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/'
core = '2-core-and-proofs/20261222-repo-obelisk-v6/core/'

def digest(data):
    return hashlib.sha256(data).hexdigest()

def verify_sources(repo):
    def fetch(path, pin=src):
        return sp.check_output(['git','-C',repo,'show',pin+':'+path])
    for name in ['checker','engine','dictionary']:
        doc = fetch(base+'rust/src/'+name+'.rs')
        print(name+'.rs',digest(doc))
    for name in ['WORDS','DERIVATION']:
        doc = fetch('obl-20261223/'+name+'.md',lang)
        print(name+'.md',digest(doc))
        if name == 'WORDS':
            words = re.findall(rb"^## ([0-9]+)\. "+bytes([96])+rb"([a-z_]+)"+bytes([96]),doc,re.M)
            assert len(words)==32
            table = (here/'README.md').read_bytes()
            for i,(num,word) in enumerate(words,1):
                assert int(num)==i and b'| '+num+b' | '+word+b' |' in table
    return fetch

def build(fetch,math,tmp):
    assert '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' in sp.check_output(['lean','--version']).decode()
    assert sp.check_output(['git','-C',math,'rev-parse','HEAD']).decode().strip()=='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
    paths=[tmp,math/'.lake/build/lib/lean',*sorted((math/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths)))
    modules={}
    def visit(name):
        if name in modules or name.split('.')[0] in ('Mathlib','Init','Std','Lean'):
            return
        path=name.replace('.','/')+'.lean'
        data=fetch((core if '.' in name else base+'lean/')+path)
        for dep in re.findall(r'^(?:public )?import ([\w.]+)',data.decode(),re.M):
            visit(dep)
        modules[name]=data
    visit('ForceDictionary')
    assert len(modules)==20
    print(len(modules),'pinned Lean imports',digest(b''.join(modules.values())))
    modules['WordBoundary']=(here/'WordBoundary.lean').read_bytes()
    for name,data in modules.items():
        file=Path(name.replace('.','/')+'.lean')
        (tmp/file).parent.mkdir(parents=True,exist_ok=True)
        (tmp/file).write_bytes(data)
        cmd=['lean','-j2','-o',file.with_suffix('.olean')]
        if name=='WordBoundary':
            cmd+=['-DwarningAsError=true']
            assert not re.search(rb'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',data)
        run=sp.run([*cmd,file],cwd=tmp,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
        assert run.returncode==0, (name, run.stdout[:2000])
    assert run.stdout==(here/'WordBoundary.log').read_bytes()
    assert b'sorryAx' not in run.stdout and run.stdout.count(b'WordBoundary.')==5
    print('WordBoundary.lean passed, 5 dependency reports')

def generate():
    lines=['model SignProbe { case 16 }','unit = word("iI")','leftZ = word("Z")','rightX = word("X")']
    pfx=['','i','-','-i']
    cols=['hi','lo','xx','zz']
    def vector(items): return '['+','.join(items)+']'
    def names(stem): return vector(stem+str(i) for i in range(16))
    for i in range(16):
        lit=pfx[i>>2]+'IXZJ'[i%4]
        lines.extend([f'w{i} = word("{lit}")',
            f'hi{i} = enact(w{i},"sign")',
            f'lo{i} = other(hi{i},enact(enact(w{i},unit),"sign"))',
            f'xx{i} = other(hi{i},enact(enact(leftZ,w{i}),"sign"))',
            f'zz{i} = other(hi{i},enact(enact(w{i},rightX),"sign"))'])
    lines.append('case bank = '+names('w'))
    for c in cols: lines.append(f'read {c} = '+names(c))
    record=vector(cols)
    lines.append('prove covers('+record+', '+vector(map(str,range(16)))+')')
    for c in cols:
        lines.append('refute covers('+vector(k for k in cols if k!=c)+','+c+')')
    lines+=['prove force(hi,1,hi,1)',
            'refute force(xx,1,hi,1)',
            'prove reuse(bank,'+record+',[enact("dual"),enact("inv"),enact(rightX)])',
            'refute reuse(bank,hi,[enact("dual")])']
    return '\n'.join(lines)+'\n'


def native(binary,tmp):
    lit=generate()
    assert lit==(here/'Readout.obl').read_text()
    def run(text):
        file=tmp/'probe.obl'
        file.write_text(text)
        return sp.run([binary,'run',file],cwd=tmp,capture_output=True)
    lines=lit.splitlines()
    tests=[i for i,s in enumerate(lines) if s.startswith(('prove ','refute '))]
    for k in range(-1,len(tests)):
        copy=lines.copy()
        if k>=0:
            i=tests[k]
            copy[i]=('refute ' if copy[i].startswith('prove ') else 'prove ')+copy[i].split(' ',1)[1]
        text='\n'.join(copy)+'\n'
        out=run(text)
        assert out.returncode==(0 if k<0 else 2),out.stderr
        payload=json.loads(out.stdout)['payload']
        assert payload['input']['source_sha256']==digest(text.encode())
        result=payload['result']
        js=result['judgments']
        assert len(js)==len(tests)
        assert [j['index'] for j in js if not j['satisfied']]==([] if k<0 else [k])
        assert result['all_satisfied']==(k<0)
        values=result['values']
        for i in range(16):
            assert values[f'w{i}']==dict(kind='word',phase=i>>2,sign=i>>3,x=str(i&1),z=str(i>>1&1))
        for key,pos in [('hi',3),('lo',2),('xx',0),('zz',1)]:
            assert values[key]==[i>>pos&1 for i in range(16)]
        assert js[8]['evidence']['colliding_states']==[0,3]
    print('Readout.obl',digest(lit.encode()),len(tests),'judgments and single reversals')
    alias=(here/'Alias.obl').read_text()
    for k in [-1,0,1]:
        text=alias if k<0 else alias.replace('prove ','refute ',1) if k==0 else alias.replace('refute ','prove ',1)
        out=run(text)
        assert out.returncode==(0 if k<0 else 2),out.stderr
        payload=json.loads(out.stdout)['payload']
        assert payload['input']['source_sha256']==digest(text.encode())
        js=payload['result']['judgments']
        assert len(js)==2 and js[0]['evidence']['status']=='reusable'
        assert js[1]['evidence']=={'action_index':0,'colliding_cases':[0,1],'reason':'backward_collision'}
        assert [j['index'] for j in js if not j['satisfied']]==([] if k<0 else [k])
    missing=run(alias.split('\nprove ')[0]+'\nrefute reuse(bank,voice,[enact(b)])\n')
    assert missing.returncode==2 and b'Word CaseDomain not closed under multiplication' in missing.stderr
    print('Alias.obl',digest(alias.encode()),'2 judgments and single reversals, missing target rejected')
    errors={
        'branch([1],a,b)': 'cannot interpret Word',
        'word(bit(1))': 'expects string or Word',
        'produce(a,b)': 'expects Port/Profile',
        'other(a,b)': 'cannot interpret Word',
        'compose(a,b)': 'expects two 2-end Line',
        'turn(a,b)': 'expects Port/Profile',
    }
    for expr,reason in errors.items():
        out=run('model Bad { port [s,t] compare = [[0,1],[1,0]] case 1 }\na = word("X")\nb = word("Z")\nc = '+expr+'\n')
        assert out.returncode==2 and reason in out.stderr.decode()
    print(len(errors),'invalid conversions rejected by checker or evaluator')

def finite(n,r):
    # Direct closure in the finite function group. Grade first, phase high.
    m=1<<n
    g=m*m
    words=range(g*4)
    def mul(a,b):
        crossing=((a//m)&b&(m-1)).bit_count()
        return ((a^b)%g)+g*((a//g+b//g+2*crossing)%4)
    def dual(a):
        x,z=a%m,(a//m)%m
        return z+x*m+g*((a//g+2*(x&z).bit_count())%4)
    assert all(dual(mul(a,b))==mul(dual(a),dual(b)) for a in words for b in words)
    for a in words:
        hi=a//(2*g)
        phase=hi*2+(hi^(mul(a,g)//(2*g)))
        x=sum((hi^(mul(m<<k,a)//(2*g)))<<k for k in range(n))
        z=sum((hi^(mul(a,1<<k)//(2*g)))<<k for k in range(n))
        assert a==phase*g+x+m*z
        # Diagnostic control fixture, direct I/C selectors do not exist in native .obl.
        out=0
        for k in range(n):
            if x>>k&1: out=mul(out,1<<k)
        for k in range(n):
            if z>>k&1: out=mul(out,dual(1<<k))
        if phase&1: out=mul(out,g)
        if phase&2: out=mul(out,mul(g,g))
        assert out==a
    shifts=[bytes([mul(y,x) for y in words]+list(range(len(words),256))) for x in words]
    generators=[shifts[g],*[shifts[1<<i] for i in range(2*n)]]
    # Each right multiplication is a permutation. Dual pushes through all generators.
    args=list(itertools.product(words,repeat=r))
    variables=[tuple(shifts[f(row[i])] for row in args) for i in range(r) for f in (int,dual)]
    identity=bytes(len(args))
    seen={identity}
    queue=[identity]
    while queue:
        word=queue.pop()
        for right in generators:
            image=word.translate(right)
            if image not in seen:
                seen.add(image)
                queue.append(image)
        for maps in variables:
            image=bytes(row[a] for row,a in zip(maps,word))
            if image not in seen:
                seen.add(image)
                queue.append(image)
    assert len(seen)==4**(n+1)*8**r*2**(2*n*r+r*(r-1))
    print('width',n,'parameters',r,'distinct complete response tables',len(seen))

if __name__=='__main__':
    repo,binary,math=(Path(s).resolve() for s in sys.argv[1:])
    fetch=verify_sources(repo)
    with tempfile.TemporaryDirectory() as folder:
        tmp=Path(folder)
        native(binary,tmp)
        for n,r in [(1,1),(2,1),(1,2)]: finite(n,r)
        build(fetch,math,tmp)
