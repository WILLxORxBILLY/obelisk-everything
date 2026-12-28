"""Reviewer's harness (agent-written, review only). Runs the analysis of S0 (a verbatim copy of
surface_test.py) on made-up articles from a chosen generator, with chosen settings.
Usage: python3 harness.py <label> <world> <base> <nart> <reps> <rep0> [key=val ...]
keys: hl (analysis half-life days), gen (module name with gen_article; default S0),
      comp (complication name passed to gen), window (hours), smallest, beta
"""
import sys, json, math, random, zlib, importlib
from collections import Counter
from multiprocessing import Pool
import S0 as S

CFG = {}

def job(args):
    world, seed, aid, cfg = args
    S.BASE_LOGIT = cfg["base"]
    if "window" in cfg:
        S.WINDOW = cfg["window"] * 3600.0
    if "smallest" in cfg:
        S.SMALLEST = cfg["smallest"]
    G = importlib.import_module(cfg.get("gen", "S0"))
    G.BASE_LOGIT = cfg["base"]
    kw = {}
    if cfg.get("comp"):
        kw["comp"] = cfg["comp"]
    if "beta" in cfg:
        kw["beta"] = cfg["beta"]
    art = G.gen_article(world, seed, aid, **kw)
    rows = S.parse_article(art, cfg["hl"])
    t = S.article_tables(aid, rows, random.Random(zlib.crc32(f"shuf|{world}|{seed}|{aid}".encode())), cfg["hl"])
    truth = art["truth"]; ok = n = 0
    for x in rows:
        tr = truth.get(str(x["rev"]))
        if tr and tr["kind"] not in ("undo", "creation"):
            n += 1; ok += (tr["undone"] == x["sent_back"])
    return aid, t, ok, n


def main():
    label, world, base, nart, reps, rep0 = sys.argv[1:7]
    cfg = dict(base=float(base), hl=30.0)
    for kv in sys.argv[7:]:
        k, v = kv.split("=")
        cfg[k] = v if k in ("gen", "comp") else float(v)
    nart = int(nart); reps = int(reps); rep0 = int(rep0)
    S.SMALLEST = cfg.get("smallest", S.SMALLEST)
    verdicts = Counter(); recs = []
    agree = [0, 0]
    with Pool(10) as pool:
        for rep in range(rep0, rep0 + reps):
            got = pool.map(job, [(world, rep, aid, cfg) for aid in range(nart)], chunksize=4)
            per = {aid: t for aid, t, ok, n in got if t is not None}
            for _, _, ok, n in got:
                agree[0] += ok; agree[1] += n
            r = S.analyse(per, random.Random(rep))
            v = r["verdict"]
            verdicts[f"activity:{v['activity']} | share:{v['share']}"] += 1
            recs.append(dict(rep=rep, act=r.get("activity"), share=r.get("share"), raw=r.get("share_raw"),
                             ref=r.get("share_shuffled_reference"), ev=r["sent_back"], arts=r["articles"], verdict=v))
    def g(d, k):
        return d[k] if d else float("nan")
    sh = [g(x["share"], "odds_ratio") for x in recs]; ac = [g(x["act"], "odds_ratio") for x in recs]
    shlo = [g(x["share"], "lo") for x in recs]; shhi = [g(x["share"], "hi") for x in recs]
    aclo = [g(x["act"], "lo") for x in recs]; achi = [g(x["act"], "hi") for x in recs]
    share_fa = sum(1 for x in recs if x["verdict"]["share"] in ("raises", "lowers"))
    act_fa = sum(1 for x in recs if x["verdict"]["activity"] in ("raises", "lowers"))
    share_excl1 = sum(1 for lo, hi in zip(shlo, shhi) if lo > 1 or hi < 1)
    act_excl1 = sum(1 for lo, hi in zip(aclo, achi) if lo > 1 or hi < 1)
    mean = lambda v: sum(v) / len(v)
    print(f"[{label}] world={world} cfg={cfg} articles={nart} runs={reps} parser_agree={agree[0]/max(1,agree[1]):.4f} "
          f"events/article={mean([x['ev'] for x in recs])/nart:.1f}")
    print(f"   share vs ref: mean OR {math.exp(mean([math.log(v) for v in sh])):.3f} range {min(sh):.2f}-{max(sh):.2f}; "
          f"95% range excludes 1 in {share_excl1}/{reps}; verdict raises/lowers in {share_fa}/{reps}; mean raw {mean([x['raw'] for x in recs]):.3f} mean ref {mean([x['ref'] for x in recs]):.3f}")
    print(f"   activity:     mean OR {math.exp(mean([math.log(v) for v in ac])):.3f} range {min(ac):.2f}-{max(ac):.2f}; "
          f"95% range excludes 1 in {act_excl1}/{reps}; verdict raises/lowers in {act_fa}/{reps}")
    print("   verdicts: " + "; ".join(f"{k} x{v}" for k, v in verdicts.most_common()))
    json.dump(recs, open(f"out_{label}.json", "w"), default=str)


if __name__ == "__main__":
    main()
