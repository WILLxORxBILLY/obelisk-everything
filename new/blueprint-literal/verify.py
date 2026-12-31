"""Rebuild the standalone snapshot in scratch without modifying the source."""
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
    assert __debug__
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    for var in ('LEAN_PATH','PYTHONOPTIMIZE','LITERAL_PROGRAMS'):os.environ.pop(var,None)
    os.environ.setdefault('CARGO_TARGET_DIR',str(tmp/'target'))
    def py(file,*args):
        return run(sys.executable,'-B',file,*args)
    for row in (root/'peers/manifest.tsv').read_text().splitlines():
        p,h,c,q=row.split('\t')
        assert hashlib.sha256((root/p).read_bytes()).hexdigest()==h and len(c)==40
    for name in ['cargo','rustc','lean',sys.executable]:print(run(name,'--version').decode().strip())
    run('cargo','fmt','--check')
    run('cargo','clippy','--all-targets','--locked','--no-deps','--','-D','warnings')
    text=run('cargo','test','--locked','--release','--','--test-threads=1','--nocapture',combined=True)
    lines=[re.sub(rb'^test [^ ]* \.\.\. ',b'',line) for line in text.splitlines(True)
           if b'exact checks' in line or b'accepts=' in line]
    same(b''.join(lines),ev/'rust.log')
    same(run('cargo','run','--release','--locked','--',tmp),ev/'costs.csv')
    for path in tmp.glob('*.obl'):same(path,root/'native'/path.name)
    assert len(list(tmp.glob('*.obl')))==12
    print('Rust charts, 1,140,671 circuit comparisons, 19 physical schedules, twelve source files passed')
    run('bash','lean/verify.sh')
    same(run('lean','-DwarningAsError=true','Plug.lean'),ev/'plug.axioms')
    print('Kernel proofs and dependency reports matched')
    exe=None
    if not a.receipts_only:
        work=a.engine.resolve()
        sp.run(['cargo','build','--release','--locked','--bin','obelisk-lang'],check=True,
               cwd=work/'w/fundamental/rust',env=dict(os.environ,CARGO_TARGET_DIR=str(work/'target')))
        exe=work/'target/release/obelisk-lang'
        same(run(exe,'dict'),root.parent/'blueprint-exterior/evidence/dictionary.json')
        print(py('ports.py',exe,tmp).decode().strip())
        for n in ['Jack','PlugLoad','Strobe']:same(tmp/(n+'.obl'),root/'native'/(n+'.obl'))
        same(tmp/'ports.json',ev/'ports.json')
    print(py('native/transport.py',exe or '--saved').decode().strip())
    print(py('triangles.py',exe or '-',tmp).decode().strip())
    for n in ['triangles.json','counts.csv']:same(tmp/n,ev/n)
    print(py('visual/check.py',*(['--browser'] if a.browser else [])).decode().strip())
    if not a.fast:
        py('machine.py',tmp)
        for n in ['ledger','words','space']:same(tmp/(n+'.csv'),ev/(n+'.csv'))
        py('space.py',tmp)
        same(tmp/'optimal.csv',ev/'optimal.csv')
        py('service.py',tmp)
        for n in ['aux','device']:same(tmp/(n+'.csv'),ev/(n+'.csv'))
        print('Route and cost ledgers reproduced, including all six interval optima')
    same(py('whole.py',exe or '-'),ev/'whole.log')
    print('All twelve single files', 'executed' if exe else 'regenerated and compared')
    same(py('audit.py'),ev/'audit.log')
    if a.chunks:
        assert exe
        py('audit.py',exe)
    print('201 native chunk receipts independently matched, including full rail images')
    print('PASS', 'receipt replay without interpreter' if not exe else 'historical evaluator',
          'with stored cost tables' if a.fast else 'and recomputed schedules')
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    mode=parser.add_mutually_exclusive_group(required=True)
    mode.add_argument('--receipts-only',action='store_true')
    mode.add_argument('--engine',type=Path)
    parser.add_argument('--fast',action='store_true')
    parser.add_argument('--browser',action='store_true')
    parser.add_argument('--chunks',action='store_true')
    with tempfile.TemporaryDirectory() as temp:main(parser.parse_args(),Path(temp))
