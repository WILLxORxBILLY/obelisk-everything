from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import subprocess,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'twelve-boundary'))
from classes import generate
R=[64,66,112,126,127,1024,1170,1364,1365,1366,1920,1948,1951,2028,2031]
def build(i):
    subprocess.run(['./kernel',str(i),str(i+1),'1'],check=True,stderr=subprocess.DEVNULL)
    return generate(i)
with ThreadPoolExecutor(max_workers=3) as pool:
    for row in pool.map(build,R):
        print(*row[:3],*row[3],flush=True)
