"""Replay the seven pinned theorem checks on verbatim source ranges under Lean 4.15."""
from pathlib import Path
import subprocess,sys,tempfile,hashlib
pin='a45c65e21596bb06ee8af2ed6e516bdd6a617b8d'
names=['Inevitability.count_classes','Inevitability.shorter_eq','SwitchSAT.switch_true',
       'SwitchSAT.switch_false','SwitchSAT.forced_false_iff','Realize.realize','Realize.only_invariant']
repo,lean=sys.argv[1:]
lean=Path(lean).resolve()
content=subprocess.check_output(['git','-C',repo,'show',pin+':algorithm-20261223/checks/lean/Chain.lean'])
assert hashlib.sha256(content).hexdigest()=='ce116ef3a079b01c3f645fff2633989ad91c014428bd1d9aa3be7d697fa9c4fa'
lines=content.splitlines(keepends=True)
assert content==b''.join(lines)
s=b'namespace ObeliskChain\n'+b''.join(lines[11129:11350]+lines[12734:13400])+b'end ObeliskChain\n'
s+=b''.join(('#print axioms ObeliskChain.'+name+'\n').encode() for name in names)
assert hashlib.sha256(s).hexdigest()=='5fd6df913062d9c589f7b9da1f2ce55963cddec1f658aef5db2848033357b547'
version=subprocess.check_output([lean,'--version']).decode().strip()
assert '4.15.0' in version
print(version)
print(pin,len(content),len(s))
with tempfile.TemporaryDirectory() as d:
    (Path(d)/'Pin15.lean').write_bytes(s)
    log=subprocess.check_output([lean,'-j2','-DmaxHeartbeats=4000000','Pin15.lean'],cwd=d).decode()
    assert len(log.splitlines())==len(names)
    for name,line in zip(names,log.splitlines(),strict=True):
        assert line.startswith("'ObeliskChain."+name+"' depends on axioms: [")
        assert set(line.split('[')[1].removesuffix(']').split(', '))<={'propext','Classical.choice','Quot.sound'}
    print(log,end='')
