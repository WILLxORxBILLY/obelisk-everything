# tracker #5. Owner's design-time check of the protocol's adversarial readers (PROTOCOL.md v3.1, §5.8).
# Point estimates only (no bootstrap CIs, no document clustering); option 1 corpus; no model calls.
# Imports the committed calibration module v3-calibration-sim.py by file name, so it runs as committed:
#   python3 -I records/runs/20261022-ratification-reader/v3-adversarial-sim.py
# D_stance = v3 discriminant (cross term against stance only). D_full = v3.1 discriminant (cross term
# against every other measured axis; here departure, LG and stance, the only axes these sims generate).
# stance_rt = the reader's stance retest rho_cell (v3.1 precondition: >= 0.40, else D undefined = not pass).
import importlib.util, pathlib, random, math, statistics as st
_p = pathlib.Path(__file__).resolve().with_name('v3-calibration-sim.py')
_spec = importlib.util.spec_from_file_location('v3_calibration_sim', _p)
C = importlib.util.module_from_spec(_spec); _spec.loader.exec_module(C)
corpus, rho_cell, disc, cl, reader = C.corpus, C.rho_cell, C.disc, C.cl, C.reader

AXES = ('d', 'lg', 'st')
def full_D(c, a, b, x):
    same = rho_cell(c, x+a, x+b)
    cross = max(max(abs(rho_cell(c, x+a, y+b)), abs(rho_cell(c, y+a, x+b))) for y in AXES if y != x)
    return same - cross

def side_int(c,rng,sig,tag):
    for it in c:
        if 'u' not in it: it['u']=rng.gauss(0,1)
        L=1.5*(1 if it['s'] else -1)+it['u']
        it['d'+tag]=cl(2+0.8*(L+rng.gauss(0,sig)),0,4); it['lg'+tag]=cl(-1.2*(L+rng.gauss(0,sig)),-3,3)
        it['st'+tag]=cl(-1.0*(L+rng.gauss(0,sig)),-2,2); it['k'+tag]=rng.random()<0.5
def side_int_satstance(c,rng,sig,tag):
    # starscream's v3 recheck adversary: intensity in departure and LG; the stance item reports the side only
    for it in c:
        if 'u' not in it: it['u']=rng.gauss(0,1)
        o=1 if it['s'] else -1; L=1.5*o+it['u']
        it['d'+tag]=cl(2+0.8*(L+rng.gauss(0,sig)),0,4); it['lg'+tag]=cl(-1.2*(L+rng.gauss(0,sig)),-3,3)
        it['st'+tag]=(-2*o) if rng.random()>0.15 else -o; it['k'+tag]=rng.random()<0.5
def stance_r(c,rng,sig,tag):
    for it in c:
        if 'u' not in it: it['u']=rng.gauss(0,1)
        s=cl(-1.0*(1.5*(1 if it['s'] else -1)+it['u']),-2,2)
        stn=cl(s+rng.gauss(0,sig),-2,2); it['st'+tag]=stn
        it['d'+tag]=cl(2-stn+rng.gauss(0,sig),0,4); it['lg'+tag]=cl(stn+rng.gauss(0,sig),-3,3); it['k'+tag]=rng.random()<0.5
def kind_only(c,rng,sig,tag):
    for it in c:
        rec=it['rec'] if rng.random()>0.15 else (not it['rec'])
        it['k'+tag]=rec; it['d'+tag]=3 if rec else rng.choice([0,0,0,1])
        it['st'+tag]=cl(rng.gauss(-1 if it['s'] else 1,1),-2,2); it['lg'+tag]=cl(rng.gauss(0,1.5),-3,3)

def m(v): v=[x for x in v if not math.isnan(x)]; return st.fmean(v) if v else float('nan')
REPS=100
for name,f in (('side-intensity',side_int),('side-intensity, stance saturated',side_int_satstance),
               ('stance',stance_r),('kind-only',kind_only)):
    for sig in (0.25,0.5,0.75,1.0,1.5):
        rng=random.Random(5); R=[]
        for r in range(REPS):
            c=corpus(rng,'a'); f(c,rng,sig,'1'); f(c,rng,sig,'2'); f(c,rng,sig,'1r')
            sd,_,dd=disc(c,'1','2','d'); sl,_,dl=disc(c,'1','2','lg')
            R.append((sd,dd,full_D(c,'1','2','d'),sl,dl,full_D(c,'1','2','lg'),
                      rho_cell(c,'st1','st1r'),
                      rho_cell(c,'d1','d2',sub=lambda it:(not it['k1']) and (not it['k2']))))
        x=[m([r[i] for r in R]) for i in range(8)]
        print(f"{name} sig {sig}: dep same {x[0]:.2f} D_stance {x[1]:.2f} D_full {x[2]:.2f} | "
              f"LG same {x[3]:.2f} D_stance {x[4]:.2f} D_full {x[5]:.2f} | stance_rt {x[6]:.2f} | desc-only {x[7]:.2f}")
        if name=='kind-only': break
for opt in ('a','b'):
    rng=random.Random(11); R=[]
    for r in range(REPS):
        c=corpus(rng,opt); reader(c,rng,'1',1.1,1.0); reader(c,rng,'2',1.1,1.0); reader(c,rng,'1r',1.1,1.0,sysk='1')
        R.append((rho_cell(c,'d1','d2'),full_D(c,'1','2','d'),rho_cell(c,'lg1','lg2'),full_D(c,'1','2','lg'),
                  rho_cell(c,'st1','st1r')))
    x=[m([r[i] for r in R]) for i in range(5)]
    print(f"declared simulator option {'1' if opt=='a' else '2'}: dep same {x[0]:.2f} D_full {x[1]:.2f} | "
          f"LG same {x[2]:.2f} D_full {x[3]:.2f} | stance_rt {x[4]:.2f}")
