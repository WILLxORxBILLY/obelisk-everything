from pathlib import Path
from classes import generate
from concurrent.futures import ThreadPoolExecutor
import subprocess
reports=sorted({int(w[2]) for row in Path('policy.txt').read_text().splitlines()
                if (w:=row.split())[5]=='end'})
def build(i):
    subprocess.run(['./kernel',str(i),str(i+1),'1'],check=True,stderr=subprocess.DEVNULL)
    return generate(i)
with ThreadPoolExecutor(max_workers=2) as pool:
    for row in pool.map(build,reports):
        print(*row[:3],*row[3],flush=True)
