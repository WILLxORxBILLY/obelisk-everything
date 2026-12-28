import rt2, random, sys
from collections import Counter
def go(name, cfg, world="plain", reps=3):
    t=Counter(); meds=[]
    for rep in range(reps):
        rows=[rt2.measure(rt2.gen_experiment(world, rep, e, e%23, cfg)) for e in range(272)]
        R,V=rt2.verdicts(rows, random.Random(rt2.SEED+rep))
        t[(V["QB one forgetting rate? (the law as written, timed from the start of rain)"], V["QB the same, timed from when runoff began (puddles forgiven)"], V["QC does the rate taken in rise with the rain rate as the law's curve needs?"][:14])]+=1
        s=R["leak_gap_after_onset"]; meds.append(None if not s else (round(s["median"],2), round(s["hi"],2), s["n"]))
    print(f"{world} | {name}: (start-of-rain QB, after-onset QB, QC) {dict(t)}  after-onset median,hi,n {meds}"); sys.stdout.flush()
C=[("antecedent store 30% of rest", dict(s0_frac=0.3)),
   ("antecedent store 60% of rest", dict(s0_frac=0.6)),
   ("true pause 25 min, 45 assumed", dict(pause_true=25.0)),
   ("true pause 15 min, 45 assumed", dict(pause_true=15.0)),
   ("slow settling + true pause 25", dict(k_lo=0.03,k_hi=0.10,pause_true=25.0)),
   ("hollows 2mm that stay full", dict(hollow=2.0, hollow_drains=False)),
   ("hollows 2mm that drain", dict(hollow=2.0)),
   ("tight plots + antecedent 30%", dict(m_median=18.0, s0_frac=0.3)),
   ("slow settling + antecedent 30%", dict(k_lo=0.03,k_hi=0.10,s0_frac=0.3)),
   ("noise 6, read 2-4 min, antecedent 30%", dict(noise=6.0, read_lo=2.0, read_hi=4.0, s0_frac=0.3)),
]
for n,c in C: go(n,c)
