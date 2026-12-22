#!/usr/bin/env python3
"""Surface test: analysis code, and made-up records with a known answer to test it on.

Agent-written, 2026-11-12 (version 8, after the independent code review and its recheck, both of the same day).
Standard library only. NO real data is fetched by this file. It can READ files that
surface_fetch.py saved, through load_fetched(), once a fetch has been approved and run.

Parts:
  1. gen_article(): a made-up article history in the SAME SHAPE the public word-history service
     documents (all_tokens with o_rev_id / editor / in / out / str; a revision list with
     id / editor / timestamp), under a chosen "world" (the law that decides whether an arrival is
     sent back), with optional complications the world does not contain. The world is the known answer.
  2. parse_article(): turns a history of that shape into a table of arrivals. This is the code
     that would run on real histories.
  2b. write_fetched() / load_fetched(): the file layout surface_fetch.py saves, and its reader.
  3. analyse(): the comparisons and verdicts.

Usage: python3 surface_test.py selfcheck
       python3 surface_test.py run <label> <world> <articles> <runs> <first seed> [key=value ...]
           keys: base, hl (days), window (hours), comp (comma-separated complications), beta, smallest, out
"""
import sys, os, re, json, math, random, zlib, bisect
from datetime import datetime, timezone
from collections import Counter, defaultdict
from multiprocessing import Pool

DAY = 86400.0
WINDOW = 2 * DAY           # an arrival is "sent back" if reversed within 48 hours
REVERSED_SHARE = 0.9       # ...to at least this share of its changes, by someone else
HALF_LIFE_DAYS = 30.0      # weight of past work halves every this many days (to be fixed from the pilot)
MAX_DISPLACED = 30         # primary analysis: small displacements only
BLANKING_SHARE = 0.5       # an arrival removing at least this share of the live words is blanking
MIN_PRIOR = 3              # "established" = registered, with at least this many earlier arrivals here
BASE_LOGIT = -2.2          # made-up records only: typical chance of being sent back, on the log-odds scale
SESSION_GAP = 3600.0       # consecutive saves by one editor, each within an hour of the last, are one session
SESSION_MAX_SPAN = 3 * 3600.0   # ...and a session never spans more than three hours
RESTORE_SHARE = 0.25       # an edit adding almost nothing new, with at least this share of restored words, is a return to an older version
SWEEP_ZONE = 1 * DAY       # arrivals within this long of a clean-up event are set aside, whatever their own fate
SMALLEST = 1.15            # smallest ratio counted as an effect (set from the made-up no-dependence runs, the same runs it is judged on)
EPOCH0 = 1104537600        # made-up records only: 2005-01-01, so that timestamps look like the service's

# ----------------------------------------------------------------------------- 1. made-up records

WORLDS = ("store", "watch", "memory", "soften", "none")
COMPLICATIONS = ("drift", "editors", "wars", "oldrev", "hidbots", "waves", "split", "messy")


def sigmoid(x):
    return 1.0 / (1.0 + math.exp(-x))


def iso(seconds):
    return datetime.fromtimestamp(EPOCH0 + int(round(seconds)), timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def gen_article(world, seed, aid, years=8.0, beta=0.6, half_life=30.0, comp=None, rate_mid=0.15):
    """Made-up history. comp: None, or complications joined by commas (the first six are the code
    reviewer's, from its generator; 'split' is added here):
      drift   : the baseline chance of being sent back drifts over the article's life
      editors : established editors differ in how often they are sent back; busy periods are dominated by two
      wars    : 1.5% of established arrivals start an undo / redo / undo exchange of 1 to 3 more rounds
      oldrev  : now and then an established editor returns the article to the version before the last 3 to 8 arrivals
      hidbots : an automated account missing from the list makes 15% of arrivals, and one undoing automated account is unlisted
      waves   : the vandal share rises from 20% to 60% in busy periods
      split   : 40% of ordinary arrivals are made in 2 or 3 consecutive saves minutes apart, sometimes rewriting their own words
      messy   : 10% of undoings come late (2 to 10 days), 20% are partial (60 to 85% of the changes), and 3% of kept
                established arrivals are taken back by their own author some hours later
    """
    C = set(comp.split(",")) if comp else set()
    rng = random.Random(zlib.crc32(f"{world}|{seed}|{aid}".encode()))
    base = rng.gauss(BASE_LOGIT, 0.5)
    rate = math.exp(rng.gauss(math.log(rate_mid), 0.6))      # arrivals per day
    est = [1000 + aid * 20 + k for k in range(8)]
    bots = [900001, 900002]
    rng2 = random.Random(zlib.crc32(f"comp|{comp}|{world}|{seed}|{aid}".encode()))   # complication draws, a separate stream
    drift = rng2.gauss(0, 1.2) if "drift" in C else 0.0
    ed_off = {e: rng2.gauss(0, 1.0) for e in est} if "editors" in C else {}
    busy_pair = []
    hid_bot = 900003
    tools = set(); ident = set()
    next_new = [5_000_000 + aid * 10_000]
    rev_counter = [aid * 1_000_000]
    tok_counter = [0]
    tokens = {}; live = []; revs = []; truth = {}
    pending = []                # (time in days, sequence number, action, payload)
    seq = [0]
    Kw = Bw = Aw = Kcum = 0.0
    t = 0.0; last = 0.0
    burst_until = -1.0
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

    def reverse_into(u, info, frac=1.0):
        rest, rem = [], []
        for tid in info["removed"][:max(1, int(round(frac * len(info["removed"]))))] if info["removed"] else []:
            tk = tokens[tid]
            if len(tk["outs"]) > len(tk["ins"]):                # currently out
                tk["ins"].append(u); live.append(tid); rest.append(tid)
        for tid in info["added"][:max(1, int(round(frac * len(info["added"]))))] if info["added"] else []:
            tk = tokens[tid]
            if len(tk["outs"]) == len(tk["ins"]):               # currently live
                tk["outs"].append(u); rem.append(tid)
                try:
                    live.remove(tid)
                except ValueError:
                    pass
        return rest, rem

    def apply_undo(when, target, undoer, is_tool, frac=1.0):
        u = new_rev(undoer, when)
        if is_tool:
            tools.add(u)
        rest, rem = reverse_into(u, truth[target], frac)
        truth[u] = dict(kind="undo", undone=False, removed=rem, added=rest)
        return u

    end = years * 365.0

    def run_pending(upto):
        pending.sort()
        while pending and pending[0][0] <= upto:
            when, _, action, p = pending.pop(0)
            if action == "selfundo":
                apply_undo(when * DAY, p[0], p[1], False)
            elif action == "undo":
                target, undoer, is_tool, coll = p[:4]
                apply_undo(when * DAY, target, undoer, is_tool, p[4] if len(p) > 4 else 1.0)
                if coll is not None and not truth[coll]["undone"]:
                    truth[coll]["undone"] = True; truth[coll]["collateral"] = True
                    apply_undo(when * DAY + 1, coll, undoer, is_tool)
            elif action == "war":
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
        if "oldrev" in C and rng2.random() < 0.005:              # return to an older version
            cand = [rv for rv, v in truth.items() if v.get("kind") in ("est", "new", "anon", "vandal") and not v["undone"]][-rng2.randint(3, 8):]
            if cand:
                ed_ = rng2.choice(est)
                u = new_rev(ed_, max(t * DAY - 60, revs[-1][2] + 1))
                rest_all, rem_all = [], []
                for rv in reversed(cand):
                    a_, b_ = reverse_into(u, truth[rv]); rest_all += a_; rem_all += b_
                    truth[rv]["undone"] = True; truth[rv]["collateral"] = True
                truth[u] = dict(kind="undo", undone=False, removed=rem_all, added=rest_all)
                ident.add(u)
        x = rng.random()
        vshare = 0.60 if ("waves" in C and busy) else 0.20
        kind = None
        if "hidbots" in C and rng2.random() < 0.15:
            kind = "bot"; editor = hid_bot
        if kind is None:
            cut_est = 0.55 * (1 - vshare) / 0.80; cut_new = cut_est + 0.15 * (1 - vshare) / 0.80; cut_anon = cut_new + 0.10 * (1 - vshare) / 0.80
            if x < cut_est:
                kind = "est"
                editor = rng.choice(est)
                if "editors" in C and busy and rng2.random() < 0.8:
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
        nparts = 1
        if "split" in C and kind in ("est", "new", "anon") and d + a >= 3 and rng2.random() < 0.4:
            nparts = rng2.randint(2, 3)
        part_revs = [new_rev(editor, t * DAY + 150.0 * k) for k in range(nparts)]
        rev = part_revs[0]
        removed = live[pos:pos + d]
        owners = {tokens[tid]["ed"] for tid in removed}
        del live[pos:pos + d]
        for n_, tid in enumerate(removed):
            tokens[tid]["outs"].append(part_revs[n_ % nparts])
        added = []
        for k in range(nparts):
            n_k = a // nparts + (1 if k < a % nparts else 0)
            added += add_tokens(part_revs[k], editor, n_k, pos)
        w = d + a
        if nparts > 1 and rng2.random() < 0.3:                   # the last save rewrites a few of the first save's own words
            own = [tid for tid in added if tokens[tid]["o"] == part_revs[0]][:2]
            for tid in own:
                tokens[tid]["outs"].append(part_revs[-1]); live.remove(tid); added.remove(tid)
            w -= 2 * len(own)
        for pr in part_revs[1:]:
            truth[pr] = dict(kind="part", undone=False)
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
            if "wars" in C and kind == "est" and rng2.random() < 0.015:
                war = True
        undone = war or (rng.random() < p)
        truth[rev] = dict(kind=kind, undone=undone, removed=removed, added=added, w=w, war=war)
        if war:
            other = rng2.choice([e for e in est if e != editor])
            push(t + rng2.uniform(0.02, 0.4), "war", (rev, other, editor, rng2.randint(1, 3)))
            Bw += w
        elif undone:
            delay = min(rng.expovariate(1 / 0.2), 1.5)
            if nparts > 1:
                delay = max(delay, 0.01)                         # after the last save of a split arrival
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
            frac = 1.0
            if "messy" in C and kind != "vandal":
                z = rng2.random()
                if z < 0.10:
                    delay = rng2.uniform(2.2, 10.0)              # too late to count as sent back
                elif z < 0.30:
                    frac = rng2.uniform(0.6, 0.85)               # too partial to count as sent back
            push(t + delay, "undo", (rev, undoer, is_tool, coll, frac))
            Bw += w
        else:
            Kw += w; Kcum += w
            if "messy" in C and kind == "est" and rng2.random() < 0.03:
                push(t + rng2.uniform(0.1, 0.8), "selfundo", (rev, editor))
        Aw += w
    run_pending(1e18)
    listed_bots = bots if "hidbots" not in C else [900001]
    all_tokens = [dict(token_id=tid, str=tk["str"], o_rev_id=tk["o"], editor=str(tk["ed"]),
                       **{"in": tk["ins"], "out": tk["outs"]}) for tid, tk in tokens.items()]
    return dict(
        all_content=dict(all_tokens=all_tokens, article_title=f"made-up-{aid}", page_id=aid, success=True),
        rev_ids=dict(revisions=[dict(id=i, editor=str(e), timestamp=iso(ts)) for (i, e, ts) in revs], page_id=aid, success=True),
        bots=[str(b) for b in listed_bots], tool_revs=sorted(tools), identity_reverts=sorted(ident), identity_sweeps=sorted(ident),
        truth={str(k): dict(kind=v["kind"], undone=v["undone"], collateral=v.get("collateral", False), war=v.get("war", False))
               for k, v in truth.items()})


# ----------------------------------------------------------------------------- 2. parser

MARKUP_WORDS = frozenset("ref cite url accessdate archiveurl archivedate http https www isbn doi pmid nbsp px thumb jpg png svg defaultsort".split())


def is_word(s):
    """A word of running text: has a letter or digit, and is not one of a short fixed list of template and link furniture."""
    return any(ch.isalnum() for ch in s) and s.lower() not in MARKUP_WORDS


def to_seconds(v):
    """Timestamp as seconds. Accepts a number, or the ISO form the services give (2003-04-11T17:22:37Z)."""
    if isinstance(v, (int, float)):
        return float(v)
    s = str(v).strip()
    try:
        return float(s)
    except ValueError:
        pass
    dt = datetime.fromisoformat(s.replace("Z", "+00:00"))
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=timezone.utc)
    return dt.timestamp()


def parse_article(art, half_life_days=HALF_LIFE_DAYS, stats=None):
    """History in the service's documented shape -> list of arrival records for one article.

    Steps. (a) Each word's life is a chain of events: added, removed, restored, removed ... Each event
    after the first reverses the one before it. (b) Consecutive saves by one editor, each within an
    hour of the last and three hours in all, with nobody in between, are one session; a word event
    reversed inside its own session did not happen. (c) Inside a session, an event that reverses
    someone's event made within 48 hours is an undoing; every other event is the session's own work.
    (d) A session that is at least 90% undoing is an undoing (of others, or of the editor's own work);
    one that adds almost nothing new and mostly restores old words, or repeats an earlier version
    exactly, is a return to an older version; anything else is an arrival, made of its own work.
    (e) An arrival is sent back if at least 90% of its own work is reversed by another editor within
    48 hours. (f) An undoing that wholly reverses the arrivals of two or more editors, however old, is
    a sweep: arrivals it sends back are set aside as not aimed at.
    """
    st = Counter()
    listed = art.get("rev_ids", {}).get("revisions") if isinstance(art.get("rev_ids"), dict) else None
    if not isinstance(listed, list) or not isinstance(art.get("all_content", {}).get("all_tokens"), list):
        raise ValueError("this article has no revision list or no word list; it cannot be read")
    st["revisions_without_an_editor"] = sum(1 for r in listed if r.get("editor") in (None, ""))
    revs = sorted(({"id": int(r["id"]), "t": to_seconds(r["timestamp"]), "ed": str(r.get("editor") or "0|unknown")}
                   for r in listed), key=lambda r: (r["t"], r["id"]))
    order = {r["id"]: k for k, r in enumerate(revs)}
    when = {r["id"]: r["t"] for r in revs}
    who = {r["id"]: r["ed"] for r in revs}
    bots = set(str(b) for b in art.get("bots", []))
    tool_revs = set(int(x) for x in art.get("tool_revs", []))
    ident = set(int(x) for x in art.get("identity_reverts", []))       # saves whose content repeats an earlier version exactly
    ident_sweeps = set(int(x) for x in art.get("identity_sweeps", []))  # ...passing over the work of two or more editors
    st["revisions"] = len(revs)
    # (a) chains of events per word
    chains = []; owner = []
    for tk in art["all_content"]["all_tokens"]:
        if not is_word(tk["str"]):
            st["tokens_markup_set_aside"] += 1
            continue
        o = int(tk["o_rev_id"])
        if o not in order:
            st["tokens_skipped_origin_missing"] += 1
            continue
        ev = [("a", o)]
        outs = tk.get("out") or []; ins = tk.get("in") or []
        for j in range(len(outs)):
            ev.append(("o", int(outs[j])))
            if j < len(ins):
                ev.append(("i", int(ins[j])))
        for i in range(1, len(ev)):
            if ev[i][1] not in order or when[ev[i][1]] < when[ev[i - 1][1]]:
                st["word_histories_cut_short"] += 1
                ev = ev[:i]
                break
        chains.append(ev); owner.append(str(tk.get("editor", "")))
    st["tokens_used"] = len(chains)
    # (b) sessions
    grp = {}; groups = []
    prev = None
    for r in revs:
        rid = r["id"]
        if (prev is not None and len(groups) > 1 and prev["ed"] == r["ed"]
                and r["t"] - prev["t"] <= SESSION_GAP and r["t"] - groups[-1]["t0"] <= SESSION_MAX_SPAN):
            groups[-1]["revs"].append(rid); groups[-1]["t1"] = r["t"]
        else:
            groups.append(dict(ed=r["ed"], t0=r["t"], t1=r["t"], revs=[rid]))
        grp[rid] = len(groups) - 1
        prev = r
    st["sessions"] = len(groups)
    gev = defaultdict(list)                                # session -> [(chain index, event index)]
    for c, ev in enumerate(chains):
        stack = []; born = False
        for kind, rv in ev:
            g = grp[rv]
            if born and kind == "i":
                kind = "a"                                 # written and dropped inside one session: the word first stays here
            born = False
            if stack and stack[-1][2] == g:
                if stack[-1][0] == "a" and kind == "o":
                    stack.pop(); born = True; st["words_added_and_removed_inside_a_session"] += 1
                    continue
                if stack[-1][0] != "a" and kind != "a":
                    stack.pop(); st["event_pairs_cancelled_inside_a_session"] += 1
                    continue
            stack.append((kind, rv, g))
        chains[c] = stack
        for i, e in enumerate(stack):
            gev[e[2]].append((c, i))
    # (c), (d), (e)
    rows = []; ginfo = {}
    live = 0
    prior_arrivals = Counter()
    wholly = defaultdict(set)                              # session -> editors whose arrivals it wholly reversed, at any age
    for gid, G in enumerate(groups):
        ed = G["ed"]
        nA = nD = nR = und_o = und_s = rev_o = rev_s = cont = dlive = 0
        rev_by = Counter(); rev_any = Counter(); owners = set()
        for (c, i) in gev.get(gid, ()):
            ch = chains[c]; kind, rv, _ = ch[i]
            dlive += -1 if kind == "o" else 1
            if i:
                p = ch[i - 1]
                if when[rv] - when[p[1]] <= WINDOW:        # an undoing, not the session's own work
                    if who[p[1]] != ed:
                        und_o += 1
                    else:
                        und_s += 1
                    continue
            if kind == "a":
                nA += 1
            elif kind == "o":
                nD += 1; owners.add(owner[c])
            else:
                nR += 1
            if i + 1 < len(ch):
                n = ch[i + 1]
                if who[n[1]] != ed:
                    rev_any[n[2]] += 1
                if when[n[1]] - when[rv] <= WINDOW:
                    if who[n[1]] != ed:
                        rev_o += 1; rev_by[n[2]] += 1
                        if i + 2 < len(ch):
                            m = ch[i + 2]
                            if who[m[1]] != who[n[1]] and when[m[1]] - when[n[1]] <= WINDOW:
                                cont += 1
                    else:
                        rev_s += 1
        live_before = live
        live += dlive
        own = nA + nD + nR
        total = own + und_o + und_s
        if gid == 0:
            ginfo[gid] = "creation"; continue
        if total == 0:
            ginfo[gid] = "empty"; st["sessions_with_no_word_change"] += 1; continue
        if own == 0 or (und_o + und_s) / total >= REVERSED_SHARE:
            kind_g = "undo" if und_o >= und_s else "selfundo"
        elif any(rv in ident for rv in G["revs"]) or (nA <= 0.1 * own and nR >= RESTORE_SHARE * own):
            kind_g = "restore"
        else:
            kind_g = "arrival"
        ginfo[gid] = kind_g
        st["sessions_" + kind_g] += 1
        if kind_g != "arrival":
            continue
        for u, cnt in rev_any.items():
            if cnt / own >= REVERSED_SHARE:
                wholly[u].add(ed)
        sent_back = rev_o / own >= REVERSED_SHARE
        withdrawn = rev_s / own >= REVERSED_SHARE          # taken back by its own author; depends on nobody else
        registered = not ed.startswith("0|") and ed != "0"
        rows.append(dict(
            rev=G["revs"][0], saves=len(G["revs"]), t=G["t0"], t_end=G["t1"], editor=ed, registered=registered,
            bot=ed in bots, n_added=nA, n_removed=nD, n_restored=nR, w=own, undoing_events=und_o + und_s, live_before=live_before,
            prior=prior_arrivals[ed], sent_back=sent_back, withdrawn=withdrawn,
            contested=bool(sent_back and cont / own >= 0.5),
            undo_g=(rev_by.most_common(1)[0][0] if rev_by else None), owners=owners,
            year=int(G["t0"] // (365.25 * DAY))))
        prior_arrivals[ed] += 1
    def sweep(ug):
        return len(wholly[ug]) > 1 or ginfo.get(ug) == "restore" or any(rv in ident_sweeps for rv in groups[ug]["revs"])
    for x in rows:
        ug = x.pop("undo_g"); owners = x.pop("owners")
        if ug is None or not x["sent_back"]:
            x.update(undo_rev=None, undo_kind=None, undo_delay=None, undoer_bot=False, undoer_tool=False, undoer_owner=False, collateral=False)
            continue
        U = groups[ug]
        x.update(undo_rev=U["revs"][0], undo_kind=ginfo.get(ug), undo_delay=U["t0"] - x["t_end"], undoer_bot=U["ed"] in bots,
                 undoer_tool=any(rv in tool_revs for rv in U["revs"]), undoer_owner=U["ed"] in owners,
                 # sent back by a sweep or a return to an older version: not aimed at this arrival
                 collateral=bool(sweep(ug)))
    # clean-up events: an unregistered or newer editor's arrival undone by an automated account or a tool
    sweeps = sorted(x["t"] for x in rows if x["sent_back"] and (x["undoer_bot"] or x["undoer_tool"])
                    and (not x["registered"] or x["prior"] < MIN_PRIOR))
    for x in rows:
        k = bisect.bisect_left(sweeps, x["t"] - SWEEP_ZONE)
        x["near_sweep"] = k < len(sweeps) and sweeps[k] <= x["t"] + SWEEP_ZONE   # timing only, never this arrival's own fate
    st["arrivals"] = len(rows)
    for key in ("sent_back", "withdrawn", "contested", "collateral", "bot"):
        st["arrivals_" + key] = sum(1 for x in rows if x[key])
    st["arrivals_made_in_several_saves"] = sum(1 for x in rows if x["saves"] > 1)
    if stats is not None:
        stats.update(st)
    return rows


def eligible(x):
    """The one primary set, named in advance. It depends only on what the arrival is and when it came,
    never on whether the place sent it back. (An arrival its own author took back within 48 hours is
    left out: that is the author's act, not the place's. Stated as a limit.)"""
    if x["bot"] or not x["registered"] or x["prior"] < MIN_PRIOR:
        return False
    if x["withdrawn"]:
        return False
    if not (1 <= x["n_removed"] <= MAX_DISPLACED):
        return False
    if x["live_before"] > 0 and x["n_removed"] >= BLANKING_SHARE * x["live_before"]:
        return False
    if x.get("near_sweep"):
        return False
    return True


def klass(x):
    """Groups within which fates are shuffled for the reference."""
    if x["bot"]:
        return "automated"
    if x["withdrawn"]:
        return "withdrawn"
    if not x["registered"]:
        return "unregistered"
    return "established" if x["prior"] >= MIN_PRIOR else "newer"


def clean(x):
    """Sent back by an ordinary editor: not an automated account, not a tool, not a sweep or a return to an
    older version, not the displaced words' author."""
    return x["sent_back"] and not (x["undoer_bot"] or x["undoer_tool"] or x["undoer_owner"] or x["collateral"])


# ----------------------------------------------------------------------------- 2b. fetched files

TOOL_TAG_PARTS = ("rollback", "huggle", "twinkle", "redwarn", "ultraviolet", "stiki", "antivandal", "swviewer")
TOOL_LINK = re.compile(r"\[\[(?:WP|Wikipedia|:en:Wikipedia|User):(?:TW|Twinkle|HG|Huggle|STiki|STIKI|RW|RedWarn|UV|Ultraviolet|IGL|Igloo|POPUPS|"
                       r"Tools/Navigation_popups|Lupin/Anti-vandal tool|VandalProof)[|\]#]")
TOOL_MARK_AT_END = re.compile(r"\((?:TW|HG|RW|UV)\)(?:\s*\(\d[\d.]*\))?\s*$")
TOOL_NAME = re.compile(r"\b(?:Huggle|STiki|RedWarn|Igloo|VandalProof)\b|using (?:Twinkle|popups)\b")
REVERT_WORD = re.compile(r"\b[Rr]evert|\b[Rr]ollback|\b[Rr]vv?\b")
ONE_CLICK_REVERT = re.compile(r"^(?:\[\[[^\]|]+\|)?Reverted(?:\]\])? (?:\d+ )?edits? by .+ to (?:the )?last (?:version|revision) by")


def tool_made(summary, tags):
    """Was this save made with the one-click revert or a named anti-vandal tool? The undo button is not a tool."""
    if any(p in str(t).lower() for t in tags or () for p in TOOL_TAG_PARTS):
        return True
    s = summary or ""
    if TOOL_LINK.search(s) or ONE_CLICK_REVERT.search(s):
        return True
    return bool(REVERT_WORD.search(s) and (TOOL_MARK_AT_END.search(s) or TOOL_NAME.search(s)))


BOT_NAME = re.compile(r"bot(?:[ _-]?(?:[0-9]{1,3}|[ivx]{1,4}|ng))?$", re.I)
NOT_BOT = re.compile(r"not[ _-]?an?[ _-]?bot$", re.I)
WORDS_ENDING_IN_BOT = frozenset("talbot abbot cabot sabot turbot burbot jabot robot".split())


def looks_automated(name):
    """Does an account's name end the way automated accounts' names do? Used for accounts no longer on the list."""
    name = (name or "").strip()
    m = BOT_NAME.search(name)
    if not m or NOT_BOT.search(name[:m.start() + 3]):
        return False
    last_word = re.split(r"[ _.!/-]", name[:m.start() + 3])[-1].lower()
    return last_word not in WORDS_ENDING_IN_BOT


def _mw_revisions(d):
    pages = d.get("query", {}).get("pages", [])
    if isinstance(pages, dict):
        pages = list(pages.values())
    return [r for p in pages for r in p.get("revisions", [])]


def load_fetched(out_dir, slug):
    """Files saved by surface_fetch.py for one article -> (the dict parse_article expects, a report).
    Automated accounts are matched by user id: the listed ones, plus any account whose name ends the way
    automated accounts' names do. Tool-made undoings are found from each revision's tags and edit summary.
    Returns to an earlier version are found from repeated content fingerprints."""
    rd = lambda name: json.load(open(os.path.join(out_dir, name)))
    rev_ids = rd(f"{slug}_rev_ids.json"); content = rd(f"{slug}_all_content.json")
    report = Counter()
    for name, d, key in (("revision list", rev_ids, "revisions"), ("word history", content, "all_tokens")):
        if not isinstance(d, dict) or d.get("success") is False or not isinstance(d.get(key), list):
            raise ValueError(f"{slug}: the saved {name} is not usable: {str(d)[:120]}")
    mw = []
    part = 0
    while os.path.exists(os.path.join(out_dir, f"{slug}_tags_{part}.json")):
        mw += _mw_revisions(rd(f"{slug}_tags_{part}.json")); part += 1
    listed = rd("bots.json")
    bot_ids = {str(b["userid"]) for b in listed if isinstance(b, dict) and "userid" in b}
    bot_names = {b["name"] for b in listed if isinstance(b, dict) and "name" in b}
    by_id = {int(r["revid"]): r for r in mw}
    tool_revs = set(); seen_sha = {}; identity = set(); sweeps = set(); by_name_only = set()
    ordered = sorted(mw, key=lambda r: (to_seconds(r["timestamp"]), r["revid"]))
    for i, r in enumerate(ordered):
        rid = int(r["revid"]); name = r.get("user") or ""
        if name in bot_names or looks_automated(name):
            if r.get("userid"):
                if str(r["userid"]) not in bot_ids and name not in bot_names:
                    report["automated_by_name_only"] += 1; by_name_only.add(name)
                bot_ids.add(str(r["userid"]))
        if tool_made(r.get("comment"), r.get("tags")):
            tool_revs.add(rid)
        sha = r.get("sha1")
        if sha:
            j = seen_sha.get(sha)
            if j is not None and j < i - 1:                    # same content as an earlier version, with saves in between
                identity.add(rid)
                passed = {(x.get("user") or f"hidden{k}") for k, x in enumerate(ordered[j + 1:i])} - {name}
                if len(passed) > 1:
                    sweeps.add(rid)                            # it passed over the work of two or more editors
            seen_sha[sha] = i
    # does the word-history service name editors by user id, as assumed?
    agree = n = 0; iso_ok = True
    for r in rev_ids.get("revisions", []):
        m = by_id.get(int(r["id"]))
        if not isinstance(r["timestamp"], (int, float)) and "T" not in str(r["timestamp"]):
            iso_ok = False
        if m is None:
            report["revisions_missing_from_the_encyclopedia_list"] += 1
            continue
        ed = str(r.get("editor") or "")
        if not ed or ed.startswith("0|") or not m.get("userid"):
            continue
        n += 1; agree += (ed == str(m["userid"]))
    report["editor_ids_checked"] = n; report["editor_ids_agree"] = agree
    if n >= 20 and agree / n < 0.95:
        raise ValueError(f"{slug}: the word-history service's editor field matches the encyclopedia's user ids on only {agree} of {n} revisions; "
                         "automated accounts could not be recognised, so this article is not read")
    report["timestamps_parse"] = int(iso_ok)
    report["tool_made_revisions"] = len(tool_revs); report["exact_repeats_of_an_earlier_version"] = len(identity)
    report["returns_passing_over_two_or_more_editors"] = len(sweeps)
    report["names_automated_by_name_only"] = sorted(by_name_only)
    report["tagged_reverted"] = sum(1 for r in mw if "mw-reverted" in r.get("tags", []))
    art = dict(all_content=content, rev_ids=rev_ids, bots=sorted(bot_ids), tool_revs=sorted(tool_revs),
               identity_reverts=sorted(identity), identity_sweeps=sorted(sweeps),
               tagged_reverted=sorted(int(r["revid"]) for r in mw if "mw-reverted" in r.get("tags", [])))
    return art, report


def write_fetched(art, out_dir, slug, names=None):
    """Made-up records only: write an article in the file layout surface_fetch.py saves, so the reader can be tested."""
    os.makedirs(out_dir, exist_ok=True)
    names = names or {}
    json.dump(art["rev_ids"], open(os.path.join(out_dir, f"{slug}_rev_ids.json"), "w"))
    json.dump(art["all_content"], open(os.path.join(out_dir, f"{slug}_all_content.json"), "w"))
    tools = set(art["tool_revs"]); ident = set(art.get("identity_reverts", []))
    out = []; parent = 0; k = 0
    for r in art["rev_ids"]["revisions"]:
        ed = str(r["editor"]); anon = ed.startswith("0|")
        rec = dict(revid=r["id"], parentid=parent, timestamp=r["timestamp"],
                   user=(ed[2:] if anon else names.get(ed, f"Editor{ed}")), comment="", tags=[],
                   sha1=(f"old{k}" if r["id"] in ident else f"s{r['id']}"))
        if anon:
            rec["anon"] = ""; rec["userid"] = 0
        else:
            rec["userid"] = int(ed)
        if r["id"] in tools:
            if k % 2:
                rec["tags"] = ["mw-rollback"]
            else:
                rec["comment"] = "Reverted 1 edit by Someone identified as vandalism (HG)"
            k += 1
        out.append(rec); parent = r["id"]
    for i, r in enumerate(out):                                # a return to an older version repeats an earlier fingerprint
        if r["revid"] in ident and i >= 3:
            r["sha1"] = out[i - 3]["sha1"]
    for part in range(0, max(1, len(out)), 500):
        json.dump(dict(query=dict(pages=[dict(pageid=1, title="made-up", revisions=out[part:part + 500])])),
                  open(os.path.join(out_dir, f"{slug}_tags_{part // 500}.json"), "w"))
    json.dump([dict(userid=int(b), name=names.get(str(b), f"Editor{b}")) for b in art["bots"]],
              open(os.path.join(out_dir, "bots.json"), "w"))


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
        if not x["bot"] and not x["withdrawn"]:      # automated work and work its own author took back count on neither side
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

    # the pooled ratio is a ratio of sums over articles, so each article's two sums are worked out once
    def nd(tables):
        num = den = 0.0
        for a, b, c, d in tables:
            n = a + b + c + d
            if n:
                num += a * d / n; den += b * c / n
        return num, den
    pre = {a: (nd(per[a]["obs"]["activity"]), nd(per[a]["obs"]["share"]), [nd(t["share"]) for t in per[a]["shuf"]]) for a in aids}

    def ratio(pairs):
        num = sum(p[0] for p in pairs); den = sum(p[1] for p in pairs)
        return (num / den) if den > 0 and num > 0 else None

    def stat(sample):
        act = ratio([pre[a][0] for a in sample])
        sh = ratio([pre[a][1] for a in sample])
        ns = min(len(pre[a][2]) for a in sample)
        ref = []
        for m in range(ns):
            v = ratio([pre[a][2][m] for a in sample])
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


# ----------------------------------------------------------------------------- made-up studies

def _job(args):
    world, seed, aid, cfg = args
    g = globals()
    g["BASE_LOGIT"] = cfg.get("base", -3.0)
    if "window" in cfg:
        g["WINDOW"] = cfg["window"] * 3600.0
    art = gen_article(world, seed, aid, beta=cfg.get("beta", 0.6), comp=cfg.get("comp"), years=cfg.get("years", 8.0), rate_mid=cfg.get("rate", 0.15))
    if not cfg.get("ident", 0):                            # by default the made-up content fingerprints are withheld: they would
        art["identity_reverts"] = []; art["identity_sweeps"] = []   # hand the reader exactly the planted returns, which a real one would not
    st = Counter()
    rows = parse_article(art, cfg.get("hl", HALF_LIFE_DAYS), st)
    t = article_tables(aid, rows, random.Random(zlib.crc32(f"shuf|{world}|{seed}|{aid}".encode())), cfg.get("hl", HALF_LIFE_DAYS))
    truth = art["truth"]; ok = n = 0
    for x in rows:
        tr = truth.get(str(x["rev"]))
        if tr and tr["kind"] in ("est", "new", "anon", "vandal"):
            n += 1; ok += (tr["undone"] == x["sent_back"])
    return aid, t, ok, n, dict(st)


def run(label, world, nart, reps, rep0, cfg, out=None):
    g = globals()
    if "smallest" in cfg:
        g["SMALLEST"] = cfg["smallest"]
    verdicts = Counter(); recs = []; agree = [0, 0]; stats = Counter()
    with Pool() as pool:
        for rep in range(rep0, rep0 + reps):
            got = pool.map(_job, [(world, rep, aid, cfg) for aid in range(nart)], chunksize=4)
            per = {aid: t for aid, t, ok, n, st in got if t is not None}
            for _, _, ok, n, st in got:
                agree[0] += ok; agree[1] += n; stats.update(st)
            r = analyse(per, random.Random(rep))
            v = r["verdict"]
            verdicts[f"activity:{v['activity']} | kept share:{v['share']}"] += 1
            recs.append(dict(rep=rep, act=r.get("activity"), share=r.get("share"), raw=r.get("share_raw"),
                             ref=r.get("share_shuffled_reference"), ev=r["sent_back"], n=r["arrivals"], arts=r["articles"], verdict=v))
    gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
    sh = [x["share"]["odds_ratio"] for x in recs if x["share"]]; ac = [x["act"]["odds_ratio"] for x in recs if x["act"]]
    cnt = lambda key, vals: sum(1 for x in recs if x["verdict"][key] in vals)
    print(f"[{label}] world={world} cfg={cfg} articles={nart} runs={reps} | reader agrees with the planted fate on "
          f"{agree[0] / max(1, agree[1]):.4f} | eligible arrivals per article {sum(x['n'] for x in recs) / reps / nart:.1f}, "
          f"sent back by ordinary editors per article {sum(x['ev'] for x in recs) / reps / nart:.1f}")
    print(f"   kept share against reference: mean {gm(sh):.3f}, range {min(sh):.2f} to {max(sh):.2f}; "
          f"raises {cnt('share', ('raises',))}, lowers {cnt('share', ('lowers',))}, no effect {cnt('share', ('no effect',))}, "
          f"uninformative {cnt('share', ('uninformative',))} of {reps}")
    print(f"   activity: mean {gm(ac):.3f}, range {min(ac):.2f} to {max(ac):.2f}; raises {cnt('activity', ('raises',))}, "
          f"lowers {cnt('activity', ('lowers',))} of {reps}")
    keys = ["sessions_arrival", "sessions_undo", "sessions_selfundo", "sessions_restore", "arrivals_contested",
            "arrivals_withdrawn", "arrivals_collateral", "arrivals_made_in_several_saves", "tokens_skipped_origin_missing", "word_histories_cut_short"]
    print("   per article: " + ", ".join(f"{k} {stats[k] / reps / nart:.1f}" for k in keys if stats[k]))
    sys.stdout.flush()
    if out:
        json.dump(dict(label=label, world=world, cfg=cfg, articles=nart, runs=recs, verdicts=dict(verdicts)), open(out, "w"), default=str)
    return recs


# ----------------------------------------------------------------------------- self-check on hand-built histories

class _Hist:
    """Hand-built history in the service's shape (the cases are the code reviewer's, plus four)."""
    H = 3600.0; T0 = 1_000_000_000.0

    def __init__(self, iso_times=False):
        self.revs = []; self.toks = []; self.live = []; self.iso = iso_times

    def rev(self, rid, ed, hours):
        t = self.T0 + hours * self.H
        self.revs.append(dict(id=rid, editor=ed, timestamp=(datetime.fromtimestamp(t, timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ") if self.iso else t)))

    def add(self, rid, ed, n):
        ids = []
        for _ in range(n):
            self.toks.append({"token_id": len(self.toks), "str": f"w{len(self.toks)}", "o_rev_id": rid, "editor": ed, "in": [], "out": []})
            ids.append(len(self.toks) - 1); self.live.append(len(self.toks) - 1)
        return ids

    def remove(self, rid, ids):
        for i in ids:
            self.toks[i]["out"].append(rid); self.live.remove(i)

    def restore(self, rid, ids):
        for i in ids:
            self.toks[i]["in"].append(rid); self.live.append(i)

    def art(self, **kw):
        return dict(all_content=dict(all_tokens=self.toks), rev_ids=dict(revisions=self.revs), **kw)


def _base(iso_times=False):
    h = _Hist(iso_times); h.rev(1, "100", 0); h.add(1, "100", 200)
    hr = 1
    for k in range(9):                                     # nine small kept edits, so editors 10, 20, 30 are established
        ed = ["10", "20", "30"][k % 3]; rid = 2 + k; hr += 100
        h.rev(rid, ed, hr); old = h.live[:2]; h.remove(rid, old); h.add(rid, ed, 2)
    return h, hr


def selfcheck():
    fails = []

    def check(name, cond):
        print(("  ok   " if cond else "  FAIL ") + name)
        if not cond:
            fails.append(name)

    def parsed(h, **kw):
        st = Counter(); rows = parse_article(h.art(**kw), stats=st)
        return {x["rev"]: x for x in rows}, st

    for iso_times in (False, True):
        h, hr = _base(iso_times)
        h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
        h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
        R, st = parsed(h)
        check(f"1 plain undo ({'ISO' if iso_times else 'numeric'} timestamps): the arrival is sent back by an ordinary editor, the undo is not an arrival",
              50 in R and R[50]["sent_back"] and clean(R[50]) and eligible(R[50]) and 51 not in R and not R[50]["contested"])

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
    h.rev(52, "10", hr + 102); h.restore(52, new); h.remove(52, a)
    h.rev(53, "20", hr + 103); h.remove(53, new); h.restore(53, a)
    R, st = parsed(h)
    check("2 edit war (edit, undo, redo, undo): one arrival, sent back and marked contested; the redo and both undos are not arrivals",
          50 in R and R[50]["sent_back"] and R[50]["contested"] and not ({51, 52, 53} & set(R)))

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(51, "10", hr + 100.5); h.remove(51, new); h.restore(51, a)
    R, st = parsed(h)
    check("3 self-revert half an hour later, nothing in between: no arrival at all", 50 not in R and 51 not in R)

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(51, "30", hr + 102); b = h.live[40:42]; h.remove(51, b); h.add(51, "30", 2)
    h.rev(52, "10", hr + 105); h.remove(52, new); h.restore(52, a)
    R, st = parsed(h)
    check("3b self-revert five hours later, after someone else's edit: the first is marked withdrawn and left out, the self-revert is not an arrival",
          50 in R and R[50]["withdrawn"] and not R[50]["sent_back"] and not eligible(R[50]) and 52 not in R and 51 in R and not R[51]["sent_back"])

    for gap, tag in ((1.0, "4 undo in two steps an hour apart"), (0.05, "4b undo in two steps three minutes apart")):
        h, hr = _base()
        h.rev(50, "10", hr + 100); a = h.live[5:15]; h.remove(50, a); new = h.add(50, "10", 10)
        h.rev(51, "20", hr + 101); h.remove(51, new[:5]); h.restore(51, a[:5])
        h.rev(52, "20", hr + 101 + gap); h.remove(52, new[5:]); h.restore(52, a[5:])
        R, st = parsed(h)
        check(f"{tag}: sent back by an ordinary editor, not set aside as a sweep",
              50 in R and R[50]["sent_back"] and clean(R[50]) and not ({51, 52} & set(R)))

    for with_fingerprint in (True, False):
        h, hr = _base()
        adds = []
        for k, ed in enumerate(["10", "20", "30", "10"]):
            rid = 50 + k; h.rev(rid, ed, hr + 100 + 24 * k)
            rm = h.live[5 + k:7 + k]; h.remove(rid, rm); adds.append((rm, h.add(rid, ed, 3)))
        h.rev(60, "40", hr + 100 + 24 * 4)
        for rm, ad in adds:
            h.remove(60, [i for i in ad if i in h.live]); h.restore(60, [i for i in rm if i not in h.live])
        R, st = parsed(h, identity_reverts=[60] if with_fingerprint else [])
        check(f"5 return to the version of four days ago ({'with' if with_fingerprint else 'without'} the content fingerprint): not an arrival; "
              "the two edits under 48 hours old are sent back but set aside; the two older ones count as kept",
              60 not in R and R[53]["sent_back"] and R[53]["collateral"] and not clean(R[53]) and R[52]["sent_back"] and R[52]["collateral"]
              and not R[51]["sent_back"] and not R[50]["sent_back"])

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
    h.revs = [r for r in h.revs if r["id"] != 50]
    R, st = parsed(h)
    check("6 a revision missing from the revision list: its words are skipped and the skips are counted",
          st["tokens_skipped_origin_missing"] == 4 and st["word_histories_cut_short"] == 4)

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(49, "20", hr + 100); h.remove(49, new); h.restore(49, a)
    R, st = parsed(h)
    check("7 undo in the same second with a lower revision number: still matched", 50 in R and R[50]["sent_back"])

    h, hr = _base()
    h.rev(50, "0|192.0.2.1", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "0|192.0.2.1", 4)
    h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
    R, st = parsed(h)
    check("8 unregistered editor written as 0|address: marked unregistered, not eligible", 50 in R and not R[50]["registered"] and not eligible(R[50]))

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a)
    h.rev(51, "20", hr + 101); h.restore(51, a)
    h.rev(52, "30", hr + 300); h.remove(52, a)
    h.rev(53, "20", hr + 301); h.restore(53, a)
    R, st = parsed(h)
    check("9 the same words removed twice and restored twice: both removals are arrivals, both sent back",
          R[50]["sent_back"] and 52 in R and R[52]["sent_back"] and not ({51, 53} & set(R)))

    h, hr = _base()
    grp = []
    for k in range(3):
        rid = 50 + k; h.rev(rid, "10", hr + 100 + 0.1 * k)
        rm = h.live[5 + 3 * k:6 + 3 * k]; h.remove(rid, rm); grp.append((rm, h.add(rid, "10", 2)))
    h.rev(60, "20", hr + 101)
    for rm, ad in grp:
        h.remove(60, ad); h.restore(60, rm)
    R, st = parsed(h)
    check("10 rollback of three consecutive edits by one editor: one arrival of nine word changes, sent back by an ordinary editor",
          50 in R and R[50]["saves"] == 3 and R[50]["w"] == 9 and R[50]["sent_back"] and clean(R[50]) and not ({51, 52} & set(R)))

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(51, "30", hr + 100.5); b = h.live[40:43]; h.remove(51, b); new2 = h.add(51, "30", 3)
    h.rev(52, "20", hr + 101); h.remove(52, new + new2); h.restore(52, a + b)
    R, st = parsed(h)
    check("11 one undo reversing two different editors' arrivals: both sent back, both set aside",
          R[50]["sent_back"] and R[51]["sent_back"] and R[50]["collateral"] and R[51]["collateral"] and not clean(R[50]))

    h, hr = _base()
    h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
    h.rev(51, "777", hr + 101); h.remove(51, new); h.restore(51, a)
    R, st = parsed(h, bots=["777"])
    check("12 undone by a listed automated account (matched by user id): sent back, but not by an ordinary editor",
          R[50]["sent_back"] and R[50]["undoer_bot"] and not clean(R[50]))

    # the reader of fetched files gives the same table as the direct route
    import tempfile
    art = gen_article("store", 0, 1, comp="wars,split,messy")
    direct = parse_article(art)
    with tempfile.TemporaryDirectory() as d:
        write_fetched(art, d, "a00")
        loaded, report = load_fetched(d, "a00")
        via = parse_article(loaded)
    same = len(direct) == len(via) and all(
        all(x[k] == y[k] for k in ("rev", "sent_back", "collateral", "undoer_bot", "undoer_tool", "w", "withdrawn")) for x, y in zip(direct, via))
    check("13 reading back saved files gives the same table as the direct route; editor ids agree with the encyclopedia's list; tool-made undoings found from tags and summaries",
          same and report["editor_ids_checked"] > 0 and report["editor_ids_agree"] == report["editor_ids_checked"]
          and report["tool_made_revisions"] == len(art["tool_revs"]) and report["timestamps_parse"] == 1)
    check("14 automated-account names: recognised endings, and ordinary surnames left alone",
          all(looks_automated(n) for n in ("ClueBot NG", "SmackBot", "AnomieBOT", "Citation bot", "InternetArchiveBot", "Luckas-bot", "Addbot",
                                           "Yobot", "Thijs!bot", "TXiKiBoT", "Cyberbot II", "Lowercase sigmabot III", "Citation bot 4", "MiszaBot I"))
          and not any(looks_automated(n) for n in ("Talbot", "Abbot", "JohnSmith", "Robotnik", "NotABot", "I am not a Bot", "James Talbot")))
    art = gen_article("store", 0, 1)
    st = Counter(); rows = parse_article(art, stats=st)
    P = [x for x in rows if eligible(x)]
    print("made-up article: revisions", st["revisions"], "words", st["tokens_used"], "arrivals", len(rows), "eligible", len(P),
          "sent back by ordinary editors", sum(1 for x in P if clean(x)))
    print("size of the two made-up responses, MB:", round(len(json.dumps(art["all_content"])) / 1e6, 2), round(len(json.dumps(art["rev_ids"])) / 1e6, 3))
    print("SELF-CHECK", "FAILED: " + "; ".join(fails) if fails else "passed")
    return not fails


if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] == "selfcheck":
        sys.exit(0 if selfcheck() else 1)
    elif sys.argv[1] == "run":
        label, world, nart, reps, rep0 = sys.argv[2:7]
        cfg = {}; out = None
        for kv in sys.argv[7:]:
            k, v = kv.split("=", 1)
            if k == "out":
                out = v
            else:
                cfg[k] = v if k == "comp" else float(v)
        run(label, world, int(nart), int(reps), int(rep0), cfg, out)
