# tracker #78 review probe (starscream; NOT pre-committed): from the committed results78.json only, wrong and
# unflagged-wrong named groups pooled over the three truths, four looks against six, at N 20 and 40.
import json, sys
m = json.load(open(sys.argv[1]))["main"]
for kind in ("gentle_to_sector", "gentle_to_sweep", "gentle_to_tent", "chord_to_sector", "route_to_sector"):
    for f in ("0.5", "0.75", "1.0"):
        row = []
        for arm, N in (("A4", 20), ("A4", 40), ("A6", 20), ("A6", 40)):
            b = nm = w = u = 0
            for x in ("tent", "sector", "sweep"):
                r = m[f"{arm}|N{N}|{kind}|{f}|{x}"]
                b += r["batches"]; nm += r["named"]; w += r["wrong_t"]; u += r["wrong_t"] - r["flag_either_wrong"]
            row.append(f"{arm} N{N}: named {nm}/{b}, wrong {w}, wrong and unflagged {u} ({100 * u / b:.0f}% of groups)")
        print(f"{kind:17s} {f:5s} " + " | ".join(row))
