"""Original Swift core, following Report 22's pinned build wrapper."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from verify import *
from pathlib import Path
repo,swift=(Path(a).absolute()for a in sys.argv[1:3])
def sha(b):return hashlib.sha256(b).hexdigest()
commit='b2f02922558bfaf4bf1c8ac11f0aa12c6337d578'
core='3-studies/apps-and-tools/earlier/obelisk-core/Sources/'
def build(w):
    pins={'Finite':'23f6d516f84d2997aeff772179c8a9ba2c2ccae80161f2b68028d7bcd802ab85',
          'Sign':'712dac10d13c071b79f8f93a4f8afd4fc1f7c6d2705c9fc30d47084f534c4a82',
          'Wire':'c3cf087b51ef97e2056c79a4d9e3ffb7c1c4ddec9146b0dd041216d4f49ab9f2'}
    for k,h in pins.items():
        f=k+'.swift'
        orig=subprocess.check_output(['git','-C',repo,'show',commit+':'+core+f])
        assert sha(orig)==h
        if k=='Wire':
            assert orig.count(b'Darwin')==2
            orig=orig.replace(b'Darwin',b'Glibc')
        (w/f).write_bytes(orig)
        print('source',k,h)
    (w/'main.swift').write_text("""let frames = Frames()
while let line = try frames.next() {
    var input = Parser(line)
    let v = try input.parse()
    if CommandLine.arguments.count > 1 { print(try applyDecision(v, Budget()).json) }
    else { print(try finite(v, Budget()).json) }
}
""")
    env=dict(os.environ,TMPDIR=str(w))
    print(subprocess.check_output([swift,'--version'],env=env).decode().strip())
    subprocess.run([swift,'-use-ld=bfd','-warnings-as-errors','Finite.swift','Sign.swift',
                    'Wire.swift','main.swift','-o','core'],cwd=w,check=True,env=env)
    return w/'core'

def request(tool):
    cases={
        'old':dict(records=F,targets=q,actions=list(zip(*N)),probes=[[int(x in v)for v in L]for x in V]),
        'new':dict(records=Q[0],targets=q,actions=list(zip(*N))),
        'compressed':dict(records=labels(zip(G,Z)),targets=q,actions=list(zip(*N)))
    }
    def batch(xs,*args):
        s=''.join(json.dumps(x,separators=(',',':'))+'\n'for x in xs)
        r=subprocess.check_output([tool,*args],input=s.encode())
        assert r==subprocess.check_output([tool,*args],input=s.encode())
        return [json.loads(x)for x in r.splitlines()]
    result=batch(cases.values())
    save('swift.json',dict(requests=cases,results=result))
    jobs=[];expect=[]
    def run(program,inputs,expected):
        jobs.append(dict(program=program,ids=inputs));expect.append(dict(outputs=expected))
    for (k,x),a in zip(cases.items(),result):
        mem=a['memory'];u=mem['ids']
        print(k,mem['states'],'initial',a['current'].get('collision'),'final',mem['target'].get('collision'))
        assert u==(F if k=='old'else q)
        run(mem['observe'],u,x['records'])
        for prog,d in zip(mem['actions'],x['actions'],strict=True):
            run(prog,u,[u[i]for i in d])
        if k=='old':
            assert a['current']['collision']==mem['target']['collision']==[4,119]
            r=a['repair'];print('optimal repair',r['minimum'],r['probes'],r['optimal_count'])
            assert (r['minimum'],r['probes'],r['optimal_count'])==(2,[0,5],1)
            assert r['record_ids']==q
            run(r['decoder'],q,q)
        else:run(mem['target']['decoder'],q,q)
    assert batch(jobs,'apply')==expect
    print(len(jobs),'decision graphs',len(jobs)*len(P),'outputs twice')
with tempfile.TemporaryDirectory()as scratch:request(build(Path(scratch)))
