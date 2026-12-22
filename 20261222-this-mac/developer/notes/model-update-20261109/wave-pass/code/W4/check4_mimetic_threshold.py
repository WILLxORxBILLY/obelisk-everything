"""W4 check 4 (H-M). Imitation as threshold contagion on a ring lattice with rewired ties (Watts-Strogatz).
Simple contagion: adopt when >= 1 neighbour has adopted. Complex: adopt when >= 2 have (social affirmation).
Measured: final share adopted; steps to finish; Pearson r between adoption step and ring distance from the
seed (r near 1 with constant distance/step = a travelling front); front speed = max distance / steps.
Standard library only. Seeds fixed. Synchronous deterministic update after the random wiring."""
import random, math
N, K = 2000, 3   # each node tied to K neighbours on each side
def graph(p, rng):
    nb = [set() for _ in range(N)]
    for i in range(N):
        for d in range(1, K+1):
            j = (i+d) % N
            if rng.random() < p:
                j = rng.randrange(N)
                while j == i or j in nb[i]: j = rng.randrange(N)
            nb[i].add(j); nb[j].add(i)
    return nb
def run(nb, thr):
    t_adopt = [None]*N
    for s in range(-3, 3): t_adopt[s % N] = 0
    step = 0
    while True:
        step += 1
        new = [i for i in range(N) if t_adopt[i] is None and
               sum(1 for j in nb[i] if t_adopt[j] is not None and t_adopt[j] < step) >= thr]
        if not new: break
        for i in new: t_adopt[i] = step
    done = [(min(i, N-i), t) for i, t in enumerate(t_adopt) if t is not None]
    share = len(done)/N
    if len(done) < 20: return share, step-1, float('nan'), float('nan')
    xs = [d for d, _ in done]; ts = [t for _, t in done]
    mx, mt = sum(xs)/len(xs), sum(ts)/len(ts)
    r = sum((x-mx)*(t-mt) for x, t in zip(xs, ts))/math.sqrt(sum((x-mx)**2 for x in xs)*sum((t-mt)**2 for t in ts))
    return share, max(ts), r, max(xs)/max(ts)
print("contagion  p_rewire  share_adopted  steps  r(time,distance)  front_speed(cells/step)")
for thr, name in ((1, "simple "), (2, "complex")):
    for p in (0.0, 0.01, 0.05, 0.2, 1.0):
        res = [run(graph(p, random.Random(100+s)), thr) for s in range(5)]
        sh = sum(x[0] for x in res)/5; st = sum(x[1] for x in res)/5
        rs = [x[2] for x in res if x[2] == x[2]]; vs = [x[3] for x in res if x[3] == x[3]]
        print("%s  %5.2f      %6.3f        %6.1f   %s   %s" % (name, p, sh, st,
              ("%6.3f" % (sum(rs)/len(rs))) if rs else "   n/a",
              ("%6.2f" % (sum(vs)/len(vs))) if vs else "   n/a"))
