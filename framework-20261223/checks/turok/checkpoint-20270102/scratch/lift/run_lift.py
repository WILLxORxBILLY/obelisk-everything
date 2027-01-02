"""Runs find32.py (writes pair32.json) and then lift32.py, in that order."""
import subprocess, sys
for f in ('find32.py','lift32.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True)
    print('\n'.join(l for l in r.stdout.split('\n') if not l.startswith(('union formula','classes:','sums of','   of these','all unions','      '))),end=''); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
