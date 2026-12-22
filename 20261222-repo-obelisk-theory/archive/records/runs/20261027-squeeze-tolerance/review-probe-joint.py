import json, sys
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-shared-bias")
sys.dont_write_bytecode = True
import shared73 as S
R = json.load(open("/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-squeeze-tolerance/results75.json"))
T = R["tally"]; D = ("tent","sector","sweep"); NS=(10,20,40,80)
# (a) differ with dated wrong
print("== groups where the two differ and the dated answer is wrong (path-alone right or not)")
for n in T:
    for N in NS:
        for ti,tr in enumerate(D):
            j = T[n][f"N{N}|{tr}"]["joint"]
            dw_pr = j[[k for k in range(3) if k!=ti][0]][ti] + j[[k for k in range(3) if k!=ti][1]][ti]
            dw_pw = sum(j[a][b] for a in range(3) for b in range(3) if a!=b and a!=ti and b!=ti)
            if dw_pr or dw_pw:
                print(f"  {n:10s} N{N} {tr}: dated wrong & path right {dw_pr}; both wrong but differ {dw_pw}")
# (b) counting rule with disagreement = no answer
print("== counting rule if a disagreement counts as no answer (named = agree; wrong = agree on wrong)")
for n in T:
    row=[]
    for N in NS:
        tal={}
        for ti,tr in enumerate(D):
            r=T[n][f"N{N}|{tr}"]; j=r["joint"]
            nm=sum(j[k][k] for k in range(3)); w=nm-j[ti][ti]
            tal[tr]={"batches":r["batches"],"named":nm,"wrong_t":w}
        ok=S.counts(tal)
        t=tal["tent"]; s=tal["sweep"]
        row.append(f"N{N} {'Y' if ok else 'n'} tent {t['named']}/{t['batches']} w{t['wrong_t']} sweep {s['named']}/{s['batches']} w{s['wrong_t']}")
    print(f"  {n:10s} " + " | ".join(row))
