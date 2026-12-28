# SPDX-License-Identifier: MIT
"""Post-run probe (tracker #87), written AFTER the run, not pre-registered: T66's sector false rate came out 8.8%
(31 of 351) against calibration's 4.2%. Is the run's per-stand value the calibration pipeline's value on the same
stand? Recompute cal_job87 (the calibration job) on every run stand whose T66 honest mover under the sector passed,
and compare (pass, Delta_b, Delta_c) with stands87.json bit for bit; then tabulate where the flagged stands sit.
Usage (empty working directory, -I): /usr/bin/python3 -I -u probe87-t66.py > probe87-t66-output.txt
"""
import json, os, sys, multiprocessing as mp
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import counted87 as C

if __name__ == "__main__":
    st = json.load(open(os.path.join(HERE, "stands87.json")))
    ids = [int(i) for i, o in st.items() if o["T66"]["mover|sector"][0]]
    tb, tc = C.TAU_CAL["T66"]
    with mp.Pool(4, initializer=C.T._init, initargs=(C.DEFAULT_CACHE,)) as pool:
        got = dict(pool.imap(C.cal_job87, [("cc87", i) for i in ids], chunksize=2))
    same = all([got[i]["T66"]["sector"][k] for k in ("pass", "db", "dc")] == st[str(i)]["T66"]["mover|sector"] for i in ids)
    fl = [i for i in ids if st[str(i)]["T66"]["mover|sector"][1] > tb or st[str(i)]["T66"]["mover|sector"][2] > tc]
    print(f"tracker #87 probe: T66 sector honest movers passing {len(ids)}; calibration job reproduces the run's "
          f"(pass, db, dc) on all of them: {same}")
    print(f"flagged {len(fl)} ({100 * len(fl) / len(ids):.1f}%): by b {sum(st[str(i)]['T66']['mover|sector'][1] > tb for i in ids)}, "
          f"by c {sum(st[str(i)]['T66']['mover|sector'][2] > tc for i in ids)}; block A {sum(i < 600480 for i in fl)}, block B {sum(i >= 600480 for i in fl)}")
    for c in ("E4", "T50", "T57"):
        both = [i for i in fl if st[str(i)][c]["mover|sector"][0]]
        tb2, tc2 = C.TAU_CAL[c]
        print(f"  of the flagged, passing under {c}: {len(both)}; flagged under {c} too: "
              f"{sum(st[str(i)][c]['mover|sector'][1] > tb2 or st[str(i)][c]['mover|sector'][2] > tc2 for i in both)}")
