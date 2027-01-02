"""Runs, in order: more.py (exact tables of 507 more codes, about 5 minutes on 4 cores), cong.py, separate.py, odds.py, mass.py."""
import subprocess, sys
for f in ('more.py','cong.py','separate.py','odds.py','mass.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
