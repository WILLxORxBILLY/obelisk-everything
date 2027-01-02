"""Runs, in order: build48.py (writes codes48.json), check48.py, many48.py (writes pair48.json), pair48.py."""
import subprocess, sys
for f in ('build48.py','check48.py','many48.py','pair48.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
