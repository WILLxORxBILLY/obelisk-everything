# SPDX-License-Identifier: MIT
"""Build the sector gradient cache of lik.py (PROTOCOL §5.2) and time it.

Usage: /usr/bin/python3 -u build_cache.py DQ DH Q_MAX WORKERS OUT.json
Each node's value is lik.exact_grad(r, h, "sector"), i.e. the package's own lone-cell gradient
(quadrature where the package uses quadrature). Nodes needing no quadrature are cheap.
"""
import multiprocessing as mp
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lik  # noqa: E402


def _node(args):
    i, j, r, h = args
    return i, j, lik.exact_grad(r, h, "sector")


def build(dq, dh, q_max, workers):
    cache = lik.SectorCache(dq, dh, q_max)
    pts = list(cache.node_points())
    t0 = time.time()
    with mp.Pool(workers) as pool:
        vals = {(i, j): g for i, j, g in pool.imap_unordered(_node, pts, chunksize=64)}
    wall = time.time() - t0
    cache.fill(vals)
    nq = sum(1 for _, _, r, h in pts if lik.needs_quadrature(r, h))
    return cache, len(pts), nq, wall


if __name__ == "__main__":
    dq, dh, q_max, workers, out = float(sys.argv[1]), float(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
    t = time.process_time()
    cache, n, nq, wall = build(dq, dh, q_max, workers)
    cache.dump(out)
    print(f"cache dq={dq} dh={dh} q_max={q_max}: {n} nodes ({nq} need quadrature), "
          f"{workers} workers, wall {wall:.1f} s -> {out}")
