"""Pinned arithmetic checks from the grid and memory lanes. Work in a clean directory."""
import sys,subprocess as sp,tempfile
from pathlib import Path
from intake import git
from replay import require

def run(folder):
    for src in ('prefix','transfer','triple'):
        code=git('show','d2233ba9fb86e2699b81d4d4b3b22f68aa03ff9e:new/track-t/passive/'+src+'.py')
        if src=='prefix':
            # Only used by the separate verify() for complete transfer stacks.
            unused=b'from repair import raw,np,smith\n'
            require(code.count(unused)==1,'changed import')
            code=code.replace(unused,b'')
        (folder/(src+'.py')).write_bytes(code)
    sp.run([sys.executable,'-I','-c',"import sys,runpy;sys.path.insert(0,'.');runpy.run_path('triple.py',run_name='__main__')"],cwd=folder,check=True)
    for item in ['reset/controls.py','reset/data/plan.json','reference/data/plan.json']:
        dest=folder/item
        dest.parent.mkdir(parents=True,exist_ok=True)
        dest.write_bytes(git('show','7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6:new/master-unification/'+item))
    sp.run([sys.executable,'-I','controls.py'],cwd=folder/'reset',check=True)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        run(Path(tmp))
