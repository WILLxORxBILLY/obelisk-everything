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
    for l in (r/'peers/manifest.tsv').read_text().splitlines():
        name,h,commit,src=l.split('\t')
        assert digest(r/name)==h and len(commit)==40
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
    py('issuer.py',d)
    check((d/'ledger.json').read_bytes(),'evidence/ledger.json')
    print('Gate stream and all resource cuts reproduced')
    for src,log in [('check','rust'),('identification','classes')]:
        call('rustfmt','--edition','2021','--check',src+'.rs')
        call('rustc','--edition=2021','-Dwarnings','-C','overflow-checks=yes','-O',src+'.rs','-o',d/src)
        out=call(d/src,*([d/'link.bin'] if src=='check' else []))
        check(out,'evidence/'+log+'.log')
        print(out.decode().strip())
    check(call('bash','lean/verify.sh'),'lean/axioms.txt')
    check(call('lean','-DwarningAsError=true','Ticket.lean',cwd=r/'consumer'),'consumer/ticket.log')
    print('Lean modules and printed dependencies match')
    for name,log in [('consumer/check','consumer/results'),('consumer/reuse','consumer/reuse'),('boundary','evidence/boundary'),
                     ('reopen','evidence/recall'),('identification','evidence/ident')]:
        check(py(name+'.py',exe),log+'.log')
        print(name,'matched')
    v=call('bash','cross.sh',exe)
    if exe=='-':assert (r/'evidence/cross.log').read_bytes().startswith(v)
    else:check(v,'evidence/cross.log')
    print('Origin and Observer cross-replay matched')
    print(py('visual/check.py',*(['--browser'] if args.browser else [])).decode().strip())
    os.environ['JOBS']=str(args.jobs)
    raw=py('native.py',exe)
    check(raw,'evidence/native.log')
    rows={s.split()[0]:s.split()[1:] for s in raw.decode().splitlines()}
    assert rows['Twin0'][9]==rows['Twin1'][9] and rows['Twin0'][11]!=rows['Twin1'][11]
    assert len({line[10] for line in rows.values()})==1 and len(rows)==6
    print(len(rows),'linked programs with one common body,',sum(int(line[7]) for line in rows.values()),'checked bits')
    print('Rebuilt source and expected checks. Historical engine not invoked.' if exe=='-' else 'Full archived interpreter replay passed.')
if __name__=='__main__':
    cli=argparse.ArgumentParser()
    mode=cli.add_mutually_exclusive_group(required=True)
    mode.add_argument('--engine',type=Path)
    mode.add_argument('--receipts-only',action='store_true')
    cli.add_argument('--jobs',type=int,default=1)
    cli.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as tmp:main(Path(tmp),cli.parse_args())
