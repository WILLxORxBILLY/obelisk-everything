# tracker #56 development timing (one point), run before predictions; output in dev_output.txt
import math, sys, time
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261023-flow-tent-default")
import _load
from obelisk.flow import FlowCell, FlowSetting, run, gradient
from obelisk.geometry import Place
for d in ("tent","sector","sweep"):
    for ms in (0.01, 0.005):
        s = FlowSetting(drawing=d, max_step=ms)
        hA, dA, hB, dB, ang = 0.6, 0.4, 0.6, 0.4, 45
        rA = dA + 1 - hA; rB = dB + 1 - hB; th = math.radians(ang)
        A = FlowCell("a", rA, 0, hA); B = FlowCell("b", rB*math.cos(th), rB*math.sin(th), hB)
        t0 = time.time(); g = gradient([A, B], s, [0]); t1 = time.time()
        gl = gradient([A], s, [0]); t2 = time.time()
        fr = run([A, B], s, max_time=0.25); t3 = time.time()
        fl = run([A], s, max_time=0.25); t4 = time.time()
        e = fr.trajectory["a"][-1][1:4]; el = fl.trajectory["a"][-1][1:4]
        print(d, ms, "grad pair %.3fs lone %.4fs run pair %.2fs (%d steps) lone %.3fs disp %.5f proxy %.5f" % (t1-t0, t2-t1, t3-t2, fr.steps, t4-t3, math.dist(e, el), 0.25*math.dist(g[0], gl[0])), flush=True)
