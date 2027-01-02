"""Recheck the charge supplement in separate namespaces. See REPLAY.md."""
import json
import os
from pathlib import Path
import subprocess as sp
import sys
import tempfile

from intake import git, ROOT
from replay import require
from recheck import verify

PROOFS = ROOT/'canonical/proofs'
PINS = json.loads((PROOFS/'charge.json').read_bytes())

def check(path, root, extra=(), compile_module=False):
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [root, *extra])))
    module = root/path.name
    if path != module:
        module.write_bytes(path.read_bytes())
    cmd = ['lean','-j2','-DmaxRecDepth=16384','-s65536']
    if compile_module:
        cmd += ['-o',module.with_suffix('.olean').name]
    r = sp.run(cmd+[module.name], cwd=root, env=env, capture_output=True)
    require(r.returncode==0 and b'sorryAx' not in r.stdout
            and b"declaration uses 'sorry'" not in r.stdout, (module,r.stdout[:800],r.stderr[:200]))
    print('PASS',module.name,flush=True)

def sources(group, root, extra=()):
    for name,oid in PINS[group].items():
        path = root/(name+'.lean')
        path.write_bytes(git('cat-file','blob',oid))
        check(path,root,extra)

def run(mathlib):
    with tempfile.TemporaryDirectory() as d:
        root=Path(d)
        if mathlib is None:
            require('4.15.0,' in sp.check_output(['lean','--version'],text=True),'expected Lean 4.15')
            sources('standard',root)
            check(PROOFS/'TensorCharge.lean',root)
            check(PROOFS/'ProductClause.lean',root)
            return
        spec=root/'fusion.json'
        spec.write_text(json.dumps(PINS['fusion']))
        verify(mathlib,spec,root/'fusion')
        extra=[mathlib/'.lake/build/lib/lean',*sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))]
        # Later Flow and Chern are separate variants, never replacements for
        # the modules used to establish Assembly and NineLink.
        sources('supplement',root,[root/'fusion',*extra])
        for name in ('Join','JoinLater','PlaceKeeps','Weave','ComesBack','NobodyGoes','AloneCosts','SameAgain','AllOrNone','GetsHeavy','NothingLost'):
            check(PROOFS/'framework'/(name+'.lean'),root,extra,compile_module=True)

if __name__=='__main__':
    run(Path(sys.argv[1]).resolve() if len(sys.argv)>1 else None)
