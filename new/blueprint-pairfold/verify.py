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
    print('20 dependency hashes and blobs matched.')
    py('pair.py',d)
    for name in ['ledger.json','tape.bin']:check((d/name).read_bytes(),'evidence/'+name)
    check(py('-c','from emit import *;sys.stdout.buffer.write(tape(load()))'),'evidence/load.bin')
    check(py('resources.py',d),'evidence/resources.log')
    for p in ['guard.bin','guard.json']:check((d/p).read_bytes(),'evidence/'+p)
    call('rustfmt','--edition','2021','--check','check.rs')
    call('rustc','--edition=2021','-Dwarnings','-C','overflow-checks=yes','-O','check.rs','-o',d/'check')
    out=call(d/'check')
    check(out,'evidence/lattice.log')
    print(out.decode().strip())
    check(call('bash','math/replay.sh'),'math/checks.log')
    print('Exact Rust matrix, terminal fibre, residue and retention tests passed.')
    check(call('bash','lean/verify.sh').split(b'\n',1)[1],'lean/axioms.txt')
    env=dict(os.environ,LEAN_PATH=str(d))
    for i in ['Geometry','Counting','Bank','Field']:
        z=r.parent/'blueprint-sparse'/'lean'
        sp.run(['lean','-DwarningAsError=true','-R',z,'-o',d/(i+'.olean'),z/(i+'.lean')],
               cwd=r,check=True,env=env,stdout=sp.DEVNULL)
    check(sp.check_output(['lean','-DwarningAsError=true','Capture.lean'],cwd=r,env=env),'evidence/capture.log')
    print('Lean checks matched 54 walk and 5 gate dependency lines.')
    print(py('visual/check.py',*(['--browser'] if args.browser else [])).decode().strip())
    bits=flips=0
    for program,log in [('collision','collision'),('emit','native'),('phase','phase'),('guard','guard')]:
        result=py(program+'.py',exe)
        check(result,'evidence/'+log+'.log')
        rows=[line.split() for line in result.decode().splitlines()]
        if program=='collision':
            assert rows[1][1]==rows[2][1]
            flips+=int(rows[0][2])
            a=6
            tests=rows[1:]
        else:
            a=8
            tests=rows
            if program=='emit':
                assert len({t[11] for t in rows[:7]})==1
            else:assert rows[0][1]==rows[1][1] and rows[0][2]!=rows[1][2]
        bits+=sum(int(t[a]) for t in tests)
        flips+=sum(int(t[a+1]) for t in tests)
        print(program,len(rows),'sources matched')
    print(bits,'scored profile bits and',flips,'individual judgment inversions')
    if exe=='-':print('Regenerated sources and expected records. Historical interpreter omitted.')
    else:print('Archived interpreter passed. Each changed judgment rejected alone at its own index.')

if __name__=='__main__':
    cli=argparse.ArgumentParser()
    mode=cli.add_mutually_exclusive_group(required=True)
    mode.add_argument('--engine',type=Path)
    mode.add_argument('--receipts-only',action='store_true')
    cli.add_argument('--jobs',type=int,default=1)
    cli.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as tmp:main(Path(tmp),cli.parse_args())
