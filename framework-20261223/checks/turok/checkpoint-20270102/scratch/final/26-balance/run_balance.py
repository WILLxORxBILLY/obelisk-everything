"""Runs count.py (writes balance.npz, about 5 minutes on 4 cores) and then analyse.py, in that order."""
import subprocess, sys
for f in ('count.py','analyse.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end=''); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
