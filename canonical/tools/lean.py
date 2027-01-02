"""Replay the exact ForceDictionary import closure or the independent algorithm proofs."""
from pathlib import Path
import os, re, shutil, subprocess as sp, sys, tempfile

repo = Path(__file__).resolve().parents[2]
base = repo/'20261222-repo-obelisk-obl-foundations'
roots = [base/'fundamental-9d56c052/lean', base/'sources/obelisk-v7/core', repo/'20261222-repo-obelisk-v6/core']
version = sp.check_output(['lean','--version'],text=True)
print(version)
chain = sys.argv[1:] == ['chain']
if ('4.15.0,' if chain else '4.36.0,') not in version:
    sys.exit('Use Lean 4.15.0 for chain or Lean 4.36.0 for dictionary')
with tempfile.TemporaryDirectory(dir=repo) as tmp:
    done = set()
    def check(module):
        if module in done:
            return
        p = Path(module.replace('.','/')+'.lean')
        src = (repo/'canonical/proofs/Chain.lean' if chain else
               next(r/p for r in roots if (r/p).is_file()))
        for dep in re.findall(r'^import (\S+)',src.read_text(),re.M):
            check(dep)
        print(module,src.relative_to(repo),flush=True)
        (Path(tmp)/p.parent).mkdir(exist_ok=True,parents=True)
        shutil.copyfile(src,Path(tmp)/p)
        r = sp.run(['lean','-DwarningAsError=true','-o',p.with_suffix('.olean'),p],
                   cwd=tmp,env={**os.environ,'LEAN_PATH':tmp},capture_output=True,text=True)
        print(r.stdout,r.stderr)
        if r.returncode or 'sorryAx' in r.stdout:
            sys.exit('Lean rejected '+module)
        done.add(module)
    check('Chain' if chain else 'ForceDictionary')
    if sys.argv[1:] == ['charge']:
        from charge_proofs import sources
        sources('dictionary',Path(tmp))
    if sys.argv[1:] in (['compass'],['prefix']):
        name,blob = ('PrefixChecked','9ce1ea35727e9bbfefa17673e03a37fc0b858c97') if sys.argv[1]=='prefix' else (
            'Compass','3b1944020d3fef5a6d8e3dc4a748afaa3011afb5')
        path=Path(tmp)/(name+'.lean')
        path.write_bytes(sp.check_output(['git','cat-file','blob',blob]))
        r=sp.run(['lean','-j1','-DmaxRecDepth=16384','-s65536',path.name],env=dict(os.environ,LEAN_PATH=tmp),
                 cwd=tmp,capture_output=True,text=True)
        print(r.stdout,r.stderr)
        if r.returncode or 'sorryAx' in r.stdout or "declaration uses 'sorry'" in r.stdout:
            sys.exit('Lean rejected '+name)
    print('PASS',len(done),'modules')
