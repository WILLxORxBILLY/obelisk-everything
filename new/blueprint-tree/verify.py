"""Replay Blueprint 10 using only the frozen sources and installed tools."""
from pathlib import Path
from audit import counts, matrix
import tempfile, sys, os, shutil, argparse, subprocess as sp
root = Path(__file__).resolve().parent
data = root/'evidence'
py = sys.executable


def call(*cmd, cwd=root, payload=None):
    return sp.check_output(cmd, cwd=cwd, input=payload)


def same(raw, path):
    if raw != path.read_bytes():
        raise ValueError('bytes differ '+str(path))

def verify(args, work):
    if not __debug__:
        raise RuntimeError('Assertions required')
    os.environ.pop('PYTHONOPTIMIZE', None)
    os.environ.pop('LEAN_PATH', None)
    os.environ['PYTHONDONTWRITEBYTECODE'] = '1'
    os.environ['CARGO_TARGET_DIR'] = str(Path(os.environ.get('CARGO_TARGET_DIR', work/'target')).resolve())
    for e in ['cargo', 'rustc', 'lean', py]:
        print(call(e, '--version').decode().strip())
    for cmd in [['fmt', '--check'], ['clippy', '--locked', '--no-deps', '--all-targets', '--', '-D', 'warnings'],
                ['test', '--locked', '--release', '--', '--nocapture', '--test-threads=1']]:
        sp.run(['cargo', *cmd], check=True, cwd=root)
    bank = work/'native'
    bank.mkdir()
    same(call('cargo','run','--release','--locked','--',bank),data/'costs.csv')
    for op in ['Load','Join','Split','Open']:
        same((bank/(op+'.obl')).read_bytes(),root/'native'/(op+'.obl'))
    same(counts(),data/'counts.csv')
    print('Four circuits, source costs and exact count tables regenerated')
    matrix(work)
    for name in ['Tree','Affine']:
        proof=call('lean','-DwarningAsError=true',name+'.lean',cwd=root/'lean')
        assert proof and b'sorryAx' not in proof and b'Classical.choice' not in proof
        same(proof,root/'lean'/(name+'.axioms.txt'))
        print(name,len(proof.splitlines()),'axiom reports matched')
    print(call('lean','-DwarningAsError=true','--run','GateReplay.lean',work).decode().strip())
    mutated=work/'Load.txt'
    planes=mutated.read_text().splitlines()
    i=next(i for i,p in enumerate(planes) if p.startswith('out0 '))
    planes[i]='out0 '+str(int(planes[i].split()[1])^1)
    mutated.write_text('\n'.join(planes)+'\n')
    bad=sp.run(['lean','-DwarningAsError=true','--run','GateReplay.lean',work],capture_output=True,cwd=root)
    assert bad.returncode and b'disagreement out0' in bad.stdout+bad.stderr
    print('Lean detected a flipped native output bit')
    vis=work/'visual'
    vis.mkdir()
    for f in ['build.py','page.html.in','bench.js','check.py']:
        shutil.copy(root/'visual'/f,vis)
    (work/'evidence').mkdir()
    for f in ['native.jsonl','costs.csv']:
        shutil.copy(data/f,work/'evidence')
    call(py,'-B',vis/'build.py')
    for f in [*(root/'visual').glob('*.svg'),root/'visual/index.html']:
        same((vis/f.name).read_bytes(),f)
    print('Rebuilt the offline atlas and six SVG plates')
    if args.browser:
        checks=call(py,'-B',vis/'check.py')
        same(checks,data/'visual.log')
        print(checks.decode().strip())
    if args.receipts_only:
        print('PASS for rebuild and receipts only. Historical interpreter invocation skipped.')
        return
    engine = args.engine.resolve()
    exe = engine/'target/release/obelisk-lang'
    sp.run(['cargo', 'build', '--release', '--locked', '--bin', 'obelisk-lang'],
           cwd=engine/'w/fundamental/rust', env=dict(os.environ, CARGO_TARGET_DIR=str(engine/'target')), check=True)
    same(call(exe, 'dict'), root.parent/'blueprint-exterior/evidence/dictionary.json')
    same(call(py,'-B','native/controls.py',exe),data/'controls.log')
    print('Four-port, profile type, directed-column and rail controls matched')
    logs=b''
    for stage in ['forward','cold']:
        d=work/stage
        d.mkdir()
        for name in (['Load','Join','Open'] if stage=='forward' else ['Join','Split','Open']):
            shutil.copy(bank/(name+'.obl'),d)
        if stage=='forward':
            shutil.copy(root/'native/fixtures.json',d)
        shutil.copy(root/'native/transport.py',d)
        payload=None
        if stage=='cold':
            payload=b''.join((work/'forward'/f'roots{i}.bin').read_bytes() for i in (0,1))
            assert len(payload)==138
        logs+=call(py,'-B','transport.py',exe,'.','.',stage,cwd=d,payload=payload)
        if stage=='forward':
            for i in (0,1):
                same((d/f'roots{i}.bin').read_bytes(),data/f'roots{i}.bin')
        print('Native',stage,'complete')
    same(logs,data/'native.jsonl')
    print('PASS. Reproduced every bound native receipt and both packed handoffs.')


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    group=ap.add_mutually_exclusive_group(required=True)
    group.add_argument('--engine',type=Path)
    group.add_argument('--receipts-only',action='store_true')
    ap.add_argument('--browser',action='store_true')
    with tempfile.TemporaryDirectory() as d:
        verify(ap.parse_args(),Path(d))
