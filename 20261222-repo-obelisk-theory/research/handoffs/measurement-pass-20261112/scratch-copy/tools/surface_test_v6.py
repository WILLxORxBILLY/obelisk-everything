#!/usr/bin/env python3
"""Surface test: analysis code, and made-up records with a known answer to test it on.

Agent-written, 2026-11-12. Standard library only. NO real data is read or fetched by this file.

Three parts:
  1. gen_article(): a made-up article history written out in the SAME SHAPE the public word-history
     service documents (all_tokens with o_rev_id / editor / in / out / str; a revision list with
     id / editor / timestamp), under a chosen "world" (which law decides whether an arrival is
     sent back). The world is the known answer.
  2. parse_article(): turns a history of that shape into a table of arrivals. This is the code
     that would run on real histories.
  3. analyse(): the comparisons and verdicts.

Usage: python3 surface_test.py power <out.json> [reps]     (made-up records only)
       python3 surface_test.py selfcheck
"""
import sys, json, math, random, zlib, bisect
from collections import Counter, defaultdict
from multiprocessing import Pool

DAY = 86400.0
WINDOW = 2 * DAY           # an arrival is "sent back" if reversed within 48 hours
REVERSED_SHARE = 0.9       # ...to at least this share of its changes, by someone else
HALF_LIFE_DAYS = 30.0      # weight of past work halves every this many days (to be fixed from the pilot)
OLD_AFTER = 4.0            # "old" kept work = older than this many half-lives
MAX_DISPLACED = 30         # primary analysis: small displacements only
BLANKING_SHARE = 0.5       # an arrival removing at least this share of the live words is blanking
MIN_PRIOR = 3              # "established" = registered, with at least this many earlier arrivals here
BASE_LOGIT = -2.2          # made-up records only: typical chance of being sent back, on the log-odds scale
COLLATERAL_GAP = 600.0     # an undoing within this many seconds of another by the same editor is one sweep
SWEEP_ZONE = 1 * DAY        # arrivals within this long of a clean-up event are set aside, whatever their own fate
SMALLEST = 1.15            # smallest ratio counted as an effect (set from the made-up-record runs: below this the no-dependence world gave false alarms)

# ----------------------------------------------------------------------------- 1. made-up records

WORLDS = ("store", "watch", "memory", "soften", "none")


def sigmoid(x):
    return 1.0 / (1.0 + math.exp(-x))


def gen_article(world, seed, aid, years=8.0, beta=0.6, half_life=30.0):
    rng = random.Random(zlib.crc32(f"{world}|{seed}|{aid}".encode()))
    base = rng.gauss(BASE_LOGIT, 0.5)
    rate = math.exp(rng.gauss(math.log(0.15), 0.6))          # arrivals per day
    est = [1000 + aid * 20 + k for k in range(8)]
    bots = [900001, 900002]
    tools = set()                                             # revisions made with an anti-vandal tool
    next_new = [5_000_000 + aid * 10_000]
    rev_counter = [aid * 1_000_000]
    tok_counter = [0]
    tokens = {}                 # tid -> dict
    live = []                   # token ids in document order
    revs = []                   # (id, editor, time in seconds)
    truth = {}                  # rev id -> dict(kind, undone)
    pending = []                # (time, target_rev, undoer, is_tool, collateral_rev)
    Kw = Bw = Aw = Kcum = 0.0
    t = 0.0; last = 0.0
    burst_until = -1.0

    def new_rev(editor, when):
        rev_counter[0] += 1
        revs.append((rev_counter[0], editor, when))
        return rev_counter[0]

    def add_tokens(rev, editor, n, pos, markup_share=0.08):
        ids = []
        for _ in range(n):
            tok_counter[0] += 1
            tid = tok_counter[0]
            s = "[[" if rng.random() < markup_share else f"w{rng.randrange(5000)}"
            tokens[tid] = dict(str=s, o=rev, ed=editor, ins=[], outs=[])
            ids.append(tid)
        live[pos:pos] = ids
        return ids

    r0 = new_rev(est[0], 0.0)
    add_tokens(r0, est[0], 300, 0)
    truth[r0] = dict(kind="creation", undone=False)

    def apply_undo(when, target, undoer, is_tool):
        u = new_rev(undoer, when)
        if is_tool:
            tools.add(u)
        info = truth[target]
        for tid in info["removed"]:
            tk = tokens[tid]
            if len(tk["outs"]) > len(tk["ins"]):                # currently out
                tk["ins"].append(u); live.append(tid)
        for tid in info["added"]:
            tk = tokens[tid]
            if len(tk["outs"]) == len(tk["ins"]):               # currently live
                tk["outs"].append(u)
                try:
                    live.remove(tid)
                except ValueError:
                    pass
        truth[u] = dict(kind="undo", undone=False)

    end = years * 365.0
    while True:
        r = rate * (5.0 if t < burst_until else 1.0)
        t += rng.expovariate(r)
        if t > end:
            break
        if t >= burst_until and rng.random() < 0.003 * (t - last):
            burst_until = t + rng.uniform(5, 15)
        dec = 2.0 ** (-(t - last) / half_life)
        Kw *= dec; Bw *= dec; Aw *= dec
        last = t
        pending.sort()
        while pending and pending[0][0] <= t:
            when, target, undoer, is_tool, coll = pending.pop(0)
            apply_undo(when * DAY, target, undoer, is_tool)
            if coll is not None and not truth[coll]["undone"]:
                truth[coll]["undone"] = True; truth[coll]["collateral"] = True
                apply_undo(when * DAY + 1, coll, undoer, is_tool)
        x = rng.random()
        if x < 0.55:
            kind = "est"; editor = rng.choice(est)
        elif x < 0.70:
            kind = "new"; next_new[0] += 1; editor = next_new[0]
        elif x < 0.80:
            kind = "anon"; editor = f"0|10.0.{rng.randrange(255)}.{rng.randrange(255)}"
        else:
            kind = "vandal"; editor = f"0|10.1.{rng.randrange(255)}.{rng.randrange(255)}"
        if not live:
            continue
        if kind == "vandal" and rng.random() < 0.3:
            d = int(len(live) * rng.uniform(0.6, 1.0)); a = rng.randrange(0, 5)
        elif kind == "vandal":
            d = rng.randrange(1, 11); a = rng.randrange(1, 31)
        else:
            d = rng.randrange(1, 16); a = rng.randrange(0, 21)
        d = min(d, len(live))
        pos = rng.randrange(0, len(live) - d + 1)
        rev = new_rev(editor, t * DAY)
        removed = live[pos:pos + d]
        owners = {tokens[tid]["ed"] for tid in removed}
        del live[pos:pos + d]
        for tid in removed:
            tokens[tid]["outs"].append(rev)
        added = add_tokens(rev, editor, a, pos)
        w = d + a
        if kind == "vandal":
            p = 0.92
        else:
            eff = 0.0
            if world == "store":
                eff = beta * math.log1p(Kw / 20.0)
            elif world == "watch":
                eff = beta * math.log1p(Aw / 20.0)
            elif world == "memory":
                eff = beta * math.log1p(Kcum / 200.0)
            elif world == "soften":
                eff = -beta * math.log1p(Kw / 20.0)
            p = sigmoid(base + (0.6 if kind == "new" else 0.0) + (0.3 if kind == "anon" else 0.0) + eff)
        undone = rng.random() < p
        truth[rev] = dict(kind=kind, undone=undone, removed=removed, added=added, w=w)
        if undone:
            delay = min(rng.expovariate(1 / 0.2), 1.5)
            if kind == "vandal" and rng.random() < 0.6:
                undoer = rng.choice(bots); is_tool = False
            elif kind == "vandal":
                undoer = rng.choice([e for e in est if e != editor]); is_tool = True
            elif owners - {editor} and rng.random() < 0.3:
                undoer = rng.choice(sorted(owners - {editor}, key=str)); is_tool = False
            else:
                undoer = rng.choice([e for e in est if e != editor]); is_tool = False
            coll = None
            if kind == "vandal" and rng.random() < 0.15:
                prev = [rv for rv in truth if truth[rv].get("kind") in ("est", "new", "anon") and not truth[rv]["undone"]]
                if prev and (t * DAY - [x_ for x_ in revs if x_[0] == prev[-1]][0][2]) < DAY:
                    coll = prev[-1]
            pending.append((t + delay, rev, undoer, is_tool, coll))
            Bw += w
        else:
            Kw += w; Kcum += w
        Aw += w
    pending.sort()
    for when, target, undoer, is_tool, coll in pending:
        apply_undo(when * DAY, target, undoer, is_tool)
    all_tokens = [dict(token_id=str(tid), str=tk["str"], o_rev_id=tk["o"], editor=str(tk["ed"]),
                       **{"in": tk["ins"], "out": tk["outs"]}) for tid, tk in tokens.items()]
    return dict(
        all_content=dict(all_tokens=all_tokens, article_title=f"made-up-{aid}", page_id=aid, success=True),
        rev_ids=dict(revisions=[dict(id=i, editor=str(e), timestamp=ts) for (i, e, ts) in revs], page_id=aid),
        bots=[str(b) for b in bots], tool_revs=sorted(tools),
        truth={str(k): dict(kind=v["kind"], undone=v["undone"], collateral=v.get("collateral", False)) for k, v in truth.items()})


# ----------------------------------------------------------------------------- 2. parser

def is_word(s):
    return any(ch.isalnum() for ch in s)


def parse_article(art, half_life_days=HALF_LIFE_DAYS):
    """History in the service's documented shape -> list of arrival records for one article."""
    revs = sorted(art["rev_ids"]["revisions"], key=lambda r: (r["timestamp"], r["id"]))
    order = {r["id"]: k for k, r in enumerate(revs)}
    when = {r["id"]: float(r["timestamp"]) for r in revs}
    who = {r["id"]: str(r["editor"]) for r in revs}
    bots = set(art.get("bots", [])); tool_revs = set(art.get("tool_revs", []))
    added = defaultdict(list); removed = defaultdict(list); restored = defaultdict(list)
    toks = []
    for tk in art["all_content"]["all_tokens"]:
        if not is_word(tk["str"]):
            continue                                   # markup is set aside
        o = tk["o_rev_id"]
        if o not in order:
            continue
        k = len(toks); toks.append(tk)
        added[o].append(k)
        for j, rv in enumerate(tk["out"]):
            if rv in order:
                removed[rv].append((k, j))
        for j, rv in enumerate(tk["in"]):
            if rv in order:
                restored[rv].append((k, j))
    live = 0
    rows = []
    undo_edits = []                                    # (time, editor, rev) of edits that are themselves undoings
    prior_arrivals = Counter()
    for r in revs:
        rid = r["id"]; ed = who[rid]; t = when[rid]
        A = added[rid]; D = removed[rid]; R = restored[rid]
        live_before = live
        live += len(A) + len(R) - len(D)
        if order[rid] == 0:
            continue
        # is this edit itself an undoing of recent work by someone else?
        undoing = len(R)
        for (k, j) in D:
            o = toks[k]["o_rev_id"]
            if j == 0 and who[o] != ed and 0 <= t - when[o] <= WINDOW:
                undoing += 1
        total = len(A) + len(D) + len(R)
        if total == 0:
            continue
        if undoing / total >= REVERSED_SHARE:
            undo_edits.append((t, ed, rid))
            continue                                   # an undo edit, not an arrival
        changes = len(A) + len(D)
        if changes == 0:
            continue
        rev_by = Counter(); reversed_n = 0
        for k in A:
            outs = toks[k]["out"]
            if outs and outs[0] in order and who[outs[0]] != ed and 0 <= when[outs[0]] - t <= WINDOW:
                reversed_n += 1; rev_by[outs[0]] += 1
        for (k, j) in D:
            ins = toks[k]["in"]
            if len(ins) > j and ins[j] in order and who[ins[j]] != ed and 0 <= when[ins[j]] - t <= WINDOW:
                reversed_n += 1; rev_by[ins[j]] += 1
        sent_back = reversed_n / changes >= REVERSED_SHARE
        undo_rev = rev_by.most_common(1)[0][0] if rev_by else None
        owners = {str(toks[k]["editor"]) for (k, j) in D}
        registered = not ed.startswith("0|") and ed != "0"
        rows.append(dict(
            rev=rid, t=t, editor=ed, registered=registered, bot=ed in bots,
            n_added=len(A), n_removed=len(D), w=changes, live_before=live_before,
            prior=prior_arrivals[ed], sent_back=sent_back, undo_rev=undo_rev,
            undoer_bot=(undo_rev is not None and who[undo_rev] in bots),
            undoer_tool=(undo_rev in tool_revs) if undo_rev is not None else False,
            undoer_owner=(undo_rev is not None and who[undo_rev] in owners),
            year=int(t // (365.25 * DAY))))
        prior_arrivals[ed] += 1
    # collateral: one undoing edit that reversed more than one arrival
    per_undo = Counter(x["undo_rev"] for x in rows if x["sent_back"] and x["undo_rev"] is not None)
    hl = half_life_days * DAY
    K = B = 0.0; last = None
    hist = []                                          # (t, w) of kept arrivals, for "old" work
    by_ed = defaultdict(list)
    for (tt, ed_, rv) in undo_edits:
        by_ed[ed_].append((tt, rv))
    def in_sweep(undo_rev):
        if undo_rev is None:
            return False
        ed_ = who[undo_rev]; tt = when[undo_rev]
        return any(rv != undo_rev and abs(t2 - tt) <= COLLATERAL_GAP for (t2, rv) in by_ed.get(ed_, []))
    # clean-up events: an unregistered or newer editor's arrival undone by an automated account or a tool
    sweeps = sorted(x["t"] for x in rows if x["sent_back"] and (x["undoer_bot"] or x["undoer_tool"])
                    and (not x["registered"] or x["prior"] < MIN_PRIOR))
    for x in rows:
        x["collateral"] = bool(x["sent_back"] and (per_undo[x["undo_rev"]] > 1 or in_sweep(x["undo_rev"])))
        k = bisect.bisect_left(sweeps, x["t"] - SWEEP_ZONE)
        x["near_sweep"] = k < len(sweeps) and sweeps[k] <= x["t"] + SWEEP_ZONE   # timing only, never this arrival's own fate
        if last is not None:
            dec = 2.0 ** (-(x["t"] - last) / hl)
            K *= dec; B *= dec
        last = x["t"]
        x["K"] = K; x["B"] = B
        x["Kold"] = sum(w for (tt, w) in hist if x["t"] - tt > OLD_AFTER * hl)
        if not x["bot"]:
            if x["sent_back"]:
                B += x["w"]
            else:
                K += x["w"]; hist.append((x["t"], x["w"]))
    return rows


def eligible(x):
    """The one primary set, named in advance. It depends only on what the arrival is, never on its fate."""
    if x["bot"] or not x["registered"] or x["prior"] < MIN_PRIOR:
        return False
    if not (1 <= x["n_removed"] <= MAX_DISPLACED):
        return False
    if x["live_before"] > 0 and x["n_removed"] >= BLANKING_SHARE * x["live_before"]:
        return False
    if x.get("near_sweep"):
        return False
    return True


def klass(x):
    if not x["registered"]:
        return "unregistered"
    return "established" if x["prior"] >= MIN_PRIOR else "newer"


def clean(x):
    """Sent back by an ordinary editor: not an automated account, not a tool, not a sweep, not the displaced words' author."""
    return x["sent_back"] and not (x["undoer_bot"] or x["undoer_tool"] or x["undoer_owner"] or x["collateral"])


# ----------------------------------------------------------------------------- 3. analysis

def exposures(rows, fates, hl):
    """Recent kept work K and recent sent-back work B before each arrival, weights halving every hl seconds."""
    K = B = 0.0; last = None; out = []
    for x, sb in zip(rows, fates):
        if last is not None:
            dec = 2.0 ** (-(x["t"] - last) / hl)
            K *= dec; B *= dec
        last = x["t"]
        out.append((K, B))
        if not x["bot"]:
            if sb:
                B += x["w"]
            else:
                K += x["w"]
    return out


def quartile_fn(vals):
    s = sorted(vals)
    cuts = [s[int(len(s) * k / 4)] for k in (1, 2, 3)] if s else []
    return lambda v: sum(1 for c in cuts if v > c)


def tables_once(aid, rows, fates, cleans, hl):
    """2x2 tables for one article under one assignment of fates.
    'activity': recent work of any kind, high against low, within article and year.
    'share': at the same level of recent activity, kept share of recent work high against low."""
    ex = exposures(rows, fates, hl)
    idx = [k for k, x in enumerate(rows) if eligible(x)]
    if len(idx) < 8:
        return None
    A = [ex[k][0] + ex[k][1] for k in idx]
    medA = sorted(A)[len(A) // 2]
    qA = quartile_fn(A)
    shares = [ex[k][0] / (ex[k][0] + ex[k][1]) for k in idx if ex[k][0] + ex[k][1] > 0]
    medS = sorted(shares)[len(shares) // 2] if shares else 1.0
    T = {"activity": defaultdict(lambda: [0, 0, 0, 0]), "share": defaultdict(lambda: [0, 0, 0, 0])}
    for k, a in zip(idx, A):
        x = rows[k]; s = 0 if cleans[k] else 1
        T["activity"][(aid, x["year"])][(0 if a > medA else 2) + s] += 1
        if a > 0:
            sh = ex[k][0] / a
            T["share"][(aid, x["year"], qA(a))][(0 if sh > medS else 2) + s] += 1      # within article, year and activity level
    return {n: list(v.values()) for n, v in T.items()}


def article_tables(aid, rows, rng, hl_days=HALF_LIFE_DAYS, nshuf=20):
    """Observed tables, and the same after shuffling fates among arrivals of the same kind within the
    article. The shuffles give what the comparison shows when which arrivals were kept is unrelated to
    what follows, with the timing of all activity left as it was."""
    hl = hl_days * DAY
    fates = [x["sent_back"] for x in rows]; cleans = [clean(x) for x in rows]
    obs = tables_once(aid, rows, fates, cleans, hl)
    if obs is None:
        return None
    groups = defaultdict(list)
    for k, x in enumerate(rows):
        groups[klass(x)].append(k)
    shuf = []
    for _ in range(nshuf):
        f2 = list(fates); c2 = list(cleans)
        for g in groups.values():
            perm = g[:]; rng.shuffle(perm)
            for a, b in zip(g, perm):
                f2[a] = fates[b]; c2[a] = cleans[b]
        t = tables_once(aid, rows, f2, c2, hl)
        if t is not None:
            shuf.append(t)
    n = sum(1 for x in rows if eligible(x)); e = sum(1 for k, x in enumerate(rows) if eligible(x) and cleans[k])
    return dict(obs=obs, shuf=shuf, n=n, events=e)


def mh(tables):
    num = den = 0.0
    for a, b, c, d in tables:
        n = a + b + c + d
        if n:
            num += a * d / n; den += b * c / n
    return (num / den) if den > 0 and num > 0 else None


def analyse(per, rng, nboot=200):
    """per: {aid: article_tables(...)}. Odds ratios; the share comparison is reported relative to its
    shuffled reference, so that 1.0 means 'no different from shuffled fates'."""
    aids = sorted(per)
    out = {"articles": len(aids), "arrivals": sum(per[a]["n"] for a in aids), "sent_back": sum(per[a]["events"] for a in aids)}

    def stat(sample):
        act = mh([t for a in sample for t in per[a]["obs"]["activity"]])
        sh = mh([t for a in sample for t in per[a]["obs"]["share"]])
        ns = min(len(per[a]["shuf"]) for a in sample)
        ref = []
        for m in range(ns):
            v = mh([t for a in sample for t in per[a]["shuf"][m]["share"]])
            if v:
                ref.append(math.log(v))
        if not act or not sh or not ref:
            return None
        return act, sh, math.exp(math.log(sh) - sum(ref) / len(ref)), math.exp(sum(ref) / len(ref))

    full = stat(aids)
    bs = [v for v in (stat([rng.choice(aids) for _ in aids]) for _ in range(nboot)) if v]
    def rng_(k):
        v = sorted(b[k] for b in bs)
        return (v[int(0.025 * len(v))], v[int(0.975 * len(v)) - 1]) if v else (None, None)
    if full is None:
        out.update(activity=None, share=None, verdict=dict(activity="uninformative", share="uninformative"))
        return out
    out["activity"] = dict(odds_ratio=full[0], lo=rng_(0)[0], hi=rng_(0)[1])
    out["share_raw"] = full[1]; out["share_shuffled_reference"] = full[3]
    out["share"] = dict(odds_ratio=full[2], lo=rng_(2)[0], hi=rng_(2)[1])

    def call(d):
        if d["lo"] is None:
            return "uninformative"
        if d["lo"] > 1.0 and d["odds_ratio"] >= SMALLEST:
            return "raises"
        if d["hi"] < 1.0 and d["odds_ratio"] <= 1 / SMALLEST:
            return "lowers"
        if d["lo"] >= 0.8 and d["hi"] <= 1.25:
            return "no effect"
        return "uninformative"
    out["verdict"] = dict(activity=call(out["activity"]), share=call(out["share"]))
    return out


# ----------------------------------------------------------------------------- made-up power study

def one_article(args):
    world, seed, aid, hl_analysis, base = args
    global BASE_LOGIT
    BASE_LOGIT = base
    art = gen_article(world, seed, aid)
    rows = parse_article(art, hl_analysis)
    t = article_tables(aid, rows, random.Random(zlib.crc32(f"shuf|{world}|{seed}|{aid}".encode())), hl_analysis)
    truth = art["truth"]; ok = n = 0
    for x in rows:
        tr = truth.get(str(x["rev"]))
        if tr and tr["kind"] in ("est", "new", "anon", "vandal"):
            n += 1; ok += (tr["undone"] == x["sent_back"])
    return aid, t, ok, n


def power(reps, outp, hl_analysis=HALF_LIFE_DAYS, sizes=(40, 100, 200), worlds=WORLDS, base=BASE_LOGIT):
    res = {}
    with Pool() as pool:
        for world in worlds:
            res[world] = {str(n): Counter() for n in sizes}
            agree = [0, 0]; examples = []
            for rep in range(reps):
                got = pool.map(one_article, [(world, rep, aid, hl_analysis, base) for aid in range(max(sizes))], chunksize=8)
                per = {aid: t for aid, t, ok, n in got if t is not None}
                for aid, t, ok, n in got:
                    agree[0] += ok; agree[1] += n
                rng = random.Random(rep)
                for n in sizes:
                    sub = {a: per[a] for a in per if a < n}
                    r = analyse(sub, rng)
                    v = r["verdict"]
                    res[world][str(n)][f"activity:{v['activity']} | kept share:{v['share']}"] += 1
                    if rep == 0:
                        examples.append((n, r))
            res[world]["parser_agreement"] = agree[0] / max(1, agree[1])
            res[world]["example"] = examples
            print(f"\n=== world: {world}   (parser agrees with the known fate on {res[world]['parser_agreement']:.3f} of arrivals)")
            for n, r in examples:
                f = lambda d: "n/a" if not d else f"{d['odds_ratio']:.2f} [{d['lo']:.2f}, {d['hi']:.2f}]"
                print(f"  first run, {n:3d} articles: {r['arrivals']} eligible arrivals, {r['sent_back']} sent back by ordinary editors ({r['sent_back']/max(1,r['articles']):.1f} per article) | activity {f(r.get('activity'))} | kept share, raw {r.get('share_raw', float('nan')):.2f}, shuffled reference {r.get('share_shuffled_reference', float('nan')):.2f}, against reference {f(r.get('share'))}")
            for n in sizes:
                tot = sum(res[world][str(n)].values())
                print(f"  {n:3d} articles, {tot} runs: " + "; ".join(f"{k} x{v}" for k, v in res[world][str(n)].most_common()))
    json.dump({w: {k: (dict(v) if isinstance(v, Counter) else v) for k, v in d.items()} for w, d in res.items()}, open(outp, "w"), indent=1, default=str)


if __name__ == "__main__":
    if sys.argv[1] == "selfcheck":
        art = gen_article("store", 0, 1)
        rows = parse_article(art)
        P = [x for x in rows if eligible(x)]
        print("revisions", len(art["rev_ids"]["revisions"]), "tokens", len(art["all_content"]["all_tokens"]),
              "arrivals", len(rows), "eligible", len(P), "sent back by ordinary editors", sum(1 for x in P if clean(x)))
        print("size of the two made-up responses, MB:", round(len(json.dumps(art["all_content"])) / 1e6, 2),
              round(len(json.dumps(art["rev_ids"])) / 1e6, 3))
    elif sys.argv[1] == "power":
        reps = int(sys.argv[3]) if len(sys.argv) > 3 else 10
        hl = float(sys.argv[4]) if len(sys.argv) > 4 else HALF_LIFE_DAYS
        sizes = tuple(int(x) for x in sys.argv[5].split(",")) if len(sys.argv) > 5 else (40, 100, 200)
        worlds = tuple(sys.argv[6].split(",")) if len(sys.argv) > 6 else WORLDS
        base = float(sys.argv[7]) if len(sys.argv) > 7 else BASE_LOGIT
        power(reps, sys.argv[2], hl, sizes, worlds, base)
