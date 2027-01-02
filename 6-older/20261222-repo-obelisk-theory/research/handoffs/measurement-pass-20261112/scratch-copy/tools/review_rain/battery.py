import math, sys, gen2
S = [
 ("plain", "baseline", {}),
 ("plain", "a1 hollows 2mm, drain in pause", dict(hollow=2.0, hollow_drain=0.2)),
 ("plain", "a2 hollows 2mm, stay full", dict(hollow=2.0, hollow_drain=0.0)),
 ("patchwork", "a2 hollows 2mm, stay full", dict(hollow=2.0, hollow_drain=0.0)),
 ("plain", "b1 flume lag 4 min", dict(lag=4.0)),
 ("plain", "b2 transport delay 2 min", dict(transport=2.0)),
 ("patchwork", "b1 flume lag 4 min", dict(lag=4.0)),
 ("plain", "c1 low share (m~400)", dict(m_mu=math.log(400))),
 ("plain", "c2 high share (m~12)", dict(m_mu=math.log(12))),
 ("plain", "c3 wide m spread (sd 1.2)", dict(m_sd=1.2)),
 ("plain", "d1 noise 8", dict(noise=8.0)),
 ("plain", "d2 readings every 5 min", dict(read=(5.0, 5.0), first_read=(5.0, 5.0))),
 ("plain", "d3 noise 8 and 5-min", dict(noise=8.0, read=(5.0, 5.0), first_read=(5.0, 5.0))),
 ("patchwork", "d1 noise 8", dict(noise=8.0)),
 ("patchwork", "d2 readings every 5 min", dict(read=(5.0, 5.0), first_read=(5.0, 5.0))),
 ("plain", "e operator raises after 2-3 min", dict(steady_min=2.0, steady_back=1.0)),
 ("physics", "e operator raises after 2-3 min", dict(steady_min=2.0, steady_back=1.0)),
 ("patchwork", "e operator raises after 2-3 min", dict(steady_min=2.0, steady_back=1.0)),
 ("plain", "f1 recorded rate 10% high", dict(rate_bias=0.10)),
 ("plain", "f2 recorded rate 10% low", dict(rate_bias=-0.10)),
 ("physics", "f1 recorded rate 10% high", dict(rate_bias=0.10)),
 ("two_stores", "f1 recorded rate 10% high", dict(rate_bias=0.10)),
 ("patchwork", "f2 recorded rate 10% low", dict(rate_bias=-0.10)),
 ("plain", "g slow settling (k .03-.10)", dict(k_lo=0.03, k_hi=0.10)),
]
sel = sys.argv[1:] 
for w, name, o in S:
    if sel and not any(s in name for s in sel): continue
    out, meds = gen2.run_world(w, o, reps=3)
    print(f"## {w} | {name}"); print("   " + " | ".join(out)); print("   medians(n):", meds); sys.stdout.flush()
