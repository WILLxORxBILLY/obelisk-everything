"""Builds the tables (prep.py) and runs the C search (enum.c) on the 12- and 14-dimensional patterns; about 1 minute.
The 16-dimensional runs take more than half an hour each and are not part of this rerun."""
import subprocess, sys
subprocess.run(['gcc','-O2','-o','enum','enum.c'],check=True,capture_output=True)
for p in ('d4+d4+e8+d10+d10+d10','d4+d6+d6+d6+d12+d14','d4+d4+d4+d8+e7+e7+e7+e7','d4+e8+d10+d10+d10','d6+d6+d6+d12+d14','d4+d4+d8+e7+e7+e7+e7'):
    subprocess.run([sys.executable,'prep.py',p,p+'.bin'],check=True,capture_output=True)
    r=subprocess.run(['./enum',p+'.bin'],check=True,capture_output=True,text=True); print(p,r.stdout.strip(),flush=True)
