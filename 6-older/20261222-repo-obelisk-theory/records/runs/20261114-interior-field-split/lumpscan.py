import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
names = {0: "A+", 1: "A-", 2: "C+", 3: "C-", 4: "|c|"}
mu = float(sys.argv[1]); fl = sys.argv[2] if len(sys.argv) > 2 else "0"
laws = [int(v) for v in sys.argv[3].split(",")] if len(sys.argv) > 3 else [3, 4, 1, 2, 0]
gains = [1.2, 1.4, 1.55, 1.7, 1.9, 2.2, 3.0, 4.0, 6.0]
speeds = [(1.0, 0.75), (10.0, 0.75), (0.1, 0.75), (1.0, 0.0075)]
starts = [("top/faint", lambda g: (g, 0.01)), ("faint/faint", lambda g: (0.01, 0.01)), ("top/full", lambda g: (g, 5.0)), ("faint/full", lambda g: (0.01, 5.0))]
jobs = [(law, rho, lam, g, sn, sf(g)) for law in laws for (rho, lam) in speeds for g in gains for sn, sf in starts]
def job(j):
    law, rho, lam, g, sn, (e0, Q0) = j
    T = 4000 if lam > 0.01 else 60000
    return subprocess.run(["./lump", str(law), str(g), str(mu), str(rho), str(lam), str(e0), str(Q0), str(T), fl], capture_output=True, text=True).stdout.strip()
with ThreadPoolExecutor(max_workers=6) as ex:
    last = None
    for j, out in zip(jobs, ex.map(job, jobs)):
        law, rho, lam, g, sn, _ = j
        head = f"{names[law]} mu={mu} outside rate {rho} inside rate {lam}"
        if head != last: print("\n" + head); last = head
        print(f"  gain {g:<4} {sn:12s} {out}", flush=True)
