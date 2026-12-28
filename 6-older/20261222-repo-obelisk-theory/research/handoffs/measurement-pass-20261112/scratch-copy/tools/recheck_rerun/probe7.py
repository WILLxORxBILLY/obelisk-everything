"""Recheck probes against a COPY of surface_test.py v7 (recheck only; not the author's file)."""
import sys
from collections import Counter
import surface_test as S

H = S._Hist


def show(name, h, **kw):
    st = Counter()
    rows = S.parse_article(h.art(**kw), stats=st)
    print(f"--- {name}")
    for r in h.revs:
        x = next((y for y in rows if y["rev"] == r["id"]), None)
        if x is None:
            inside = next((y for y in rows if r["id"] != y["rev"] and y["saves"] > 1 and False), None)
            print(f"   rev {r['id']} by {r['editor']}: not the first save of an arrival")
        else:
            print(f"   rev {r['id']} by {r['editor']}: ARRIVAL saves={x['saves']} +{x['n_added']} -{x['n_removed']} r{x['n_restored']} "
                  f"sent_back={x['sent_back']} clean={S.clean(x)} withdrawn={x['withdrawn']} collateral={x['collateral']} "
                  f"undo_kind={x['undo_kind']} eligible={S.eligible(x)}")
    ks = {k: v for k, v in st.items() if k.startswith("sessions_") or k.startswith("words_") or k.startswith("event_")}
    print("   ", ks)
    return {x["rev"]: x for x in rows}


def base():
    return S._base()


# P1 three-party war: A edits, B undoes, C redoes, B undoes, A redoes
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.rev(52, "30", hr + 102); h.restore(52, new); h.remove(52, a)
h.rev(53, "20", hr + 103); h.remove(53, new); h.restore(53, a)
h.rev(54, "10", hr + 104); h.restore(54, new); h.remove(54, a)
show("P1 three-party war 50 A, 51 B undo, 52 C redo, 53 B undo, 54 A redo", h)

# P2 redo after more than 48 hours, then quick undo again (a slow war)
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.rev(52, "10", hr + 160); h.restore(52, new); h.remove(52, a)
h.rev(53, "20", hr + 161); h.remove(53, new); h.restore(53, a)
show("P2 redo 59 h after the undo (52), undone again an hour later (53)", h)

# P2b same but the late redo adds two words of its own
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.rev(52, "10", hr + 160); h.restore(52, new); h.remove(52, a); extra = h.add(52, "10", 2)
h.rev(53, "20", hr + 161); h.remove(53, new + extra); h.restore(53, a)
show("P2b late redo with two new words (52), undone an hour later (53)", h)

# P3 partial redo: restore 2 of the 4 words only
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.rev(52, "10", hr + 102); h.restore(52, new[:2])
h.rev(53, "20", hr + 103); h.remove(53, new[:2])
show("P3 partial redo of 2 of 4 words (52), undone (53)", h)

# P3b partial redo plus new words
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.rev(52, "10", hr + 102); h.restore(52, new[:2]); ex = h.add(52, "10", 3)
show("P3b partial redo of 2 words plus 3 new words (52)", h)


def oldrev_setup(h, hr, eds=("10", "20", "30", "10"), gap=24):
    adds = []
    for k, ed in enumerate(eds):
        rid = 50 + k; h.rev(rid, ed, hr + 100 + gap * k)
        rm = h.live[5 + k:7 + k]; h.remove(rid, rm); adds.append((rm, h.add(rid, ed, 3)))
    return adds


# P4 return to the version of 4 days ago that also adds new words; only ONE edit is under 48 h old
for fp in (True, False):
    h, hr = base()
    adds = oldrev_setup(h, hr, eds=("10", "20", "30", "10"), gap=30)   # 50 at +0, 51 +30, 52 +60, 53 +90 hours
    h.rev(60, "40", hr + 100 + 120)                                    # 30 h after 53, 60 h after 52
    for rm, ad in adds:
        h.remove(60, [i for i in ad if i in h.live]); h.restore(60, [i for i in rm if i not in h.live])
    h.add(60, "40", 6)
    show(f"P4 return to old version plus 6 new words ({'with' if fp else 'without'} fingerprint; only 53 under 48 h)", h,
         identity_reverts=[60] if fp else [])

# P4b same without new words: the author's own case, but with only one recent edit
h, hr = base()
adds = oldrev_setup(h, hr, eds=("10", "20", "30", "10"), gap=30)
h.rev(60, "40", hr + 100 + 120)
for rm, ad in adds:
    h.remove(60, [i for i in ad if i in h.live]); h.restore(60, [i for i in rm if i not in h.live])
show("P4b pure return to old version, no fingerprint, only 53 under 48 h", h)

# P5 return to old version in two saves three minutes apart; first save takes back the recent edit, second the old ones
for order in ("recent first", "old first"):
    h, hr = base()
    adds = oldrev_setup(h, hr, eds=("10", "20", "30", "10"), gap=30)
    t = hr + 100 + 120
    first = adds[3:] if order == "recent first" else adds[:3]
    second = adds[:3] if order == "recent first" else adds[3:]
    for k, part in enumerate((first, second)):
        rid = 60 + k; h.rev(rid, "40", t + 0.05 * k)
        for rm, ad in part:
            h.remove(rid, [i for i in ad if i in h.live]); h.restore(rid, [i for i in rm if i not in h.live])
    show(f"P5 return to old version in two saves ({order}); fingerprint on the second save", h, identity_reverts=[61])

# P6 X arrival, X undoes Y at once, X arrival, then Z rolls back all of X's saves
h, hr = base()
h.rev(45, "30", hr + 99.5); y = h.live[20:22]; h.remove(45, y); ynew = h.add(45, "30", 2)
h.rev(50, "10", hr + 100); a = h.live[5:8]; h.remove(50, a); n1 = h.add(50, "10", 3)
h.rev(51, "10", hr + 100.1); h.remove(51, ynew); h.restore(51, y)
h.rev(52, "10", hr + 100.2); b = h.live[30:33]; h.remove(52, b); n2 = h.add(52, "10", 3)
h.rev(53, "20", hr + 101); h.remove(53, n1 + n2); h.restore(53, a + b); h.remove(53, y); h.restore(53, ynew)
show("P6 X arrival (50), X undoes Y (51), X arrival (52), Z rolls back 50-52 (53)", h)

# P7 word added in save 1, removed in save 2 of the same session, later restored by someone else
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:7]; h.remove(50, a); draft = h.add(50, "10", 10)
h.rev(51, "10", hr + 100.2); h.remove(51, draft); h.add(51, "10", 2)
h.rev(52, "20", hr + 102); h.restore(52, draft)
show("P7 X adds 10 words (50), removes them in the next save (51); Y restores the 10 words (52)", h)

# P8 unregistered editor whose address changes, rolled back in one go
h, hr = base()
h.rev(50, "0|192.0.2.1", hr + 100); a = h.live[5:7]; h.remove(50, a); n1 = h.add(50, "0|192.0.2.1", 3)
h.rev(51, "0|192.0.2.7", hr + 100.1); b = h.live[30:32]; h.remove(51, b); n2 = h.add(51, "0|192.0.2.7", 3)
h.rev(52, "20", hr + 101); h.remove(52, n1 + n2); h.restore(52, a + b)
show("P8 one unregistered person on two addresses, one rollback", h, tool_revs=[52])

# P9 two saves by X in the same second as an undo with a lower id (ids not in time order)
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:8]; h.remove(50, a); n1 = h.add(50, "10", 3)
h.rev(52, "10", hr + 100.1); b = h.live[30:33]; h.remove(52, b); n2 = h.add(52, "10", 3)
h.rev(51, "20", hr + 100.1); h.remove(51, n1 + n2); h.restore(51, a + b)
show("P9 identical timestamps: X's second save and Z's rollback in the same second, rollback id lower", h)

# P10 withdrawn depends on how much OTHERS reversed: 80% reversed by Y, 20% by the author
for selftouch in (True, False):
    h, hr = base()
    h.rev(50, "10", hr + 100); new = h.add(50, "10", 10); a = h.live[5:6]; h.remove(50, a)
    h.rev(51, "20", hr + 101); h.remove(51, new[:8]); h.add(51, "20", 0)
    h.rev(52, "30", hr + 101.5); bb = h.live[40:41]; h.remove(52, bb); h.add(52, "30", 1)
    if selftouch:
        h.rev(53, "10", hr + 103); h.remove(53, new[8:]); h.restore(53, a)
    show(f"P10 arrival 80% reversed by another editor, {'rest taken back by its author' if selftouch else 'rest left'}", h)

# P11 a long session: an editor saving every 50 minutes for three days, nobody in between
h, hr = base()
for k in range(80):
    rid = 100 + k; h.rev(rid, "10", hr + 100 + k * 50 / 60)
    rm = h.live[5 + (k % 50):6 + (k % 50)]; h.remove(rid, rm); h.add(rid, "10", 1)
h.rev(300, "20", hr + 100 + 80 * 50 / 60 + 1); last = [t for t in range(len(h.toks)) if h.toks[t]["o_rev_id"] == 179]
h.remove(300, last)
R = show("P11 80 saves 50 minutes apart over 2.8 days, then the last save is undone", h)

# P12 robustness on odd inputs
print("--- P12 odd inputs")
def tryit(name, art):
    try:
        rows = S.parse_article(art); print("   ", name, "-> ok,", len(rows), "arrivals")
    except Exception as e:
        print("   ", name, "-> CRASH", type(e).__name__, e)
tryit("empty article", dict(all_content=dict(all_tokens=[]), rev_ids=dict(revisions=[])))
tryit("revision list missing", dict(all_content=dict(all_tokens=[]), rev_ids=dict(success=True)))
h, hr = base()
a = h.art(); a["rev_ids"]["revisions"] = list(reversed(a["rev_ids"]["revisions"]))
for r in a["rev_ids"]["revisions"]:
    r["editor"] = int(r["editor"]); r["id"] = str(r["id"])
for t in a["all_content"]["all_tokens"]:
    t["token_id"] = str(t["token_id"]); t["o_rev_id"] = str(t["o_rev_id"])
    if not t["in"]: del t["in"]
    if not t["out"]: del t["out"]
tryit("reversed list, integer editors, string ids, missing in/out", a)
a = h.art(); del a["rev_ids"]["revisions"][3]["editor"]
tryit("one revision without an editor (hidden user)", a)
a = h.art(); a["rev_ids"]["revisions"][3]["timestamp"] = "2003-04-11T17:22:37.123Z"
tryit("timestamp with milliseconds", a)
for v in ("2003-04-11T17:22:37Z", "1049999999", 1049999999, "2003-04-11 17:22:37"):
    print("    to_seconds", repr(v), S.to_seconds(v))
