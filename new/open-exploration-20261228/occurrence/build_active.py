"""Build the original two-end theorem from archived modules, in isolation."""
import os, re, subprocess, sys
from pathlib import Path
target = Path(sys.argv[1]).resolve()
target.mkdir(exist_ok=True,parents=True)
root = '1-obl-language/20261222-repo-obelisk-obl-foundations'
prefixes = [root+'/fundamental-9d56c052/lean/',root+'/sources/obelisk-v7/core/',
            '2-core-and-proofs/20261222-repo-obelisk-v6/core/']
base='d92abba426b55635cc47e15e88d22c280556e9bf'
paths=set(subprocess.check_output(['git','ls-tree','-r','--name-only','--full-tree',base],text=True).splitlines())
done=set()
def build(name):
    if name in done or name.split('.')[0] in ['Init','Lean','Std']:return
    path=name.replace('.','/')+'.lean'
    src=next(p+path for p in prefixes if p+path in paths)
    code=subprocess.check_output(['git','show',base+':'+src])
    for label in re.findall('^import (\\S+)',code.decode(),re.M):build(label)
    file=target/path
    file.parent.mkdir(parents=True,exist_ok=True)
    file.write_bytes(code)
    log=subprocess.check_output(['lean','-j1','-o',path[:-5]+'.olean',path],text=True,cwd=target,
        env=dict(os.environ,LEAN_PATH=str(target)),stderr=subprocess.STDOUT)
    assert 'sorryAx' not in log
    print(src)
    if name=='UnifiedDots':print(log.strip().splitlines()[-1])
    done.add(name)
try:
    build('UnifiedDots')
except subprocess.CalledProcessError as exc:
    print(exc.output)
    raise
