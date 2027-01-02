"""Runs, in order: sample.py (fingerprints of 120 codes, about 7 minutes on 4 cores), classes.py (triple counts, about
5 minutes), lin.py, explain.py.  The code pool comes from the saved search files of section 7ab."""
import subprocess, sys
for f in ('sample.py','classes.py','lin.py','explain.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True); print(r.stdout,end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
