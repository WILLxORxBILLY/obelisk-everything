"""Replay the pinned peer scripts from a clone, with no checkout of a peer branch."""
from pathlib import Path
import hashlib, subprocess, sys, tempfile
rev='729095596ed18bb4ae225567925f6ae917db65e1'
base='new/joint-acquisition-frontier/'
print(rev)
with tempfile.TemporaryDirectory() as w:
    for name in ('FOCUS.md','Reuse-rigidity.md','Aperture.md','Receipt.md','reuse-check.mjs',
                 'reuse-checks.json','verify.mjs','checks.json'):
        data=subprocess.check_output(['git','-C',sys.argv[1],'show',rev+':'+base+name])
        (Path(w)/name).write_bytes(data)
        print(hashlib.sha256(data).hexdigest(),name)
    for code,out in [('reuse-check.mjs','reuse-checks.json'),('verify.mjs','checks.json')]:
        data=subprocess.check_output(['node',code],cwd=w)
        assert data==(Path(w)/out).read_bytes()
        print('PASS',code,len(data),'bytes match',out)

rev='1cb81ff834e0b0a920099875ace8c8b3dc48a367'
print(rev)
with tempfile.TemporaryDirectory() as w:
    for name in ('Certification-gap.md','Quadratic-acquisition.md','certification-check.mjs',
                 'certification-checks.json','quadratic-check.mjs','quadratic-checks.json'):
        data=subprocess.check_output(['git','-C',sys.argv[1],'show',rev+':'+base+name])
        (Path(w)/name).write_bytes(data)
        print(hashlib.sha256(data).hexdigest(),name)
    for tok in ['certification','quadratic']:
        data=subprocess.check_output(['node',tok+'-check.mjs'],cwd=w)
        assert data==(Path(w)/(tok+'-checks.json')).read_bytes()
        print('PASS',tok,len(data),'bytes match')
