# SPDX-License-Identifier: MIT
"""Design probe for tracker #76 (planning keys plan76, stands 100000..100159; never the run's keys).

For each world kind, among the stands whose BLURRED looks pass v2.1's checks on their own: the noise-free
misfits S_a (the rule, fine pace grid) and S_b (the straight settle) on the noise-free looks (three kept windows
only), and the blurred Delta_b and Delta_c, as 10/25/50/75/90% points, in units of sc^2 = (1.25 x 0.01)^2.
It shows the information limit of a settle-versus-rule test on four looks: how close honest movers' paths are to
a straight settle (noise-free S_b of movers) and how far settlers are from any rule path (noise-free S_a of
settlers). Written and run before predictions.md; not part of the frozen run.
Usage (from an empty directory): /usr/bin/python3 -u design_probe76.py > design-probe-output.txt
"""
import multiprocessing as mp
import os
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import settler76 as S  # noqa: E402


def job(i):
    nf = S.run_job(("plan76", i, 0.0))
    nz = S.run_job(("plan76", i, 0.01))
    return i, nf[1:], nz[1:]


def q(v):
    v = sorted(v)
    return [round(v[int(p * (len(v) - 1))], 1) for p in (0.1, 0.25, 0.5, 0.75, 0.9)] if v else []


if __name__ == "__main__":
    print("design probe tracker #76; settler76 blob", S.P.blob_id(os.path.abspath(S.__file__)))
    with mp.Pool(4, initializer=S.T._init, initargs=(S.DEFAULT_CACHE,)) as p:
        res = list(p.imap(job, range(100000, 100160), chunksize=2))
    u = S.SC ** 2
    for w in S.WORLDS:
        nfb, nfa, nzb, nzc = [], [], [], []
        for i, nf, nz in res:
            ssf, ssz = nf[3][w], nz[3][w]
            stz = S.build_st({i: nz})[i][w]
            if not S.M.ps_pass(stz):
                continue
            if ssf.get("nw", 0) == 3:
                nfb.append(ssf["S_b"] / u)
                nfa.append(ssf["S_a"] / u)
            nzb.append(ssz["db"])
            nzc.append(ssz["dc"])
        print(f"{w:20s} pass {len(nzb):3d} noise-free S_a {q(nfa)} S_b {q(nfb)} | blurred Delta_b {q(nzb)} "
              f"Delta_c {q(nzc)}", flush=True)
