"""Runs the three stage-3 scripts in order: stage3.py writes the tables that compare3.py and standard3.py read."""
import subprocess, sys
for f in ('stage3.py','compare3.py','standard3.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end=''); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
