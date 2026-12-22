import subprocess,sys,time,os
W=sys.argv[1]; out=sys.argv[2]; os.makedirs(out,exist_ok=True)
cmds=[('make-check',['make','check']),('check_all',['python3','.github/scripts/check_all.py']),
      ('check_proofs',['python3','.github/scripts/check_proofs.py']),('check_docs',['python3','.github/scripts/check_docs.py']),
      ('make-baseline',['make','baseline'])]
with open(f'{out}/exit-codes.txt','w') as s:
    for name,c in cmds:
        t=time.time()
        with open(f'{out}/{name}.log','w') as f:
            r=subprocess.run(c,cwd=W,stdout=f,stderr=subprocess.STDOUT)
        s.write(f'{name}\t{" ".join(c)}\texit {r.returncode}\t{time.time()-t:.0f}s\t{time.strftime("%Y-%m-%dT%H:%M:%S%z")}\n'); s.flush()
