import math, rt, random
def R(kind, t, rain, q, mode="rain"): return dict(kind=kind, mode=mode, t=t, rain=rain, q=q)
def try_(name, f):
    try: print(name, "->", f())
    except Exception as e: print(name, "-> EXCEPTION", type(e).__name__, e)
t45 = [float(i) for i in range(1, 46)]
dry = R("dry", t45, [65.0]*45, [min(30.0, 3.0*i) for i in range(1, 46)])
# 1 one-step wet run
wet1 = R("wet", t45[:20], [65.0]*20, [30.0]*20)
try_("one-step wet run", lambda: rt.measure(dict(site=1, plot=1, runs=[dry, wet1])))
# 2 step with two readings
try_("two readings in a step: plateau, settled strict/non", lambda: (rt.plateau(R("w",[1.0,2.0],[65,65],[1,2]),(65,0,1)), rt.settled(R("w",[1.0,2.0],[65,65],[1,2]),(65,0,1)), rt.settled(R("w",[1.0,2.0],[65,65],[1,2]),(65,0,1),False)))
# 3 zero runoff throughout
z = R("dry", t45, [65.0]*45, [0.0]*45); zw = R("wet", t45[:20], [65.0]*20, [0.0]*20)
try_("zero runoff both runs", lambda: rt.measure(dict(site=1, plot=1, runs=[z, zw])))
# 4 runoff = applied rate
f = R("dry", t45, [65.0]*45, [65.0]*45); fw = R("wet", t45[:20], [65.0]*20, [65.0]*20)
try_("runoff equals rain", lambda: rt.measure(dict(site=1, plot=1, runs=[f, fw])))
# 5 out of time order: shuffle dry readings
idx = list(range(45)); random.Random(1).shuffle(idx)
dsh = R("dry", [t45[i] for i in idx], [65.0]*45, [dry["q"][i] for i in idx])
try_("plateau, dry in order vs shuffled", lambda: (rt.plateau(dry, rt.first_base_step(dry)), rt.plateau(dsh, rt.first_base_step(dsh)), rt.t_half(dsh, rt.first_base_step(dsh), 30.0)))
# 6 third run listed before wet, both labelled 'wet'
w2 = R("wet", t45[:20], [65.0]*20, [60.0]*20)
try_("two runs labelled wet, third first: share_wet", lambda: rt.measure(dict(site=1, plot=1, runs=[dry, w2, wet1])).get("share_wet"))
# 7 runon wet run only
try_("wet run fed from top only", lambda: rt.measure(dict(site=1, plot=1, runs=[dry, dict(wet1, mode="runon")])))
# 8 missing rate / missing runoff
try_("a missing rain reading (None)", lambda: rt.steps(R("dry", [1.0,2.0,3.0], [65.0, None, 65.0], [1,2,3])))
try_("a missing runoff reading (None)", lambda: rt.plateau(R("dry", [1.0,2.0,3.0], [65.0,65.0,65.0], [1,None,3]), (65,0,2)))
# 9 rain recorded as 0 for one reading mid-run -> splits steps; first step too short?
r0 = R("dry", t45, [65.0]*20 + [0.0] + [65.0]*24, dry["q"])
try_("one zero rain reading at minute 21: steps", lambda: rt.steps(r0))
# 10 slow ramp of rates (drift 2%/reading) never splits
try_("rate drifting 65->100 in 2% increments: steps", lambda: [(round(a,1),b,c) for a,b,c in rt.steps(R("w", t45[:22], [65*1.02**i for i in range(22)], [1]*22))])
# 11 t_half returns 0 when first reading is already above half; time origin is first reading not water start
d5 = R("dry", [5.0,10,15,20,25,30,35,40,45], [65.0]*9, [20,30,30,30,30,30,30,30,30])
try_("5-min readings, first reading above half: t_half", lambda: rt.t_half(d5, rt.first_base_step(d5), 30.0))
dl = R("dry", [10.0]+t45[10:], [65.0]*36, [0.0]+[30.0]*35)
try_("readings start at minute 10 (e.g. at runoff onset): t_half measured from", lambda: rt.t_half(dl, rt.first_base_step(dl), 30.0))
# 12 wet first step settled (non-strict) on only two noisy readings
try_("Q1 with zero-runoff plot gives gap", lambda: rt.measure(dict(site=1, plot=1, runs=[z, zw])).get("rest_gap"))
# 13 fit_one fixed: compare to brute-force grid
pts=[(65.0, 40.0),(100.0, 30.0),(125.0, 52.0),(150.0, 41.0)]
def sse(c): return sum((min(I,c)-y)**2 for I,y in pts)
best=min((sse(math.exp(math.log(0.5)+i*(math.log(5000)-math.log(0.5))/200000)), math.exp(math.log(0.5)+i*(math.log(5000)-math.log(0.5))/200000)) for i in range(200001))
try_("fit_one fixed vs brute force (rms)", lambda: (rt.fit_one("fixed", pts), (best[1], math.sqrt(best[0]/len(pts)))))
# 14 boot median definition and range on known data
rows=[dict(site=s, x=float(v)) for s in range(10) for v in (s, s)]
try_("boot on 0..9 sites: median uses upper middle", lambda: rt.boot(rows, "x", lambda r: r["x"], random.Random(0)))
