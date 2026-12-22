# Reviewer analysis for tracker #74: compare the replay with results74.json; adversarial tallies.
import os, sys, json, pickle
W = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
RUN = os.path.join(W, "records/runs/20261027-mixed-populations")
sys.path.insert(0, RUN)
import mixed74 as M
D = M.D
data = pickle.load(open(sys.argv[1], "rb"))
stands = sorted(data)
st = {i: M.stats_for(i, *data[i]) for i in stands}
ref = json.load(open(os.path.join(RUN, "results74.json")))
# gate on block A vs #64
r64 = json.load(open(M.RESULTS64))
ok = True
for N in M.NS:
    rr = r64["main"][f"{M.LABEL64}|N{N}"]["tally"]
    for x in D:
        g = M.tally(st, list(range(2000)), N, "decel", 0.0, x)
        mine = (g["named"], g["conf_t"], g["conf_r"], g["used_mover"], g["sym_mover"], g["pooled_dis"])
        th = (rr[x]["named"], rr[x]["conf_t"], rr[x]["conf_r"], rr[x]["used"], rr[x]["disagree"], rr[x]["pooled_disagree"])
        ok &= mine == th
        print("gate", N, x, mine, th, mine == th)
print("GATE", ok)
# full main comparison
diff = 0; n = 0
for N in M.NS:
    for k in M.KINDS:
        for f in M.FRACS:
            for x in D:
                key = f"N{N}|{k}|{f}|{x}"
                got = json.loads(json.dumps(M.tally(st, stands, N, k, f, x)))
                n += 1
                if got != ref["main"][key]:
                    diff += 1; print("DIFF", key)
print(f"main cells compared {n}, differing {diff}")
sd = 0
for k in ("mover",) + M.KINDS:
    got = json.loads(json.dumps(M.stand_table(st, stands, k)))
    sd += got != ref["stand"][k]
print("stand tables differing:", sd)
# route_random: how many passing route_random stands were never held (true movers under another drawing)?
tot = unheld = 0; byY = {}
for i in stands:
    info = data[i][2]; Y = info["rdraw"]
    s = st[i]["route_random"]["tent"]
    if M.ps_pass(s):
        tot += 1; u = info["held_at"][Y] is None; unheld += u
        a = byY.setdefault(Y, [0, 0]); a[0] += 1; a[1] += u
allun = sum(1 for i in stands if data[i][2]["held_at"][data[i][2]["rdraw"]] is None)
print(f"route_random: never held within the looks {allun}/{len(stands)}; among PS-passing {unheld}/{tot}; by drawing (pass, unheld) {byY}")
# held-only variant of route_random: replace unheld route_random writers ... (report only counts)
# adversarial: settlers along a WRONG drawing's path (chord and route), every truth
for i in stands:
    for y in D:
        st[i]["cw_" + y] = {x: st[i]["chord_truth"][y] for x in D}
        st[i]["rw_" + y] = {x: st[i]["route_truth"][y] for x in D}
print("\nAdversarial: timed error % among named (named) and R_p / R_s flagged among wrong, settlers on another drawing's path")
for N in M.NS:
    for truth in D:
        for y in D:
            if y == truth: continue
            for kk in ("cw_", "rw_"):
                row = []
                for f in M.FRACS[1:]:
                    g = M.tally(st, stands, N, kk + y, f, truth)
                    row.append(f"{100*g['wrong_t']/max(1,g['named']):.0f}%({g['named']}) Rp {g['flag_rp_wrong']}/{g['wrong_t']} Rs {g['flag_rs_wrong']} conf {g['conf_t']}")
                print(f"N{N} truth {truth:6s} {('chord' if kk=='cw_' else 'route')} toward {y:6s}: " + " | ".join(row))
