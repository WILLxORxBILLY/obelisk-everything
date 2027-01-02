"""Runs the exhaustive classification for the three 12-dimensional patterns (classify3.py), about 4 minutes."""
import subprocess, sys
for p in ('d4+d4+e8+d10+d10+d10','d4+d6+d6+d6+d12+d14','d4+d4+d4+d8+e7+e7+e7+e7'):
    r=subprocess.run([sys.executable,'classify3.py',p],capture_output=True,text=True); print(r.stdout,end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
