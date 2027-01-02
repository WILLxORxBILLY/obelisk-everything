"""Development check (tracker #56): cost and accuracy of cheaper evaluations against probe C's
published full-run displacements (records/runs/20261027-assumption-audit/probe_neighbour_output.txt).
Only probe C's own points are used, so no new displacement is seen before predictions."""
import math, sys, time
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261023-flow-tent-default")
import _load
from obelisk.flow import FlowCell, FlowSetting, run, gradient
T = 0.25
PTS = [(0.6, 1.2, 45), (0.6, 1.2, 75), (0.75, 0.45, 45), (0.45, 1.5, 75)]
REF = {(0.6,1.2,45):{"tent":.0314,"sector":.0273,"sweep":.0378},(0.6,1.2,75):{"tent":.0130,"sector":.0102,"sweep":.0108},
       (0.75,0.45,45):{"tent":.0172,"sector":.0027,"sweep":.0099},(0.45,1.5,75):{"tent":.0105,"sector":.0115,"sweep":.0088}}
LOW = {"z_sub": 2, "z_order": 6, "probes": 12}
def cells(h, r, ang):
    th = math.radians(ang)
    return FlowCell("a", r, 0, h), FlowCell("b", r*math.cos(th), r*math.sin(th), h)
def lone_end(c, s):
    return run([c], s, max_time=T).trajectory["a"][-1][1:4]
def proxies(A, B, s):
    g = gradient([A, B], s, [0])[0]; gl = gradient([A], s, [0])[0]
    p0 = T*math.dist(g, gl)
    # P2: also at the configuration where each cell has moved alone for T
    ea = run([A], s, max_time=T).trajectory["a"][-1]; eb = run([B], s, max_time=T).trajectory["b"][-1]
    A2 = FlowCell("a", ea[1], ea[2], ea[3]); B2 = FlowCell("b", eb[1], eb[2], eb[3])
    g2 = gradient([A2, B2], s, [0])[0]; gl2 = gradient([A2], s, [0])[0]
    d = [0.5*((g[k]-gl[k]) + (g2[k]-gl2[k])) for k in range(3)]
    return p0, T*math.sqrt(sum(x*x for x in d))
drawing = sys.argv[1]
for (h, r, ang) in PTS:
    A, B = cells(h, r, ang)
    out = ["%s h%.2f r%.2f %d ref %.4f" % (drawing, h, r, ang, REF[(h,r,ang)][drawing])]
    for label, s in (("def", FlowSetting(drawing=drawing, max_step=0.01)),
                     ("low", FlowSetting(drawing=drawing, max_step=0.01, section_settings=LOW if drawing!="sector" else {}))):
        t0 = time.time(); p0, p2 = proxies(A, B, s); t1 = time.time()
        out.append("%s P0 %.4f P2 %.4f (%.1fs)" % (label, p0, p2, t1-t0))
    for label, s in (("run025def", FlowSetting(drawing=drawing, max_step=0.025)),
                     ("run01low", FlowSetting(drawing=drawing, max_step=0.01, section_settings=LOW if drawing!="sector" else {}))):
        t0 = time.time(); e = run([A, B], s, max_time=T); t1 = time.time()
        out.append("%s %.4f (%.1fs, %d steps)" % (label, math.dist(e.trajectory["a"][-1][1:4], lone_end(A, s)), t1-t0, e.steps))
    print(" | ".join(out), flush=True)
