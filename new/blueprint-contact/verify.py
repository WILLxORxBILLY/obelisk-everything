"""Blueprint 12 reproducibility. Never rewrites a receipt."""
import argparse, hashlib, os, subprocess as sp, sys, tempfile, re
from pathlib import Path
root=Path(__file__).resolve().parent
ev=root/'evidence'
def same(a,b):
    if isinstance(a,Path):a=a.read_bytes()
    assert a==b.read_bytes(),str(b)
def run(*args,combined=False):
    return sp.check_output(args,cwd=root,stderr=sp.STDOUT if combined else None)
def main(a,tmp):
    if not __debug__:raise RuntimeError("Assertions required")
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    os.environ.setdefault('CARGO_TARGET_DIR',str(tmp/'target'))
    def py(file,*args):return run(sys.executable,'-B',file,*args)
    for row in (root/'peers/manifest.tsv').read_text().splitlines():
        p,h,c,q=row.split('\t')
        assert hashlib.sha256((root/p).read_bytes()).hexdigest()==h and len(c)==40
    for name in ['cargo','rustc','lean',sys.executable]:print(run(name,'--version').decode().strip())
    os.environ.pop('CONTACT_COMPACT',None)
    os.environ.pop('TYPED_PROGRAMS',None)
    run('cargo','fmt','--check')
    run('cargo','clippy','--all-targets','--locked','--no-deps','--','-D','warnings')
    raw=run('cargo','test','--locked','--release','--','--test-threads=1','--nocapture',combined=True)
    same(b''.join(re.sub(rb'^test [^ ]* \.\.\. ',b'',s) for s in raw.splitlines(True) if any(x in s for x in [b'exact checks',b'accepts ',b'submissions',b'nondegenerate laws',b'installations,'])),ev/'rust.log')
    same(run('cargo','run','--release','--locked','--',tmp),ev/'costs.csv')
    for path in tmp.glob('*.obl'):same(path,root/'native'/path.name)
    assert len(list(tmp.glob('*.obl')))==6
    py('machine.py',tmp)
    for p in ['ledger','context','words']:same(tmp/(p+'.csv'),ev/(p+'.csv'))
    py('compact.py','--derive',tmp)
    for p in ['compact.csv','cuts.json']:same(tmp/p,ev/p)
    os.environ['CONTACT_COMPACT']='1'
    run('cargo','test','--release','--locked','--test','physical')
    del os.environ['CONTACT_COMPACT']
    print('Six arithmetic programs, ten physical schedules and direct contacts checked')
    run('rustc','--edition=2021','-O','-C','overflow-checks=yes','bridge.rs','-o',tmp/'bridge')
    same(run(tmp/'bridge'),ev/'bridge.csv')
    same(py('moments.py'),ev/'moments.log')
    print('Two bridge counts and calibration checks agree')
    run('bash','lean/verify.sh')
    print('Strict Lean proofs and axiom reports matched')
    print(py('visual/check.py',*(['--browser'] if a.browser else [])).decode().strip())
    exe='-'
    if a.engine:
        work=a.engine.resolve()
        sp.run(['cargo','build','--release','--locked','--bin','obelisk-lang'],check=True,
               cwd=work/'w/fundamental/rust',env=dict(os.environ,CARGO_TARGET_DIR=str(work/'target')))
        exe=work/'target/release/obelisk-lang'
        same(run(exe,'dict'),root.parent/'blueprint-exterior/evidence/dictionary.json')
    same(py('witness.py',exe),ev/'witness.log')
    runs={}
    for s in ['echo','couple','small','live','compact']:
        log=py(('access' if s=='live' else s)+'.py','-')
        same(log,ev/(s+'.log'))
        for line in log.decode().splitlines():
            name,*rest=line.split()
            runs[name]=rest
        print(s,len(log.splitlines()),'receipts rebuilt')
    assert {p.name for p in (root/'native/live').iterdir()}=={s+'.obl.xz' for s in runs} and len(runs)==24
    for i,j in [('Split','SplitAlt'),('Small','SmallShift'),('OpenUndo','OpenUndoAlt'),('IndexStd','IndexShift')]:
        assert runs[i][8]==runs[j][8] and runs[i][7]!=runs[j][7]
    if exe!='-':
        import lzma,json,concurrent.futures
        def check(name):
            info=runs[name]
            digest=lambda b:hashlib.sha256(b).hexdigest()
            raw=lzma.decompress((root/'native/live'/(name+'.obl.xz')).read_bytes())
            path=tmp/(name+'.obl')
            path.write_bytes(raw)
            rec=json.loads(run(exe,'run',path))['payload']
            assert rec['input']['source_sha256']==info[7]==digest(raw)
            assert rec['result']['all_satisfied']
            outputs={key:rec['result']['values'][key] for key in re.findall(r'^read (\w+) =',raw.decode(),re.M)}
            assert sum(map(len,outputs.values()))==int(info[6])
            assert digest(json.dumps(outputs,sort_keys=True).encode())==info[9]
            path.unlink()
            return name
        with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
            for name in pool.map(check,sorted(runs,key=lambda name:-int(runs[name][2]))):
                print('Historical interpreter passed',name,flush=True)
    print('Turns, profile sums, audit bits',*[sum(int(v[i]) for v in runs.values()) for i in [2,3,6]])
    print('Receipt replay only. No new interpreter run.' if exe=='-' else 'Fresh interpreter run verified.')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    mode=p.add_mutually_exclusive_group(required=True)
    mode.add_argument('--engine',type=Path)
    mode.add_argument('--receipts-only',action='store_true')
    p.add_argument('--jobs',type=int,default=1)
    p.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as d:main(p.parse_args(),Path(d))
