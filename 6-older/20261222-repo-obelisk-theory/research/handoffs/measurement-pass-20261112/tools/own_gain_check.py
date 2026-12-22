"""Check of the reviewer's 'masking' finding and of an own-gain correction. Agent-written, synthetic only."""
import random, math, sys
from multiprocessing import Pool
import act_response_sim2 as S
A = S.actor
def specs(rng):
    sig = lambda: rng.choice([0.03, 0.05, 0.10, 0.20])
    return {
     "24 supporters (gain 0.5 each)": [A(gx=0.5, sig=sig()) for _ in range(24)],
     "1 enforcer (gain 30) + 23 supporters (0.5)": [A(gx=30.0, sig=sig())] + [A(gx=0.5, sig=sig()) for _ in range(23)],
     "1 enforcer (gain 30) + 23 apathetic": [A(gx=30.0, sig=sig())] + [A(sig=sig()) for _ in range(23)],
     "5 supporters (0.5) + 19 apathetic": [A(gx=0.5, sig=sig()) for _ in range(5)] + [A(sig=sig()) for _ in range(19)],
    }
def job(a):
    seed, K = a
    rng = random.Random(seed); out = {}
    for name, acts in specs(rng).items():
        r = S.simulate(acts, K, rng)["x"]
        own = [-g / r["slope_state"] for g in r["g"]]          # each actor's answer per unit the variable actually moved
        true = [a_["gx"] for a_ in acts]
        rest = [i for i in range(len(acts)) if true[i] < 5]      # everyone except the enforcer
        out[name] = dict(breadth=r["breadth"],
                         own_rest_mean=sum(own[i] for i in rest) / len(rest),
                         true_rest_mean=sum(true[i] for i in rest) / len(rest),
                         own_rest_sd=math.sqrt(sum((own[i] - true[i]) ** 2 for i in rest) / len(rest)),
                         detect_rest=sum(1 for i in rest if r["z"][i] > 3) / len(rest),
                         moved=r["slope_state"])
    return K, out
if __name__ == "__main__":
    Ks = [48, 192]
    with Pool() as p: res = p.map(job, [(2000 + s, K) for K in Ks for s in range(8)])
    for K in Ks:
        runs = [r for k, r in res if k == K]
        print(f"\nK = {K} pushes, {len(runs)} seeds")
        print(f"{'window':46s} {'breadth':>8s} {'share of rest detected':>23s} {'own gain of rest: est':>22s} {'true':>6s} {'rms err':>8s} {'variable moved per unit push':>30s}")
        for name in runs[0]:
            m = lambda k: sum(r[name][k] for r in runs) / len(runs)
            print(f"{name:46s} {m('breadth'):8.2f} {m('detect_rest'):23.2f} {m('own_rest_mean'):22.2f} {m('true_rest_mean'):6.2f} {m('own_rest_sd'):8.2f} {m('moved'):30.3f}")
