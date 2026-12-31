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
    check(py('checknative.py',exe),'evidence/upstream.log')
    print('Original packet, Git blob receipts and peer reproducibility matched')
    for f in ['bank','read']:
        call('rustfmt','--edition','2021','--check',f+'.rs')
        call('rustc','--edition=2021','-C','overflow-checks=yes','-Dwarnings','-O',f+'.rs','-o',d/f)
        raw=call(d/f)
        check(raw,'evidence/'+f+'.log')
        print(raw.decode().strip())
    check(call('bash','lean/verify.sh'),'lean/axioms.txt')
    check(call('lean','-DwarningAsError=true','aggregate/Last.lean'),'aggregate/last.txt')
    print('Lean 7+1 modules checked with 35+6 dependency lines')
    for f,z in [('emit','native'),('terminal','terminal'),('survey','survey'),('bus','bus')]:
        v=py(f+'.py',exe)
        check(v,'evidence/'+z+'.jsonl')
        print(f,len(v.splitlines()),'sources matched')
    v=py('adversary/verify.py',exe)
    assert v==(r/'adversary/checks.log').read_bytes().split(b'native ',1)[0] if exe=='-' else v==(r/'adversary/checks.log').read_bytes()
    print('Rank-six defect circuits matched')
    for f,z in [('ledger','ledger'),('information','retention')]:
        v=py(f+'.py')
        check(v,'evidence/'+z+'.log')
        print(v.decode().strip())
    print(py('visual/check.py',*(['--browser'] if args.browser else [])).decode().strip())
    if exe=='-':print('Omitted historical interpreter and negative executions.')
    else:print('Cold-compatible native runs. 115 new jobs + Panel + 3 archived sources. 364 isolated inversions.')

if __name__=='__main__':
    cli=argparse.ArgumentParser()
    mode=cli.add_mutually_exclusive_group(required=True)
    mode.add_argument('--engine',type=Path)
    mode.add_argument('--receipts-only',action='store_true')
    cli.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as tmp:main(Path(tmp),cli.parse_args())
