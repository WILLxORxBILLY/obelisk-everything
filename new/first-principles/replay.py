"""Check the example's Lean proofs. Use the bundled sources or the sibling checkout."""
import hashlib, os, re, subprocess, tempfile
from pathlib import Path

root = Path(__file__).resolve().parent
commit = '5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d'
if 'version 4.36.0,' not in subprocess.check_output(['lean','--version'],text=True):
    raise RuntimeError('This example uses Lean 4.36.0')
with tempfile.TemporaryDirectory() as tmp:
    obj = Path(tmp)
    env = dict(os.environ, LEAN_PATH=tmp)
    entries = [line.split() for line in (root/'modules.txt').read_text().splitlines()]
    for module, path, digest in entries + [['OnePair','',''],['ZeroBudget','','']]:
        rel = Path(*module.split('.')).with_suffix('.lean')
        bundled = root/'sources'/rel if path else root/rel
        data = bundled.read_bytes() if bundled.exists() else subprocess.check_output(
            ['git','show',commit+':'+path],cwd=root)
        if path and hashlib.sha256(data).hexdigest()!=digest:
            raise RuntimeError(f'Input mismatch for {path}')
        (obj/rel).parent.mkdir(exist_ok=True,parents=True)
        (obj/rel).write_bytes(data)
        strict = [] if path else ['-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000']
        run = subprocess.run(['lean',*strict,'-o',str(rel.with_suffix('.olean')),str(rel)],
            cwd=tmp,env=env,capture_output=True,text=True)
        report = run.stdout+run.stderr
        if run.returncode or 'sorryAx' in report or 'declaration uses' in report:
            raise RuntimeError(report)
        for axes in re.findall(r'depends on axioms: \[([^\]]*)\]',report):
            if set(axes.split(', '))-{'propext','Classical.choice','Quot.sound'}:
                raise RuntimeError(axes)
        print(module, 'OK',flush=True)
        if not path:
            print(report)
