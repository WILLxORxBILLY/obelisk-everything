"""Replay a selected Helix variant using an explicit reconstructed import surface."""
from pathlib import Path
import os, sys, tempfile, subprocess as sp
from intake import git
from replay import require

modules={'BinarySign':'423679c9af31f1c21dd0198b08f7bac05c351bcd',
         'Continuations':'c072d86c1e84091175355c56ba21502c5378e1f2',
         'Recovery':'89592ce96ce6fb69aaff0d54aefe8effec50cb0f',
         'Obelisk':None,
         'HelixPrefix':'4607eeb8537ef75f9989736daa0882f1f53084b7',
         'HelixTail':'938e5e2c72c5bff648f23d4ee17b5c46efa63bd8'}

def replay(folder):
    require('4.36.0,' in sp.check_output(['lean','--version'],text=True),'Lean 4.36.0 required')
    for name,oid in modules.items():
        source=git('cat-file','blob',oid) if oid else b'import BinarySign\nimport Continuations\nimport Recovery\n'
        path=folder/(name+'.lean')
        path.write_bytes(source)
        print(name,oid,flush=True)
        r=sp.run(['lean','-j1','-M','8200','-o',name+'.olean',path.name],
                 cwd=folder,env=dict(os.environ,LEAN_PATH=str(folder)),capture_output=True)
        print(r.stdout.decode(errors='replace')[:3000],flush=True)
        require(r.returncode==0 and b'sorryAx' not in r.stdout and b"declaration uses 'sorry'" not in r.stdout,r.stderr[:200])
    (folder/'Check.lean').write_text('import HelixTail\n#print axioms CarbonHelixStudy.every_cyclic_sp4_splits_in_cl2\n')
    report=sp.check_output(['lean','-j1','Check.lean'],cwd=folder,env=dict(os.environ,LEAN_PATH=str(folder)))
    require(b'sorryAx' not in report and b'every_cyclic_sp4_splits_in_cl2' in report,'unexpected report')
    print(report.decode())

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        replay(Path(tmp))
