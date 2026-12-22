import subprocess, sys, itertools
from concurrent.futures import ThreadPoolExecutor
def run(args):
    out=subprocess.run(["./c5"]+args+["quiet=1"],capture_output=True,text=True).stdout.split()
    d=dict(kv.split("=") for kv in out); return d
base=sys.argv[1].split(); grid=[dict(kv.split("=") for kv in g.split(",")) for g in sys.argv[2].split(";")]
def job(g):
    a=base+[f"{k}={v}" for k,v in g.items()]; d=run(a); return g,d
with ThreadPoolExecutor(max_workers=3) as ex:
    for g,d in ex.map(job,grid):
        print(g, d['status'], d['outside_total'], 'swing_rel', d['swing_rel'], flush=True)
