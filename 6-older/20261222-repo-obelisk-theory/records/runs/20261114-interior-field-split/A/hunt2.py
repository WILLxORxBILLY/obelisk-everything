import subprocess, random, math, sys
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    cmd=["./c3"]+[f"{k}={v}" for k,v in kw.items()]+["quiet=1"]
    out=subprocess.run(cmd,capture_output=True,text=True).stdout.strip().splitlines()[0]
    d=dict(kv.split("=") for kv in out.split()); return {k:(v if k=="status" else float(v)) for k,v in d.items()}
def lu(a,b): return math.exp(random.uniform(math.log(a),math.log(b)))
random.seed(int(sys.argv[1])); N=int(sys.argv[2]); n=int(sys.argv[3])
jobs=[]
for _ in range(N):
    p=dict(n=n,law=random.choice([0,1,2,3,4,5]),gam=round(lu(1,50),4),ell=round(lu(0.03,1),4),kap=round(lu(0.03,30),4),lam=round(lu(0.03,10),4),rho=round(lu(0.01,30),4),
           ring=random.choice([0,0,0,1]),tend=4000)
    st=random.choice(["top","faint","seed"]); 
    if st=="faint": p["e0"]=0.01
    if st=="seed": p["eseed"]=round(lu(0.01,5),3)
    p["q0"]=random.choice([0,0.01,1,5])
    jobs.append(p)
def job(p):
    try: return p,run(**p)
    except Exception as ex: return p,{"status":"ERR"}
with ThreadPoolExecutor(max_workers=3) as ex:
    for p,r in ex.map(job,jobs):
        if r["status"] not in ("rest","silent"):
            p2=dict(p); p2["dt"]=0.004; p2["tend"]=12000; r2=run(**p2)
            if r2["status"] not in ("rest","silent"):
                print("STILL",p2,r2["status"],r2["outside_total"],r2["swing_rel"],"| dt.02:",r["outside_total"],r["swing_rel"],flush=True)
print("done")
