"""Runs the checks on the saved pair, in order: meet.py (reads the saved search files, writes match48.json), match48.py, roots48.py.
The searches themselves (steer.py, roam.py) stop on a time limit, so they are not rerun; their outputs are kept."""
import subprocess, sys
for f in ('meet.py','match48.py','roots48.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f],capture_output=True,text=True)
    print('\n'.join(l for l in r.stdout.split('\n') if not l.startswith(('union formula','classes:','sums of','   of these','all unions','      '))),end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
