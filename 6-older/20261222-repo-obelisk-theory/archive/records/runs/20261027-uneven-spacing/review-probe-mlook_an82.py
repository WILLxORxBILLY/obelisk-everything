# tracker #82 review probe: tally the look-number-G1 probe on Madison's calendar against the committed run
import json, os, sys
REPO = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
R = REPO + "/records/runs/20261027-uneven-spacing/"
sys.path.insert(0, REPO + "/records/runs/20261027-settler-test")
import settler76 as S
d = sys.argv[1]
run = json.load(open(d + "/mlook-run.json")); cal = json.load(open(d + "/mlook-cal.json"))
st = json.load(open(R + "stands82.json")); cb = json.load(open(R + "calib82.json"))["stands"]
D = ("tent", "sector", "sweep")
TB, TC = 32.34947305552729, 3.750498881475938          # M6 frozen
EB, EC = 16.170942209185043, 2.8504743978768396        # E6 frozen
# calibration, honest movers: pass both ways; recalibrate on the look-number passing set
mism = 0
thr = {}
for c in ("db", "dc"):
    per = {}
    for x in D:
        vals = []
        for i, o in cal.items():
            pd, pl = o[x][0], o[x][1]
            if pd != cb[i]["M"][x]["pass"]:
                mism += 1
            if pl:
                vals.append(cb[i]["M"][x][c])
        per[x] = (len(vals), S.quant_threshold(vals, S.CAL_SHARE))
    thr[c] = max(t for _, t in per.values())
    print(f"cal {c}: look-number passing / 2.5% point per drawing {per}; threshold {thr[c]:.4f}")
print(f"cal stands {len(cal)}; dated pass mismatches vs calib82.json: {mism}")
for x in D:
    n = len(cal); pdn = sum(o[x][0] for o in cal.values()); pln = sum(o[x][1] for o in cal.values())
    print(f"  cal honest {x}: pass dated {100*pdn/n:.1f}%  look-number {100*pln/n:.1f}%")
LB, LC = thr["db"], thr["dc"]
mism = 0
print(f"\nrun stands {len(run)} (su82). Per world: pass dated (=M6) / look-number; catch among passing: M6 dated | "
      f"look-number with M6 thresholds | look-number recalibrated ({LB:.2f}/{LC:.2f}) | E6 on the writers passing look-number M and E")
for w in run[next(iter(run))]:
    n = len(run)
    pdn = pln = 0; cd = cl = cr = ce = ne = 0
    for i, o in run.items():
        pd, pl = o[w][0], o[w][1]
        m = st[i]["M6"][w]; e = st[i]["E6"][w]
        if pd != m[0]:
            mism += 1
        if pd:
            pdn += 1; cd += (m[1] > TB or m[2] > TC)
        if pl:
            pln += 1; cl += (m[1] > TB or m[2] > TC); cr += (m[1] > LB or m[2] > LC)
            ne += bool(e[0]); ce += bool(e[0]) and (e[1] > EB or e[2] > EC)
    f = lambda a, b: f"{100*a/b:5.1f}" if b else "  -  "
    print(f"  {w:14s} pass {f(pdn,n)} / {f(pln,n)}   catch {f(cd,pdn)} | {f(cl,pln)} | {f(cr,pln)} | E6 {f(ce,ne)}")
print(f"dated pass mismatches vs stands82.json M6: {mism}")
