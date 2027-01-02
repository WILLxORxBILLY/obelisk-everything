"""Build the pinned Fork Beal panel reconstruction, then run the original conformance suite."""
import os, sys, subprocess as sp, tempfile
from pathlib import Path
tools=Path(__file__).resolve().parent
sys.path.insert(0,str(tools))
from replay import BASE, WORK, RUST, BIN, SOURCE, require
from importlib.util import spec_from_file_location, module_from_spec
spec=spec_from_file_location('panels',BASE/'proofs/standard/replay.py')
panels=module_from_spec(spec)
spec.loader.exec_module(panels)

def certify(mathlib,build):
    os.environ.pop('REPLAY_CACHE',None)
    panels.replay(mathlib,build)
    deps=sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,TMPDIR=str(build),LEAN_PATH=os.pathsep.join(
        map(str,[build,mathlib/'.lake/build/lib/lean',*deps])))
    # Only the module name is restored. The new collision predicate and
    # independent proofs come from PanelReplay, never an axiom or an empty shim.
    (build/'StandardComplexity.lean').write_text('import StandardReplay\n')
    sp.run(['lean','-j1','-DwarningAsError=true','-o','StandardComplexity.olean',
            'StandardComplexity.lean'],env=env,cwd=build,check=True)
    sp.run(['cargo','test','--locked','--test','conformance','--','--test-threads=1'],
           env=env,cwd=RUST,check=True)
    for path in sorted((SOURCE/'examples').glob('*.obl')):
        original=SOURCE/'certs'/(path.stem+'.cert.lean')
        generated=build/(path.stem+'.cert.lean')
        sp.run([BIN,'certify',path,generated],env=env,cwd=build,check=True,stdout=sp.DEVNULL)
        require(original.read_bytes()==generated.read_bytes(),path)
        print('Certificate bytes match',path.name)
    sp.run([BIN,'certify',BASE/'fixture/closure.obl',build/'Closure.lean'],
           env=env,cwd=build,check=True,stdout=sp.DEVNULL)
    print('PASS closure certificate with reconstructed panel dependency')

if __name__=='__main__':
    if len(sys.argv)!=2:
        raise SystemExit('Supply the absolute mathlib checkout after building dependencies')
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        certify(Path(sys.argv[1]).resolve(),Path(tmp))
