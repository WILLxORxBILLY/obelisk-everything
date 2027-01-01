"""Delete historical cases and earlier logic before invoking the generators."""
import tempfile,os,json,shutil,subprocess as sp,sys
from pathlib import Path
s=Path(__file__).resolve().parents[1];p=s.parent/'blueprint-derive'
with tempfile.TemporaryDirectory() as w:
    a=Path(w)/'new'/s.name;b=a.parent/p.name
    for r in ('compiler','guard','generated','evidence','native'):(a/r).mkdir(parents=True,exist_ok=True)
    for r in ('compiler','generated','evidence'):(b/r).mkdir(parents=True,exist_ok=True)
    for x in (s/'compiler').iterdir():
        if x.is_file():shutil.copyfile(x,a/'compiler'/x.name)
    for r in ['guard/build.py','guard/lower.py']:shutil.copyfile(s/r,a/r)
    for r in ['compiler/gate.in','compiler/tools25.py','compiler/circuits.py']:shutil.copyfile(p/r,b/r)
    src=(p/'generated/service.rs').read_text().split('// Bank and signed section')[0]
    # Preserve bank semantics and socket permissions, hide axes, table and old circuit.
    (b/'generated/service.rs').write_text(src[:src.index('const H:')]+'const H: REMOVED\n'+src[src.index('const PAIRS:'):])
    cfg=json.loads((p/'contract.json').read_text())
    (b/'contract.json').write_text(json.dumps({k:cfg[k] for k in ('roots','form')}))
    paths=json.loads((p/'evidence/installation.json').read_text())['paths']
    (b/'evidence/installation.json').write_text(json.dumps(dict(paths={t:{k:v[k] for k in ('path','slots')} for t,v in paths.items()})))
    env=dict(os.environ,DEST=str(a),GUARD=str(a/'guard/run'),PYTHONDONTWRITEBYTECODE='1')
    for task in [('guard/build.py','--synthesize-only','--out',a/'guard/run'),('compiler/synthesize.py',),('compiler/emit.py',)]:
        sp.check_output([sys.executable,'-B',*task],cwd=a,env=env)
    for path in ['guard/run/generated.rs','guard/run/export.json','generated/service.rs','generated/wire.py','generated/wire.rs','native/Join.obl','native/Compose.obl','evidence/compose.json']:
        assert (s/path).read_bytes()==(a/path).read_bytes(),path
    print('No case bank, profiles, prior controller, old circuit or factor classes. Eight outputs matched byte for byte.')
