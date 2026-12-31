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
    py('machine.py',d)
    for name in ['ledger.json','tape.bin']:check((d/name).read_bytes(),'evidence/'+name)
    print('Reproduced fixed register instructions and resource ledger.')
    check(call('bash','lean/verify.sh'),'lean/axioms.txt')
    print('Lean components, warning checks and 42 dependency lines passed.')
    check(call('bash','moments/verify.sh'),'moments/checks.log')
    print('All ranks and sparse decoder checks matched.')
    call('rustfmt','--edition','2021','--check','check.rs')
    call('rustc','--edition=2021','-Dwarnings','-C','overflow-checks=yes','-O','check.rs','-o',d/'check')
    out=call(d/'check',d/'tape.bin','evidence/decoder.bin')
    check(out,'evidence/rust.log')
    print(out.decode().strip())
    print(py('visual/check.py',*(['--browser'] if args.browser else [])).decode().strip())
    check(py('placement.py',d/'linked.bin'),'evidence/placement.log')
    call('rustfmt','--edition','2021','--check','installed.rs')
    call('rustc','--edition=2021','-Dwarnings','-C','overflow-checks=yes','-O','installed.rs','-o',d/'installed')
    test=call(d/'installed',d/'linked.bin')
    check(test,'evidence/installed.log')
    print(test.decode().strip())
    total,bits,flips=0,0,0
    for test,index in [('cuts',4),('native',10),('extra',6),('bridge',4)]:
        raw=py(test+'.py',exe)
        check(raw,'evidence/'+test+'.log')
        rows=[x.split() for x in raw.decode().splitlines()]
        total+=len(rows)
        bits+=sum(int(t[index]) for t in rows)
        flips+=sum(int(t[index+1]) for t in rows)
        print(test,len(rows),'programs',sum(int(t[index]) for t in rows),'audited output bits')
        if test=='native':
            core={t[0]:t[13] for t in rows}
            assert len({core[k] for k in ('Twin0','Twin1','Wide','Silent','Singular','Off')})==1
        if test=='bridge':assert rows[0][9]==rows[1][9]
    print(total,'programs,',bits,'audited output bits and',flips,'individual polarity controls')
    if exe=='-':print('Source bytes and expected results regenerated. Historical interpreter omitted.')
    else:print('Archived interpreter passed. Every changed judgment rejected alone at its own index.')

if __name__=='__main__':
    cli=argparse.ArgumentParser()
    mode=cli.add_mutually_exclusive_group(required=True)
    mode.add_argument('--engine',type=Path)
    mode.add_argument('--receipts-only',action='store_true')
    cli.add_argument('--jobs',type=int,default=1)
    cli.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as tmp:main(Path(tmp),cli.parse_args())
