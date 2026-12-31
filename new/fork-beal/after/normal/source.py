"""Replay the pinned peer scripts from a clone, with no checkout of a peer branch."""
from pathlib import Path
import hashlib, subprocess, sys, tempfile
rev='b75db6c6541121c9947ecf9f57b0ab9d321d5cfa'
base='new/joint-acquisition-frontier/'
print(rev)
with tempfile.TemporaryDirectory() as w:
    for name in ('Holdout.md','holdout-check.mjs','holdout-checks.json'):
        data=subprocess.check_output(['git','-C',sys.argv[1],'show',rev+':'+base+name])
        (Path(w)/name).write_bytes(data)
        print(hashlib.sha256(data).hexdigest(),name)
    for code,out in [('holdout-check.mjs','holdout-checks.json')]:
        data=subprocess.check_output(['node',code],cwd=w)
        assert data==(Path(w)/out).read_bytes()
        print('PASS',code,len(data),'bytes match',out)
