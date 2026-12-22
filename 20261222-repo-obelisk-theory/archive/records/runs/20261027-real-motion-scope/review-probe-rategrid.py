"""Starscream probe: is the free-rate result an artefact of the true rate k=1 sitting on the k grid? Scratch."""
import sys, multiprocessing as mp
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope"
sys.path.insert(0, RUN)
import timescale_check as T

def setgrid(name):
    if name == "offset":   # same spacing, truth half a step off-grid
        T.KS = [2.0 ** ((i + 0.5) / 4.0) for i in range(-24, 20)]
    elif name == "fine":   # 4x finer, truth on grid
        T.KS = [2.0 ** (i / 16.0) for i in range(-96, 81)]
    elif name == "fine_offset":
        T.KS = [2.0 ** ((i + 0.5) / 16.0) for i in range(-96, 80)]
    T.K1 = 0

def init(cache, name):
    setgrid(name); T._init(cache)

def main():
    cache, name = sys.argv[1], sys.argv[2]
    setgrid(name)
    with mp.Pool(6, initializer=init, initargs=(cache, name)) as pool:
        tr = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in T.D])
        worlds = {}
        for s, d, recs in tr: worlds.setdefault(s, {})[d] = recs
        out = pool.map(T.job, [(s, sg, j, worlds[s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)], chunksize=4)
    K = len(T.KS)
    for sg in T.SIGMAS:
        rows = [o for o in out if o[1] == sg]
        for n in (1, 2, 5):
            e_c = e_g = tot = 0
            kstar = {}
            for dt_ in T.D:
                for j in range(T.DRAWS):
                    b = [o[3][dt_] for o in rows if o[2] == j]
                    kstar[(dt_, j)] = [min(range(K), key=lambda ki: sum(sum(s[x][w][ki] for w in range(n)) for s in b)) for x in range(3)]
            for o in rows:
                for ti, dt_ in enumerate(T.D):
                    s = o[3][dt_]; tot += 1
                    fc = [min(sum(s[x][w][k] for w in range(n)) for k in range(K)) for x in range(3)]
                    fg = [sum(s[x][w][kstar[(dt_, o[2])][x]] for w in range(n)) for x in range(3)]
                    e_c += T.argmin3(fc) != ti; e_g += T.argmin3(fg) != ti
            print(f"[{name}, {K} k values] sigma {sg} n {n}: free_cell {100*e_c/tot:.1f}%  free_global {100*e_g/tot:.1f}%")

if __name__ == "__main__":
    main()
