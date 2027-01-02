import json, sys, time
import xag
from pysat.solvers import Glucose4, Cadical153
seed, k, solver = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
d = json.load(open(f"stuck_{seed}.json"))
if solver == "glucose": xag.Cadical153 = Glucose4
t = time.time(); c = xag.synth(d["N"], d["tt"], k)
res = {"seed": seed, "k": k, "solver": solver, "secs": round(time.time() - t, 1), "found": c is not None}
if c: res["circuit"] = [[[int(A[0]), A[1], A[2]], [int(Bq[0]), Bq[1], Bq[2]]] for A, Bq in c[0]]; res["out"] = [int(c[1][0]), c[1][1], c[1][2]]
json.dump(res, open(f"hard_{seed}_{k}_{solver}.json", "w")); print(res["found"], res["secs"])
