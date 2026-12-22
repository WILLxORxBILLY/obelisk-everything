# tracker #87 review probe: T66's sector false rate on FRESH keys (prefix rv87, stands 700000+), honest movers under
# the sector only; also E4 (via the arm87 path at even gaps, = six78 per gate C1), T50, T57. Frozen thresholds, then
# recalibrated on the first half (sector's 2.5% points of Delta_b and Delta_c) and applied to the second half.
import sys, json, os, math, time, multiprocessing as mp
sys.dont_write_bytecode = True
ROOTM, CACHE, A, B, W = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
PFX = sys.argv[6] if len(sys.argv) > 6 else 'rv87'
sys.path.insert(0, os.path.join(ROOTM, 'records', 'runs', '20261028-counted-calendars'))
import counted87 as C
CS = ('E4', 'T50', 'T57', 'T66')

def job(i):
    out = {}
    for c in CS:
        g = C.U.genU(PFX, i, C.RS[c])
        sc = C.U.score_worldsU(PFX, i, {'sector': g['recs']['sector']}, C.RS[c])
        s = C.U.mergedU(sc['sector'], C.RS[c], C.TAUS[c])
        out[c] = (s['pass'], s['db'], s['dc'])
    C.lik._MEMO.clear()
    return i, out

def q975(v):
    return C.S.quant_threshold(v, C.S.CAL_SHARE)

if __name__ == '__main__':
    t0 = time.time()
    with mp.Pool(W, initializer=C.T._init, initargs=(CACHE,)) as pool:
        res = dict(pool.imap_unordered(job, range(A, B), chunksize=4))
    if PFX == 'ca87':
        cal = json.load(open(sys.argv[7]))
        bad = sum(1 for i in res for c in CS if list(res[i][c]) != [cal['stands'][str(i)][c]['sector'][k] for k in ('pass','db','dc')])
        print('validation against calib87.json: cells differing', bad, 'of', len(res) * len(CS)); sys.exit(0)
    ids = sorted(res); half = ids[:len(ids) // 2], ids[len(ids) // 2:]
    print(f"tracker #87 review probe p4: keys {PFX} {A}..{B - 1}, sector honest movers, {time.time() - t0:.0f} s, {W} workers")
    for c in CS:
        tb, tc = C.TAU_CAL[c]
        ps = [res[i][c] for i in ids if res[i][c][0]]
        fl = sum(1 for p, b, d in ps if b > tb or d > tc)
        p = fl / len(ps); se = math.sqrt(p * (1 - p) / len(ps))
        h1 = [res[i][c] for i in half[0] if res[i][c][0]]; h2 = [res[i][c] for i in half[1] if res[i][c][0]]
        rb, rc = q975([x[1] for x in h1]), q975([x[2] for x in h1])
        f2 = sum(1 for _, b, d in h2 if b > rb or d > rc) / len(h2)
        f2frozen = sum(1 for _, b, d in h2 if b > tb or d > tc) / len(h2)
        print(f"  {c}: frozen tau ({tb:.3f}, {tc:.3f}): {fl}/{len(ps)} = {100 * p:.1f}% (SE {100 * se:.1f}); "
              f"recalibrated on half 1 ({len(h1)}): ({rb:.3f}, {rc:.3f}); half 2 ({len(h2)}): {100 * f2:.1f}% recal, {100 * f2frozen:.1f}% frozen")
