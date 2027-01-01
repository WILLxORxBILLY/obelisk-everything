import os,time,subprocess,tempfile,sys,json,resource
from pathlib import Path
d=Path(tempfile.mkdtemp())/'build'
print('Cold build',d,flush=True)
t=time.perf_counter()
subprocess.run(['bash','../force-discovery/build.sh',d],check=True)
a=time.perf_counter()-t
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(json.dumps(dict(wall=a,cpu=r.ru_stime+r.ru_utime,peakKiB=r.ru_maxrss)),flush=True)
