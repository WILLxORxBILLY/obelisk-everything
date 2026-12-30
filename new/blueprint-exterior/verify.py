"""Rebuild the delivery and check executable operations. See REPLAY.md."""
from pathlib import Path
import csv,json,sys,subprocess as sp,os,tempfile,shutil,hashlib
from xml.etree import ElementTree as ET
root=Path(__file__).resolve().parent
data=root/'evidence'
engine=Path(sys.argv[1]).resolve()
exe=engine/'target/debug/obelisk-lang'
fast=engine/'target/release/obelisk-lang'
py=sys.executable
def run(*args,cwd=root):
    return sp.check_output(args,cwd=cwd)
def check(b,p):
    if b!=p.read_bytes():
        raise ValueError('mismatched '+str(p))
def verify(work):
    assert __debug__
    os.environ.pop("PYTHONOPTIMIZE",None)
    os.environ["PYTHONDONTWRITEBYTECODE"]="1"
    dest=Path(os.environ.setdefault('CARGO_TARGET_DIR',str(work/'target'))).resolve()
    os.environ['CARGO_TARGET_DIR']=str(dest)
    bins=dest/'release'
    for e in ['rustc','cargo','lean',py]:
        print(run(e,'--version').decode().strip(),flush=True)
    pins=list(csv.DictReader((data/'peers.tsv').open(),delimiter='\t'))
    assert len(pins)==21
    for pin in pins:
        path=root.parents[1]/'verification/peers'/pin['path']
        if path.is_file():
            blob=path.read_bytes()
            assert len(blob)==int(pin['bytes']) and hashlib.sha256(blob).hexdigest()==pin['sha256']
            if 'spellings-' in path.name:
                n=int(path.stem[-1])
                for row in csv.reader((data/'ranks.csv').open()):
                    if int(row[0])==n:
                        counts=json.loads(blob)[int(row[1])-1][row[2]]
                        assert list(map(int,counts))==list(map(int,row[3:]))
    sp.run(['cargo','build','--locked','--release','--bin','obelisk-lang'],cwd=engine/'w/fundamental/rust',
           env=dict(os.environ,CARGO_TARGET_DIR=str(engine/'target')),check=True)
    check(run(exe,'dict'),data/'dictionary.json')
    check(run(fast,'dict'),data/'dictionary.json')
    sp.run(['cargo','build','--release','--locked','--bins'],check=True,cwd=root)
    sp.run(['cargo','test','--release','--locked'],check=True,cwd=root)
    sp.run(['cargo','clippy','--locked','--no-deps','--all-targets','--','-D','warnings'],check=True,cwd=root)
    result=sp.run([bins/'count'],capture_output=True,check=True)
    check(result.stdout,data/'scaling.csv')
    check(result.stderr,data/'ranks.csv')
    for name,file in [('factor','factor.csv'),('cross','cross.txt'),('product','product.jsonl')]:
        check(run(bins/name),data/file)
        print((data/file).read_text().strip() if name=='cross' else name+' reproduced',flush=True)
    # The previous fixture's independent price audit is essential to the lower bound.
    previous=root.parent/'blueprint-port'
    check(run(py,'-B',previous/'audit.py'),previous/'evidence/audit.txt')
    print('Report 06 price receipts checked',flush=True)
    os.environ['LEAN_PATH']=str(work)
    lean=['lean','-DwarningAsError=true']
    out=run(*lean,'Exterior.lean',cwd=root/'lean')
    check(out,root/'lean/Exterior.axioms.txt')
    assert b'sorryAx' not in out
    print('Lean exterior proofs and 35 theorem receipts reproduced',flush=True)
    os.environ['LEAN_PATH']=str(engine/'olean')
    native=run(py,'-B','native/check.py',engine)
    check(native,root/'native/check.log')
    print(native.decode().strip(),flush=True)
    check(run(py,'-B','circuits/pair.py'),root/'circuits/Pair.obl')
    print(run(py,'-B','circuits/pair_check.py').decode().strip())
    for name in ['Join','Pair']:
        check(run(exe,'run',root/f'circuits/{name}.obl'),data/f'{name}.json')
        cert=root/'circuits/cert'
        diag=sp.run([exe,'certify',root/f'circuits/{name}.obl',f'{name}.raw.lean'],cwd=work,capture_output=True)
        assert diag.returncode==2 and b"unknown module prefix 'StandardComplexity'" in diag.stderr
        assert diag.stderr.splitlines()[:2]==(cert/f'{name}.stderr').read_bytes().splitlines()[:2]
        raw=(work/f'{name}.raw.lean').read_bytes()
        check(raw,cert/f'{name}.raw.lean')
        assert raw.count(b'import StandardComplexity\n')==1
        check(raw.replace(b'import StandardComplexity\n',b''),cert/f'{name}.lean')
        check(run(*lean,'-DmaxRecDepth=100000','-DmaxHeartbeats=4000000',cert/f'{name}.lean',cwd=work),cert/f'{name}.log')
        print(name,'native and adjusted certificate checked',flush=True)
    images=work/'images'
    for name,file in [('replay','wire'),('six','six')]:
        check(run(py,'-B','circuits/'+name+'.py',bins,fast,images),data/(file+'.jsonl'))
        print(name+' actual native steps reproduced',flush=True)
    for path,base in [('live-push2','Push'),('live-pop2','Pop'),('boundpush','SixPush'),('boundpop','SixPop')]:
        check((images/(path+'.obl')).read_bytes(),root/'circuits'/(base+'.obl'))
    audit=run(py,'-B','circuits/audit.py')
    check(audit,data/'audit.txt')
    print(audit.decode().strip(),flush=True)
    vis=work/'visual'
    vis.mkdir()
    for name in ['build.py','page.html.in','check.py']:
        shutil.copy(root/'visual'/name,vis/name)
    shutil.copytree(data,work/'evidence')
    run(py,'-B',vis/'build.py')
    figures=sorted((root/'visual').glob('*.svg'))
    assert len(figures)==6
    for f in figures:
        ET.parse(f)
    for f in [*figures,root/'visual/index.html']:
        check((vis/f.name).read_bytes(),f)
    if '--browser' in sys.argv:
        log=run(py,'-B',vis/'check.py')
        check(log,data/'visual.txt')
        print(log.decode().strip())
    print('PASS',flush=True)
if __name__=='__main__':
    with tempfile.TemporaryDirectory() as d:
        verify(Path(d))
