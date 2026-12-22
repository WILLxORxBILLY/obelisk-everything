import subprocess, random, math, sys
from concurrent.futures import ThreadPoolExecutor
def run(p):
    out=subprocess.run(["./c5"]+[f"{k}={v}" for k,v in p.items()]+["quiet=1"],capture_output=True,text=True).stdout.split()
    return dict(kv.split("=") for kv in out)
def lu(a,b): return round(math.exp(random.uniform(math.log(a),math.log(b))),4)
random.seed(int(sys.argv[1])); N=int(sys.argv[2]); n=int(sys.argv[3]); ring=int(sys.argv[4])
jobs=[]
for _ in range(N):
    p=dict(n=n,ring=ring,law=random.choice([1,3,0,2]),gam=lu(2,20),ell=lu(0.03,0.4),kap=lu(1,40),lam=lu(0.2,2),rho=lu(5,60),dt=0.002,tend=1000,floor=1e-200)
    p["q0"]=random.choice([1e-4,0.01,1]); 
    if random.random()<0.5: p["e0"]=0.01
    jobs.append(p)
with ThreadPoolExecutor(max_workers=3) as ex:
    for p,d in zip(jobs,ex.map(run,jobs)):
        if d['status']=='moving' and float(d['swing_rel'])>1e-3: print(p,d['outside_total'],d['swing_rel'],flush=True)
print("done",flush=True)
