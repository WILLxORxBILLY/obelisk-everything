"""Runs, in order: level2.py, level2b.py, all448.py (about 2 minutes on 4 cores), match448.py, hits.py (about 1 minute), joint.py."""
import subprocess, sys
for f in ('level2.py','level2b.py','all448.py','match448.py','hits.py','joint.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
