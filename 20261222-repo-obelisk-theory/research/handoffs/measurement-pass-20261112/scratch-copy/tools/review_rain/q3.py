import gen2, sys
S=[]
for w in ("plain","patchwork"):
    for nz in (1.0, 4.0, 6.0):
        S.append((w, f"noise {nz}", dict(noise=nz)))
    S.append((w, "each step held >=30 min (near-true rest)", dict(steady_min=30.0)))
    S.append((w, "steps downward 180..65 (wet run starts at 180: Q0-Q2 void)", dict(steps=(180.0,150.0,125.0,100.0,65.0))))
S.append(("physics", "each step held >=30 min", dict(steady_min=30.0)))
S.append(("plain", "c1 low share, noise 0.3", dict(m_mu=__import__('math').log(400), noise=0.3)))
S.append(("plain", "g slow settling, held >=30 min", dict(k_lo=0.03, k_hi=0.10, steady_min=30.0)))
for w,name,o in S:
    out, meds = gen2.run_world(w, o, reps=2)
    keep=[x for x in out if x.startswith(("Q3","Q2","Q0"))]
    print(f"## {w} | {name}\n   "+" | ".join(keep)+"\n   hyp-exp rms medians(n): "+str(meds.get("Q3_hyp_vs_exp"))+"  Q2:"+str(meds.get("Q2"))); sys.stdout.flush()
