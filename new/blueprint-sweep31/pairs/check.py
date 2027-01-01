"""Run the three deterministic checks without modifying the source tree."""
import subprocess,sys
from pathlib import Path
s=Path(__file__).resolve().parent
for src,log in [('count','replay'),('simple','simple'),('degree','degree')]:
    data=subprocess.check_output([sys.executable,'-B',src+'.py'],cwd=s)
    if data!=(s/(log+'.log')).read_bytes():raise ValueError(log)
    print(data.decode(),end='')
