import subprocess, math, sys
J3="/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad/j3"
def run(n,ca,cd,E0,scheme,tend,perdec=60):
    Q=int(math.ceil(math.log(1+0.08*n*2.0e4)/math.log(1.08)))
    cmd=[J3,f"n={n}","R2=4",f"Q={Q}","stretch=1.08","join=3","gam=4",f"tha={ca/n}",f"thd={cd/n}",f"E0={E0}",f"scheme={scheme}",
         "gconst=-1",f"kap={36/n**2}",f"lam={27/n**2}","mu=0","mode=imp",f"tend={tend}","tol=1e-3",f"perdec={perdec}","t0out=0.05","quiet=1"]
    out=subprocess.run(cmd,capture_output=True,text=True).stdout
    rows=[]
    for line in out.splitlines():
        if line.startswith("t="):
            rows.append({k:float(v) for k,v in (kv.split("=") for kv in line.split())})
        elif line.startswith("cross:"): print(line)
    return rows
E0=float(sys.argv[1]); tend=float(sys.argv[2])
rows=run(12,6,0,E0,1,tend)
U0=rows[0]['U']
print("E0",E0,"U0",U0, "first row t",rows[0]['t'])
for r in rows[::max(1,len(rows)//60)]:
    print("t=%.5g S=%.5f Uc=%.6g U=%.6g"%(r['t'],r['S'],r['Uc'],r['U']))
# slopes of Uc vs t between S levels
def tS(s):
    for a,b in zip(rows,rows[1:]):
        if a['S']>=s>b['S']:
            f=(a['S']-s)/(a['S']-b['S']); return a['t']+f*(b['t']-a['t']), a['Uc']+f*(b['Uc']-a['Uc'])
for s1,s2 in [(0.9,0.8),(0.8,0.6),(0.7,0.5),(0.6,0.4),(0.9,0.5),(0.8,0.3)]:
    try:
        t1,u1=tS(s1); t2,u2=tS(s2); print("S %.1f->%.1f: t %.5g->%.5g  loss/t = %.5g"%(s1,s2,t1,t2,(u1-u2)/(t2-t1)))
    except Exception as e: print(s1,s2,e)
