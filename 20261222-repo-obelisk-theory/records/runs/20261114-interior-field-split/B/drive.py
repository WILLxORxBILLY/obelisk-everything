import subprocess, sys, json, os
B = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(B, 'cone')
LOG = open(os.path.join(B, 'runs.log'), 'a')

def run(law, g, kap=1, ell=0.2, es='top', qs=5, dt=None, tmax=100000, quad=100, mode='run'):
    if dt is None:
        dt = 0.005 if ell <= 0.2 else 0.001
    out = subprocess.run([EXE, law, repr(g), repr(kap), repr(ell), str(es), repr(qs), repr(dt), repr(tmax), str(quad), mode],
                         capture_output=True, text=True).stdout
    LOG.write(f"{law} g={g} kap={kap} ell={ell} es={es} qs={qs} dt={dt} mode={mode}\n{out}\n"); LOG.flush()
    lines = out.strip().split('\n')
    if mode == 'eig':
        return float(lines[0].split()[1])
    f = lines[0].split()
    d = {f[i]: float(f[i+1]) for i in range(0, len(f)-1, 2)}
    for ln in lines[1:]:
        p = ln.split(); d[p[0]] = [float(x) for x in p[1:]]
    return d

unsettled = []
def lit(law, g, **kw):
    d = run(law, g, **kw)
    if d['status'] < 0:
        unsettled.append((law, g, kw, d['swing']))
    return d['status'] == 1

def threshold(law, scan, tol=0.005, **kw):
    prev = None; res = []
    for g in scan:
        L = lit(law, g, **kw); res.append((g, L))
        if L and prev is not None and not prev[1]:
            lo, hi = prev[0], g
            while hi - lo > tol:
                mid = (lo + hi)/2
                if lit(law, mid, **kw): hi = mid
                else: lo = mid
            return (lo+hi)/2, res
        prev = (g, L)
        if L and prev is None: pass
    return None, res

def tip(kap=1, ell=0.2, tol=0.005):
    lo, hi = 1.0, 1.0
    g = 1.05
    while run('Am', g, kap=kap, ell=ell, tmax=400, dt=0.002, mode='eig') < 0:
        lo = g; g += 0.25
    hi = g
    while hi - lo > tol:
        mid = (lo+hi)/2
        if run('Am', mid, kap=kap, ell=ell, tmax=400, dt=0.002, mode='eig') > 0: hi = mid
        else: lo = mid
    return (lo+hi)/2, lo, hi
