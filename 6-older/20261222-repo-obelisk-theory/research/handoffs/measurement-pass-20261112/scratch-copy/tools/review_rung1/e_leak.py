import sys, copy, random; sys.path.insert(0,'.')
import rung1_final as R, probe
cfg = dict(R.DEFAULT)
# 1. planner devaluation acts on the policy with no learning at all
o = probe.settle("plan_all_coord", 3, cfg); pop = o["pop"]
d = []
for a in pop[:6]:
    b = copy.deepcopy(a); b.devalued = True
    d.append(R.grid_tv(a, b, cfg))
print("planner, settled: policy change from flipping 'devalued' with ZERO steps of experience: mean %.3f" % (sum(d)/len(d)))
o = probe.settle("all_coord", 3, cfg); pop = o["pop"]
d = []
for a in pop[:6]:
    b = copy.deepcopy(a); b.devalued = True; d.append(R.grid_tv(a, b, cfg))
print("habit,   settled: same, ZERO steps: mean %.3f" % (sum(d)/len(d)))
# 2. compliers: what if 'stops paying' also removed the enforcer's penalty (a consequence of mismatching the enforcer)?
orig_reward = R.reward
def reward2(ag, a, b, partner, cfg, rng):
    if ag.devalued and ag.kind == "complier" and partner.kind == "enforcer":
        return 0.0
    return orig_reward(ag, a, b, partner, cfg, rng)
rng = random.Random(3)
pop = R.build("enf_complier", cfg, rng); enf = R.Agent("enforcer", cfg["H"], private=0)
t = R.run(pop, cfg["T1"], cfg, rng, enforcer=enf); R.run(pop, 20000, cfg, rng, enforcer=enf, t0=t)
def act(lg, ix):
    c=[0]*3; h=lg[len(lg)//2][0]
    for r in lg:
        if r[1]==ix and r[0]>=h: c[r[3]]+=1
    s=sum(c); return [v/s for v in c]
for mode in ("as coded", "penalty also removed"):
    R.reward = orig_reward if mode == "as coded" else reward2
    ks = []
    for ix in range(4):
        B=[]; 
        for _ in range(3):
            b=copy.deepcopy(pop); lg=[]; R.run(b, cfg["SK"], cfg, random.Random(rng.random()), enforcer=enf, log=lg); B.append(act(lg, ix))
        b=copy.deepcopy(pop); b[ix].devalued=True; lg=[]; R.run(b, cfg["SK"], cfg, random.Random(rng.random()), enforcer=enf, log=lg); x=act(lg, ix)
        floor=(R.tv(B[0],B[1])+R.tv(B[0],B[2])+R.tv(B[1],B[2]))/3
        ks.append(sum(R.tv(x,bb) for bb in B)/3-floor)
    print("complier K_value_act, %-22s mean %.3f" % (mode, sum(ks)/len(ks)))
R.reward = orig_reward
