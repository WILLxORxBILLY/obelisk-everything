"""Runs four.py (writes four.npz) and then why4.py, in that order."""
import subprocess, sys
for f in ('four.py','why4.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end=''); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
