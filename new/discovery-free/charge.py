import json,time,resource,sys,subprocess
from pathlib import Path
start=time.perf_counter()
r=subprocess.run(sys.argv[2:])
t=time.perf_counter()-start
a=resource.getrusage(resource.RUSAGE_CHILDREN)
d=dict(wall=t,cpu=a.ru_utime+a.ru_stime,peakKiB=a.ru_maxrss,exit=r.returncode)
print(sys.argv[1],d,flush=True)
Path(sys.argv[1]).write_text(json.dumps(d)+'\n')
sys.exit(r.returncode)
