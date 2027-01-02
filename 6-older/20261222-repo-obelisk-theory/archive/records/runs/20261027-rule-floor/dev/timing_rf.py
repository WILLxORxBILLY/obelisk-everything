import sys, time
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-rule-floor")
import rule_floor as rf
rf.PREFIX = "timing49"   # not the run's keys
rf.model()
recs = {g: rf.gen_G(g) for g in (0, 9, 12)}
def T(name, fn, args, scale):
    c = time.process_time(); fn(args); dc = time.process_time() - c
    print(f"{name}: {dc:.1f} s CPU; x{scale} -> {dc*scale:.0f} s", flush=True)
    return dc*scale
tot = 0
tot += T("task_A 100 draws g9 s0.03", rf.task_A, (9, 0.03, 0, 100, recs[9]), 4*19*4)
tot += T("task_A 100 draws g0 s0.1", rf.task_A, (0, 0.1, 0, 100, recs[0]), 0)
tot += T("task_Apool g9 s0.03 (all k>=2)", rf.task_Apool, (9, 0.03, recs[9]), 19*4)
tot += T("task_MC 10 draws g9 s0.03", rf.task_MC, (9, 0.03, 0, 10, recs[9]), 40*4*2)
tot += T("task_MCJ k=4 g12 s0.1 (100 groups)", rf.task_MCJ, (12, 0.1, 4, recs[12]), (397/100)*4*2)
tot += T("task_Bgen 50 stands", rf.task_Bgen, (0, 50), 30000/50)
st = rf.task_Bgen((50, 150))["stands"]
tot += T("task_Bscore 100 stands s0.05", rf.task_Bscore, (0.05, st), 30000/100*4)
print(f"estimated total task CPU {tot:.0f} s = {tot/60:.0f} min; at 5 workers x ~0.95: ~{tot/4.75/60:.0f} min wall")
