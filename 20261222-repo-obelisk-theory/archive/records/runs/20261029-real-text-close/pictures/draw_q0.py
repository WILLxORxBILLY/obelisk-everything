"""tracker #97. Picture for the motion question (Q0): where the made-up test-world rule (W-030, 'okay agreed',
test worlds only) sends the same two cells under the tent, in the cut y = 0, to scale. The theory itself does
not say cells move this way; this picture shows the rule Will agreed to for test worlds, nothing more.
Run: PYTHONPATH=package/src python draw_q0.py > q0-motion-under-our-rule.svg
"""
import sys, json
from obelisk.flow import FlowCell, FlowSetting, run

CELLS = [FlowCell("a", 0.95, 0.0, 0.40), FlowCell("b", -0.62, 0.0, 0.66)]
setting = FlowSetting(drawing="tent", max_step=0.02)
res = run(CELLS, setting, max_time=3.0, max_steps=400)
paths = {k: [(x, h) for (_, x, _, h, _) in v] for k, v in res.trajectory.items()} if hasattr(res, "trajectory") else None
if paths is None:
    paths = {k: [(x, h) for (_, x, _, h, _) in v] for k, v in res.traj.items()}
XMIN, XMAX, H, PAD, TOP = -1.5, 1.5, 260, 20, 34
W = (XMAX - XMIN) * H
def px(x): return PAD + (x - XMIN) / (XMAX - XMIN) * W
def pz(z): return TOP + (1.0 - z) * H
TW, TH = int(W + 2 * PAD), int(TOP + H + 100)
out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{TW}" height="{TH}" viewBox="0 0 {TW} {TH}" font-family="Helvetica, Arial, sans-serif">',
       '<rect width="100%" height="100%" fill="white"/>',
       f'<polygon points="{px(0):.1f},{pz(1):.1f} {px(1):.1f},{pz(0):.1f} {px(-1):.1f},{pz(0):.1f}" fill="#f2f2f2" stroke="#333" stroke-width="1.5"/>',
       f'<line x1="{px(XMIN):.1f}" y1="{pz(0):.1f}" x2="{px(XMAX):.1f}" y2="{pz(0):.1f}" stroke="#999"/>',
       f'<text x="{px(0):.1f}" y="{pz(1)-7:.1f}" font-size="13" text-anchor="middle">A, the top point</text>']
for k, pts in paths.items():
    d = " ".join(f"{px(x):.1f},{pz(h):.1f}" for x, h in pts)
    out.append(f'<polyline points="{d}" fill="none" stroke="#c0392b" stroke-width="2.5"/>')
    x0, h0 = pts[0]; x1, h1 = pts[-1]
    out.append(f'<circle cx="{px(x0):.1f}" cy="{pz(h0):.1f}" r="5.5" fill="#c0392b" stroke="white" stroke-width="1.2"/>')
    out.append(f'<circle cx="{px(x1):.1f}" cy="{pz(h1):.1f}" r="5.5" fill="white" stroke="#c0392b" stroke-width="2.5"/>')
cap = ["The same two cells (filled red), and where our made-up rule for test worlds sends them (red lines) until they reach the cone's surface (open circles).",
       "Drawn with the tent, to scale. Each cell slides the way that shrinks the extra room around the cone fastest.",
       "You agreed to this rule for test worlds only. The theory itself does not yet say that cells in real systems move at all, or how."]
for k, line in enumerate(cap):
    out.append(f'<text x="{PAD}" y="{TOP + H + 40 + 19 * k}" font-size="13" fill="#333">{line}</text>')
out.append('</svg>')
sys.stdout.write("\n".join(out))
sys.stderr.write(json.dumps({"status": getattr(res, "status", None), "ends": {k: v[-1] for k, v in paths.items()}, "steps": {k: len(v) for k, v in paths.items()}}) + "\n")
