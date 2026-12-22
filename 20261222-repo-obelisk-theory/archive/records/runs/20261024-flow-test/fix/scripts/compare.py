import sys, os, types, json, time, math
which = sys.argv[1]
SRC = sys.argv[2]
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.regions as R, obelisk.flow as F
from obelisk.geometry import Place
from obelisk.worlds import flow_world as W
confs = json.load(open(os.path.join(os.path.dirname(__file__), "seed3_configs.json")))
out = {}
sets = {"seed3_rec%d" % k: [Place(c["x"], c["y"], c["height"]) for c in confs[k]] for k in (0, 3, 6, 9, 11)}
sets["three_unequal"] = [Place(1.2, 0.0, 0.5), Place(1.0, 0.5, 0.7), Place(0.6, 1.0, 0.3)]
sets["ex1"] = [Place(3.0, 0.0, 0.9), Place(2.0, 0.0, 0.3)]
for name, pl in sets.items():
    for d in R.DRAWINGS:
        t = time.time(); rv = R.drawing_rule(pl, d); dt = time.time() - t
        t = time.time(); g = F.drawn_gap(pl, F.FlowSetting(drawing=d)); dt2 = time.time() - t
        st = R.section_gap_estimate(pl, d, with_error=False)[0] if d != "sector" else None
        out[f"{name}/{d}"] = {"rule_gap": rv.gap, "rule_err": (rv.upper - rv.lower) / 2, "drawn_gap": g, "sections_all": st, "t_rule": dt, "t_drawn": dt2}
json.dump(out, open(os.path.join(os.path.dirname(__file__), f"compare_{which}.json"), "w"), indent=1)
print(which, "done")
