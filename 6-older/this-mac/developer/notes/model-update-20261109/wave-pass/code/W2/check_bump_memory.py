"""W2 check 7: a cluster (Amari bump) on the loop round the cone: memory, and what the order's
Gauss field can and cannot do to it.
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_bump_memory.py

Ring of N cells (the loop round the hole), du/dt = -u + (2pi/N) sum_j w(th_i - th_j) H(u_j - k) + I_i,
w(th) = w0 + w1 cos(th) (lateral inhibition when w0 < 0). Inputs from the order (R8 far field):
  monopole: I = q (the same everywhere on a circle round the hole);
  lean (dipole): I = p cos(th - th_p).
"""
import math
N = 120
th = [2 * math.pi * i / N for i in range(N)]
w0, w1, k = -0.5, 2.0, 0.3
W = [[(2 * math.pi / N) * (w0 + w1 * math.cos(th[i] - th[j])) for j in range(N)] for i in range(N)]

def centre(u):
    s = sum(max(x, 0) * math.sin(t) for x, t in zip(u, th)); c = sum(max(x, 0) * math.cos(t) for x, t in zip(u, th))
    return math.degrees(math.atan2(s, c)) % 360

def evolve(u, T, I, dt=0.05):
    for _ in range(int(T / dt)):
        f = [1.0 if x > k else 0.0 for x in u]
        u = [u[i] + dt * (-u[i] + sum(W[i][j] * f[j] for j in range(N)) + I[i]) for i in range(N)]
    return u

u = [0.0] * N
u = evolve(u, 10, [1.0 * math.exp(-((math.cos(t) - 1) ** 2) * 0) * max(0, math.cos(t - math.radians(90))) for t in th])
print(f"after a cue at 90 deg: bump centre {centre(u):.1f} deg, active cells {sum(1 for x in u if x > k)}")
u = evolve(u, 40, [0.0] * N)
print(f"cue removed, 40 time units later: centre {centre(u):.1f} deg, active cells {sum(1 for x in u if x > k)}  (memory)")
u2 = evolve(u, 40, [0.1] * N)
print(f"monopole input q=0.1 for 40: centre {centre(u2):.1f} deg (direction unchanged), active {sum(1 for x in u2 if x > k)}")
u3 = evolve(u, 40, [0.1 * math.cos(t - math.radians(200)) for t in th])
print(f"lean input p=0.1 toward 200 deg for 40: centre {centre(u3):.1f} deg")
# a lean that turns slowly: does the bump follow round the loop?
u4 = u3; track = []
for step in range(12):
    ang = 200 + 30 * (step + 1)
    u4 = evolve(u4, 10, [0.1 * math.cos(t - math.radians(ang)) for t in th])
    track.append(round(centre(u4)))
print("lean turning 30 deg per 10 time units; bump centre after each:", track)
for p in (0.3, 0.6):
    u5 = evolve(u, 30, [p * math.cos(t - math.radians(200)) for t in th]); track = []
    for step in range(12):
        ang = 200 + 30 * (step + 1)
        u5 = evolve(u5, 10, [p * math.cos(t - math.radians(ang)) for t in th])
        track.append(round(centre(u5)))
    print(f"lean p={p} turning 30 deg per 10 time units (target 230..560 mod 360); bump centre:", track)
