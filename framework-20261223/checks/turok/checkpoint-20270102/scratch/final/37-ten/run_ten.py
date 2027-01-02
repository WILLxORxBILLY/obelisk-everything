"""Runs the checks, in order: check_exact.py, name10.py, fast3.py, meet10.py, verify10.py.  The steered walks (steer10.py)
stop on a time limit, so they are not rerun; their outputs (walk10_*.jsonl, steer10.log) are kept and rechecked."""
import subprocess, sys
for f in ('check_exact.py','name10.py','fast3.py','meet10.py','verify10.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
