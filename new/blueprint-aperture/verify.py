"""Rebuild the release programs and proof checks without overwriting receipts."""
from pathlib import Path
import os,sys,subprocess as sp,argparse,tempfile,hashlib
r=Path(__file__).resolve().parent
os.environ['PYTHONDONTWRITEBYTECODE']='1'
def call(*args,cwd=r):
    p=sp.run(args,cwd=cwd,stdout=sp.PIPE)
    if p.returncode:
        print(p.stdout.decode(errors='replace')[-1024:])
        p.check_returncode()
    return p.stdout
def py(*args):return call(sys.executable,'-B',*args)
def check(v,p):
    assert v==(r/p).read_bytes(),p
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def main(d,args):
    if not __debug__:raise RuntimeError('Assertions required')
    for t in ['lean','rustc',sys.executable]:print(call(t,'--version').decode().strip())
    exe='-'
    if args.engine:
        e=args.engine.resolve()
        engine=e/'w/fundamental/rust'
        for name,h in [('engine','11328da14321db77901f39f51b3f7da8534894f73083539199b04ac9b8f251f8'),
          ('checker','5005309741d42fb8b5c143276f0d109e883284270c5d6c63490dce27f6bf3976')]:
            assert digest(engine/'src'/(name+'.rs'))==h
        sp.run(['cargo','build','--locked','--release','--bin','obelisk-lang'],cwd=engine,
               env=dict(os.environ,CARGO_TARGET_DIR=str(e/'target')),check=True)
        exe=e/'target/release/obelisk-lang'
        check(call(exe,'dict'),'../blueprint-exterior/evidence/dictionary.json')
    os.environ['JOBS']=str(args.jobs)
    for line in (r/'evidence/dependencies.tsv').read_text().splitlines()[1:]:
        name,h,blob,rev,path=line.split('\t')
        data=(r/name).read_bytes()
        assert hashlib.sha256(data).hexdigest()==h
        assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==blob
    print('21 local dependency hashes and Git blob IDs matched.')
    for name in ['interpreter','service']:
        call('rustfmt','--edition','2021','--check',name+'.rs')
        call('rustc','--edition=2021','-Dwarnings','-C','overflow-checks=yes','-O',name+'.rs','-o',d/name)
        out=call(d/name)
        check(out,'evidence/'+name+'.log')
        print(out.decode().strip())
    check(call('bash','lean/verify.sh'),'lean/axioms.txt')
    print('All six Lean modules and 35 theorem dependency lines matched.')
    out=py('audit/verify.py',exe)
    if exe!='-':check(out,'audit/checks.log')
    print(out.decode().strip().splitlines()[-1])
    out=py('ledger.py')
    check(out,'evidence/ledger.log')
    print(out.decode().strip())
    print(py('visual/check.py',*(['--browser'] if args.browser else [])).decode().strip())
    for program,log in [('device','native'),('minimal','minimal'),('feedback','feedback'),('controls','controls'),('monitor','rack'),('ordered','ordered')]:
        result=py(program+'.py',exe)
        check(result,'evidence/'+log+'.jsonl')
        print(program,len(result.splitlines()),'records matched')
    if exe=='-':print('Regenerated sources and expected records. Historical interpreter omitted.')
    else:print('Archived interpreter passed. 106 runs with 287 separate judgment inversions plus five refusals.')

if __name__=='__main__':
    cli=argparse.ArgumentParser()
    mode=cli.add_mutually_exclusive_group(required=True)
    mode.add_argument('--engine',type=Path)
    mode.add_argument('--receipts-only',action='store_true')
    cli.add_argument('--jobs',type=int,default=1)
    cli.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as tmp:main(Path(tmp),cli.parse_args())
