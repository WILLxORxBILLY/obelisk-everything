"""Builds the tables (prep.py) and runs enum3.c on every pattern up to 16 dimensions: the 12- and 14-dimensional checks
(must equal enum.c and classify3.py) and the three 16-dimensional patterns (about 13 minutes each, run in parallel)."""
import subprocess, sys, json
from concurrent.futures import ThreadPoolExecutor
subprocess.run(['gcc','-O2','-o','enum3','enum3.c'],check=True,capture_output=True)
P=['d4+d4+e8+d10+d10+d10','d4+d6+d6+d6+d12+d14','d4+d4+d4+d8+e7+e7+e7+e7','d4+e8+d10+d10+d10','d6+d6+d6+d12+d14','d4+d4+d8+e7+e7+e7+e7',
   'd6+d6+d10+d10+d10','d6+d6+d6+d6+d6+e7+e7','d4+d4+d4+d4+d6+d8+d8+d10']
def go(p):
    subprocess.run([sys.executable,'prep.py',p,p+'.bin'],check=True,capture_output=True)
    return p,subprocess.run(['./enum3',p+'.bin','-'],check=True,capture_output=True,text=True).stdout.strip()
with ThreadPoolExecutor(4) as ex:
    for p,r in ex.map(go,P):
        j=json.loads(r); print(p,j['codes'],sorted(map(int,j['A8'])),flush=True)
