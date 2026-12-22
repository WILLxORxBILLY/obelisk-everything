"""starscream review probe, tracker #76: raise the thresholds (chosen on the calibration stands cal76 only, never on
the run's) and re-tally the run's stands from rep76.pkl. Variants:
  committed  TAU_B 16.77, TAU_C 3.82, R_set p0 0.05 (must reproduce results76.json)
  b_only_1   TAU_B at the worst drawing's 1% point, TAU_C unchanged, p0 0.05 (shows the floor set by TAU_C)
  both_0.5   both at the worst drawing's 0.5% point (union <= 1% on calibration), R_set p0 0.01"""
import os, sys, json, math, pickle
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
RUN = os.path.join(WT, "records/runs/20261027-settler-test")
sys.path.insert(0, RUN)
sys.dont_write_bytecode = True
import settler76 as S
D = S.D
OUT = sys.argv[1]
pk = pickle.load(open(os.path.join(OUT, "rep76.pkl"), "rb"))
st, infos = pk["st"], pk["infos"]
cal = json.load(open(os.path.join(RUN, "calib76.json")))["stands"]
def cq(c, share):
    return max(S.quant_threshold([s[x][c] for s in cal.values() if s[x]["pass"]], share) for x in D)
ref = json.load(open(os.path.join(RUN, "results76.json")))
variants = {"committed": (S.TAU_B, S.TAU_C, 0.05), "b_only_1": (cq("db", 0.01), S.TAU_C, 0.05),
            "both_0.5": (cq("db", 0.005), cq("dc", 0.005), 0.01)}
stands = sorted(st)
for name, (tb, tc, p0) in variants.items():
    for i in stands:
        for w, s in st[i].items():
            s["sl"] = s["db"] is not None and (s["db"] > tb or s["dc"] > tc)
    S.P0_SET = p0
    print(f"\n== {name}: TAU_B {tb:.3f} TAU_C {tc:.3f} p0 {p0}")
    for w in S.WORLDS:
        ps = [st[i][w] for i in stands if S.M.ps_pass(st[i][w])]
        k = sum(s["sl"] for s in ps)
        print(f"  {w:20s} passing {len(ps):5d} settler-like {k:5d} ({100*k/len(ps):.1f}%)")
    main = {}
    for N in S.NS:
        for kind in S.KINDS:
            for f in S.FRACS:
                for x in D:
                    main[f"N{N}|{kind}|{f}|{x}"] = S.tally(st, infos, stands, N, kind, f, x)
    if name == "committed":
        diff = sum(main[k] != ref["main"][k] for k in main)
        print("  committed re-tally vs results76.json main:", len(main) - diff, "same,", diff, "different")
    kv = {}
    for N in S.NS:
        pure = {x: (main[f"N{N}|decel|0.0|{x}"]["named"], main[f"N{N}|decel|0.0|{x}"]["flag_set"]) for x in D}
        print(f"  N{N} pure flagged:", {x: pure[x][1] for x in D}, "of", {x: pure[x][0] for x in D})
        for kind in S.KINDS:
            byf, lows = {}, []
            for f in S.FRACS[1:]:
                mix = {x: (main[f"N{N}|{kind}|{f}|{x}"]["named"], main[f"N{N}|{kind}|{f}|{x}"]["flag_set"]) for x in D}
                byf[f] = S.M.separates(pure, mix)
                lows.append(min(100 * mix[x][1] / mix[x][0] for x in D if mix[x][0]))
            kv[(kind, N)] = S.kind_separated(byf)
            c = main[f"N{N}|{kind}|0.25|tent"]
            print(f"  N{N} {kind:16s} lowest flagged % 25/50/75/100: " + " / ".join(f"{v:.1f}" for v in lows)
                  + f"  -> {'yes' if kv[(kind, N)] else 'no'};  tent 25%: wrong {c['wrong_t']} R_set {c['flag_set_wrong']} either {c['flag_either_wrong']}")
    print("  kinds separated: N20", sum(kv[(k, 20)] for k in S.KINDS), "N40", sum(kv[(k, 40)] for k in S.KINDS))
