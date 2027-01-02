"""Reviewer's copy of surface_test.gen_article with complications the author did not plant
(agent-written, review only). comp is one of:
  drift   : the baseline log-odds of being sent back drifts linearly over the article's life
            (total change per article ~ N(0, 1.2)), applies to every non-vandal arrival
  editors : established editors differ in how often they are sent back (log-odds offset N(0,1));
            in busy periods 80% of established arrivals come from two of them
  wars    : 1.5% of established arrivals start an edit war: undone by another established editor,
            then redone by the first, undone again ... 1 to 3 more rounds, hours apart
  oldrev  : with chance 0.5% before each arrival, an established editor reverts the article to the version before
            the last 3 to 8 arrivals, in one revision (sweeping away good edits)
  hidbots : an automated account not on the list makes 15% of arrivals (small, never sent back,
            in runs), and one of the two undoing automated accounts is missing from the list
  waves   : vandal share rises from 20% to 60% during busy periods (vandal waves coincide with
            bursts of good edits)
Nothing else is changed; with comp=None this reproduces S0.gen_article exactly.
"""
import math, random, zlib

DAY = 86400.0
BASE_LOGIT = -2.2


def sigmoid(x):
    return 1.0 / (1.0 + math.exp(-x))


def gen_article(world, seed, aid, years=8.0, beta=0.6, half_life=30.0, comp=None):
    rng = random.Random(zlib.crc32(f"{world}|{seed}|{aid}".encode()))
    base = rng.gauss(BASE_LOGIT, 0.5)
    rate = math.exp(rng.gauss(math.log(0.15), 0.6))
    est = [1000 + aid * 20 + k for k in range(8)]
    bots = [900001, 900002]
    rng2 = random.Random(zlib.crc32(f"comp|{comp}|{world}|{seed}|{aid}".encode()))   # complication draws, separate stream
    drift = rng2.gauss(0, 1.2) if comp == "drift" else 0.0
    ed_off = {e: rng2.gauss(0, 1.0) for e in est} if comp == "editors" else {}
    busy_pair = []
    hid_bot = 900003
    tools = set()
    next_new = [5_000_000 + aid * 10_000]
    rev_counter = [aid * 1_000_000]
    tok_counter = [0]
    tokens = {}; live = []; revs = []; truth = {}
    pending = []                # (time, seq, action, payload)
    seq = [0]
    Kw = Bw = Aw = Kcum = 0.0
    t = 0.0; last = 0.0
    burst_until = -1.0
    next_oldrev = 1e18
    bot_run_until = -1.0

    def push(when, action, payload):
        seq[0] += 1
        pending.append((when, seq[0], action, payload))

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

    def reverse_into(u, info):
        """In revision u, restore what info removed and remove what info added. Returns (restored, removed)."""
        rest, rem = [], []
        for tid in info["removed"]:
            tk = tokens[tid]
            if len(tk["outs"]) > len(tk["ins"]):
                tk["ins"].append(u); live.append(tid); rest.append(tid)
        for tid in info["added"]:
            tk = tokens[tid]
            if len(tk["outs"]) == len(tk["ins"]):
                tk["outs"].append(u); rem.append(tid)
                try:
                    live.remove(tid)
                except ValueError:
                    pass
        return rest, rem

    def apply_undo(when, target, undoer, is_tool):
        u = new_rev(undoer, when)
        if is_tool:
            tools.add(u)
        rest, rem = reverse_into(u, truth[target])
        truth[u] = dict(kind="undo", undone=False, removed=rem, added=rest)
        return u

    end = years * 365.0

    def run_pending(upto):
        pending.sort()
        while pending and pending[0][0] <= upto:
            when, _, action, p = pending.pop(0)
            if action == "undo":
                target, undoer, is_tool, coll = p
                apply_undo(when * DAY, target, undoer, is_tool)
                if coll is not None and not truth[coll]["undone"]:
                    truth[coll]["undone"] = True; truth[coll]["collateral"] = True
                    apply_undo(when * DAY + 1, coll, undoer, is_tool)
            elif action == "war":
                # p = (rev being reversed, editor doing it, other editor, rounds left)
                target, doer, other, left = p
                u = apply_undo(when * DAY, target, doer, False)
                if left > 0:
                    push(when + rng2.uniform(0.02, 0.4), "war", (u, other, doer, left - 1))
            pending.sort()

    while True:
        busy = t < burst_until
        r = rate * (5.0 if busy else 1.0)
        t += rng.expovariate(r)
        if t > end:
            break
        if t >= burst_until and rng.random() < 0.003 * (t - last):
            burst_until = t + rng.uniform(5, 15)
            busy_pair = rng2.sample(est, 2)
        dec = 2.0 ** (-(t - last) / half_life)
        Kw *= dec; Bw *= dec; Aw *= dec
        last = t
        run_pending(t)
        # reverts to an older version
        if comp == "oldrev" and rng2.random() < 0.005:
            next_oldrev = t
        while comp == "oldrev" and next_oldrev <= t:
            cand = [rv for rv, v in truth.items() if v.get("kind") in ("est", "new", "anon", "vandal") and not v["undone"]][-rng2.randint(3, 8):]
            if cand:
                ed_ = rng2.choice(est)
                u = new_rev(ed_, max(next_oldrev * DAY, revs[-1][2] + 1))
                rest_all, rem_all = [], []
                for rv in reversed(cand):
                    a, b = reverse_into(u, truth[rv]); rest_all += a; rem_all += b
                    truth[rv]["undone"] = True; truth[rv]["collateral"] = True
                truth[u] = dict(kind="undo", undone=False, removed=rem_all, added=rest_all)
            next_oldrev = 1e18
        x = rng.random()
        vshare = 0.20
        if comp == "waves" and busy:
            vshare = 0.60
        if comp == "hidbots" and (t < bot_run_until or rng2.random() < 0.02):
            if t >= bot_run_until:
                bot_run_until = t + rng2.uniform(1, 4)
            if rng2.random() < 0.7:
                kind = "bot"; editor = hid_bot
            else:
                kind = None
        else:
            kind = None
        if kind is None:
            cut_est = 0.55 * (1 - vshare) / 0.80; cut_new = cut_est + 0.15 * (1 - vshare) / 0.80; cut_anon = cut_new + 0.10 * (1 - vshare) / 0.80
            if x < cut_est:
                kind = "est"
                editor = rng.choice(est)
                if comp == "editors" and busy and rng2.random() < 0.8:
                    editor = rng2.choice(busy_pair)
            elif x < cut_new:
                kind = "new"; next_new[0] += 1; editor = next_new[0]
            elif x < cut_anon:
                kind = "anon"; editor = f"0|10.0.{rng.randrange(255)}.{rng.randrange(255)}"
            else:
                kind = "vandal"; editor = f"0|10.1.{rng.randrange(255)}.{rng.randrange(255)}"
        if not live:
            continue
        if kind == "vandal" and rng.random() < 0.3:
            d = int(len(live) * rng.uniform(0.6, 1.0)); a = rng.randrange(0, 5)
        elif kind == "vandal":
            d = rng.randrange(1, 11); a = rng.randrange(1, 31)
        elif kind == "bot":
            d = rng2.randrange(1, 4); a = rng2.randrange(1, 4)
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
        war = False
        if kind == "vandal":
            p = 0.92
        elif kind == "bot":
            p = 0.0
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
            extra = drift * (t / end - 0.5) + ed_off.get(editor, 0.0)
            p = sigmoid(base + (0.6 if kind == "new" else 0.0) + (0.3 if kind == "anon" else 0.0) + eff + extra)
            if comp == "wars" and kind == "est" and rng2.random() < 0.015:
                war = True
        undone = war or (rng.random() < p)
        truth[rev] = dict(kind=kind, undone=undone, removed=removed, added=added, w=w)
        if war:
            other = rng2.choice([e for e in est if e != editor])
            push(t + rng2.uniform(0.02, 0.4), "war", (rev, other, editor, rng2.randint(1, 3)))
            Bw += w
        elif undone:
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
            push(t + delay, "undo", (rev, undoer, is_tool, coll))
            Bw += w
        else:
            Kw += w; Kcum += w
        Aw += w
    run_pending(1e18)
    listed_bots = bots if comp != "hidbots" else [900001]
    all_tokens = [dict(token_id=str(tid), str=tk["str"], o_rev_id=tk["o"], editor=str(tk["ed"]),
                       **{"in": tk["ins"], "out": tk["outs"]}) for tid, tk in tokens.items()]
    return dict(
        all_content=dict(all_tokens=all_tokens, article_title=f"made-up-{aid}", page_id=aid, success=True),
        rev_ids=dict(revisions=[dict(id=i, editor=str(e), timestamp=ts) for (i, e, ts) in revs], page_id=aid),
        bots=[str(b) for b in listed_bots], tool_revs=sorted(tools),
        truth={str(k): dict(kind=v["kind"], undone=v["undone"], collateral=v.get("collateral", False)) for k, v in truth.items()})
