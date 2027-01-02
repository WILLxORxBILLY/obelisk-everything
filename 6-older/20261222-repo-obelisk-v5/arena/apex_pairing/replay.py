"""Conditional on decision 1. Replay the one-anchor mixed-return forecast."""
import argparse
import ctypes
import itertools
import json
import math
import os
from pathlib import Path
import sys
import time

import numpy as np
from scipy.sparse import tril
from scipy.optimize import minimize_scalar

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "sectors"))
from exponents import factor
from exponents_area import tri_sheet
from hosts_sector import sheet

POWERS = {
    ("cone", 40, "E"): (-0.250506, 0.498988),
    ("cone", 45, "E"): (-0.278212, 0.443576),
    ("cone", 50, "E"): (-0.301964, 0.396072),
    ("cone", 40, "I"): (1.275396, 3.090469),
    ("cone", 45, "I"): (1.0, 2.633239),
    ("cone", 50, "I"): (0.783375, 2.273969),
    ("cyl", 45, "E"): (0.0, 1.0),
    ("flat", 45, "E"): (4.0, 8.0),
    ("flat", 45, "I"): (4.0, 8.0),
}


class Cholesky:
    def __init__(self, path, matrix, ground):
        self.lib = ctypes.CDLL(path)
        p = ctypes.c_void_p
        self.lib.factor.argtypes = [ctypes.c_int, p, p, p]
        self.lib.factor.restype = p
        self.lib.solve.argtypes = [p, ctypes.c_int, p, p]
        self.lib.solve.restype = None
        self.lib.release.argtypes = [p]
        self.lib.release.restype = None
        self.keep = np.arange(matrix.shape[0]) != ground
        self.matrix = matrix[self.keep][:, self.keep].tocsr()
        lower = tril(self.matrix, format="csc")
        self.pointers = lower.indptr.astype(np.int64)
        self.indices = lower.indices.astype(np.int32)
        self.values = lower.data
        self.n = lower.shape[0]
        self.handle = self.lib.factor(self.n, self.pointers.ctypes.data,
                                      self.indices.ctypes.data, self.values.ctypes.data)
        if not self.handle:
            raise RuntimeError("Sparse Cholesky failed")

    def __call__(self, rhs):
        r = rhs[self.keep]
        x = np.empty_like(r)
        self.lib.solve(self.handle, self.n, r.ctypes.data, x.ctypes.data)
        residual = np.linalg.norm(self.matrix @ x-r) / np.linalg.norm(r)
        if residual > 1e-9:
            correction = np.ascontiguousarray(r-self.matrix @ x)
            delta = np.empty_like(x)
            self.lib.solve(self.handle, self.n, correction.ctypes.data, delta.ctypes.data)
            x += delta
            residual = np.linalg.norm(self.matrix @ x-r) / np.linalg.norm(r)
        u = np.zeros(len(rhs))
        u[self.keep] = x
        return u, residual

    def close(self):
        self.lib.release(self.handle)


def nodes(n):
    k = np.unique(np.round(np.linspace(math.ceil(n/256), n//40, 9)).astype(int))
    return k, np.stack((k, 3*k+1, 9*k+4), axis=1)


def sector(n, kind, angle, side, area, m):
    k, moving = nodes(n)
    tau = 1/math.tan(math.radians(angle))**2 if kind == "cone" else 1.
    host = (tri_sheet(n, m*m, tau, side) if area == "integrated"
            else sheet(n, m*m, tau, kind, side))
    diagonal = host["diag"]
    ground = diagonal[-1] if m == 0 else None
    library = os.getenv("OBELISK_ACCELERATE")
    solve = Cholesky(library, host["K"], ground) if library else factor(host["K"], ground)
    rhs = np.zeros(host["K"].shape[0])
    worst = 0.
    def read(index, sink=None):
        nonlocal worst
        rhs.fill(0.)
        rhs[diagonal[index]] = 1.
        if sink is not None:
            rhs[diagonal[sink]] = -1.
        values, residual = solve(rhs)
        worst = max(worst, residual)
        return values[diagonal]
    try:
        anchor = n//2
        probe = read(3*n//4, n-1)
        from_anchor = read(anchor)
        # Collect only off-diagonal entries. Reciprocity needs two solves per scale.
        p = np.column_stack((moving, np.full(len(k), anchor)))
        off = []
        for a,b,c,_ in p:
            one, two = read(a), read(b)
            off.append((one[b], one[c], two[c], from_anchor[a], from_anchor[b], from_anchor[c]))
    finally:
        if library:
            solve.close()
    assert worst <= 1e-8, (kind,angle,side,area,m,n,worst)
    return {
        "n":n, "kind":kind, "angle":angle, "side":side, "area":area, "m":m,
        "k":k.tolist(), "probe":probe[p].tolist(), "pairs":off, "residual":worst,
    }


def contrasts(probe, pairs):
    a,b,c,d = probe.T
    g12,g13,g23,g14,g24,g34 = pairs.T
    i = 2*(a-c)*(b-d)*(g12-g14-g23+g34)
    ii = 2*(b-c)*(a-d)*(g12-g24-g13+g34)
    return np.column_stack((i,ii,i-ii))


def fit(x, data, exponents):
    x = x / x[0]
    if not np.all(np.isfinite(data)) or np.any(data == 0):
        return None
    weights = abs(data)
    def profile(shift, details=False):
        exps = np.asarray(exponents) + shift
        matrix = x[:, None]**exps / weights[:, None]
        amps = np.linalg.lstsq(matrix, data/weights, rcond=None)[0]
        error = np.linalg.norm(matrix @ amps - data/weights)
        return (amps,error,matrix) if details else error
    bounds = (-.35,.35)
    opt = minimize_scalar(profile, bounds=bounds, method="bounded", options={"xatol":1e-12})
    amps, err, matrix = profile(opt.x, True)
    return dict(power=exponents[0]+opt.x, second=exponents[1]+opt.x, leading=amps[0],
                rms=err/np.sqrt(len(data)), boundary=abs(opt.x) > .34999,
                first_weight=np.linalg.pinv(matrix)[0].tolist())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--size", type=int, action="append")
    parser.add_argument("--task", nargs=3, metavar=("KIND","ANGLE","SIDE"))
    parser.add_argument("--min-order", type=int, default=0)
    parser.add_argument("--max-order", type=int, default=5)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    ns = args.size or [512,1024,2048]
    cases = POWERS if args.task is None else [(args.task[0],int(args.task[1]),args.task[2])]
    stream = args.output.open("a") if args.output else sys.stdout
    try:
        for n,(kind,angle,side) in itertools.product(ns,cases):
            for m in range(args.min_order, 1 if kind == "flat" else args.max_order+1):
                areas = ["equal","integrated"] if kind=="cone" and m else ["equal"]
                for area in areas:
                    start = time.monotonic()
                    row = sector(n,kind,angle,side,area,m)
                    print(json.dumps(row,default=float), file=stream, flush=True)
                    print(n,kind,angle,side,m,area,round(time.monotonic()-start,2),
                          file=sys.stderr,flush=True)
    finally:
        if stream is not sys.stdout:
            stream.close()


if __name__ == "__main__":
    main()
