"""Hand-built histories in the service's shape, to probe parse_article case by case (review only)."""
import S0 as S
H = 3600.0
T0 = 1_000_000_000.0


class Hist:
    def __init__(self):
        self.revs = []; self.toks = []; self.live = []
    def rev(self, rid, ed, hours):
        self.revs.append(dict(id=rid, editor=ed, timestamp=T0 + hours * H))
    def add(self, rid, ed, n):
        ids = []
        for _ in range(n):
            tk = {"token_id": str(len(self.toks)), "str": f"w{len(self.toks)}", "o_rev_id": rid, "editor": ed, "in": [], "out": []}
            self.toks.append(tk); ids.append(len(self.toks) - 1); self.live.append(len(self.toks) - 1)
        return ids
    def remove(self, rid, ids):
        for i in ids:
            self.toks[i]["out"].append(rid); self.live.remove(i)
    def restore(self, rid, ids):
        for i in ids:
            self.toks[i]["in"].append(rid); self.live.append(i)
    def art(self, bots=(), tools=()):
        return dict(all_content=dict(all_tokens=self.toks), rev_ids=dict(revisions=self.revs), bots=list(bots), tool_revs=list(tools))


def show(name, h, **kw):
    rows = S.parse_article(h.art(**kw))
    print(f"--- {name}")
    arr = {x["rev"] for x in rows}
    for r in h.revs:
        x = next((y for y in rows if y["rev"] == r["id"]), None)
        if x is None:
            print(f"   rev {r['id']} by {r['editor']}: NOT an arrival (undo edit, creation or empty)")
        else:
            print(f"   rev {r['id']} by {r['editor']}: arrival, +{x['n_added']} -{x['n_removed']}, sent_back={x['sent_back']}, clean={S.clean(x)}, "
                  f"undo_rev={x['undo_rev']}, owner_undo={x['undoer_owner']}, collateral={x['collateral']}, registered={x['registered']}, eligible={S.eligible(x)}")
    return rows


# base: creation + 3 established editors with priors so they are eligible
def base():
    h = Hist(); h.rev(1, "100", 0); h.add(1, "100", 200)
    hr = 1
    for k in range(9):                     # nine small kept edits to give A,B,C priors of 3
        ed = ["10", "20", "30"][k % 3]; rid = 2 + k; hr += 100
        h.rev(rid, ed, hr); old = h.live[:2]; h.remove(rid, old); h.add(rid, ed, 2)
    return h, hr

# 1. plain undo
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
show("1 plain undo of 50 by another editor 1h later", h)

# 2. edit war: A edits, B undoes, A redoes, B undoes again
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.rev(52, "10", hr + 102); h.restore(52, new); h.remove(52, a)
h.rev(53, "20", hr + 103); h.remove(53, new); h.restore(53, a)
show("2 edit war 50 (A), 51 (B undo), 52 (A redo), 53 (B undo)", h)

# 3. self-revert
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "10", hr + 101); h.remove(51, new); h.restore(51, a)
show("3 self-revert: 51 by the same editor undoes 50", h)

# 4. two partial steps
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:15]; h.remove(50, a); new = h.add(50, "10", 10)
h.rev(51, "20", hr + 101); h.remove(51, new[:5]); h.restore(51, a[:5])
h.rev(52, "20", hr + 102); h.remove(52, new[5:]); h.restore(52, a[5:])
show("4 undo in two partial steps by the same editor 1h apart", h)
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:15]; h.remove(50, a); new = h.add(50, "10", 10)
h.rev(51, "20", hr + 101); h.remove(51, new[:5]); h.restore(51, a[:5])
h.rev(52, "20", hr + 101.05); h.remove(52, new[5:]); h.restore(52, a[5:])
show("4b same, 3 minutes apart (inside the 600 s sweep gap)", h)

# 5. revert to a much older version sweeping several good edits
h, hr = base()
before = list(h.live)
adds = []
for k, ed in enumerate(["10", "20", "30", "10"]):
    rid = 50 + k; h.rev(rid, ed, hr + 100 + 24 * k)
    rm = h.live[5 + k:7 + k]; h.remove(rid, rm); adds.append((rm, h.add(rid, ed, 3)))
h.rev(60, "40", hr + 100 + 24 * 4)
for rm, ad in adds:
    h.remove(60, [i for i in ad if i in h.live]); h.restore(60, [i for i in rm if i not in h.live])
show("5 rev 60 reverts to the version before 50 (four edits spread over 3 days)", h)

# 6. origin revision missing from the revision list
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
h.revs = [r for r in h.revs if r["id"] != 50]
show("6 rev 50 missing from the revision list (its tokens skipped)", h)

# 7. identical timestamps: arrival and its undo in the same second
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "10", 4)
h.rev(49, "20", hr + 100); h.remove(49, new); h.restore(49, a)      # undo has a LOWER id, same second
show("7 undo in the same second with a lower revision id", h)

# 8. anonymous editor written as 0|address, and the bare editor '0'
h, hr = base()
h.rev(50, "0|192.0.2.1", hr + 100); a = h.live[5:9]; h.remove(50, a); new = h.add(50, "0|192.0.2.1", 4)
h.rev(51, "20", hr + 101); h.remove(51, new); h.restore(51, a)
show("8 unregistered editor 0|address", h)

# 9. undo of an edit that only removes words, where the removed words were themselves restored once before
h, hr = base()
h.rev(50, "10", hr + 100); a = h.live[5:9]; h.remove(50, a)
h.rev(51, "20", hr + 101); h.restore(51, a)
h.rev(52, "30", hr + 300); h.remove(52, a)            # second removal of the same words, much later
h.rev(53, "20", hr + 301); h.restore(53, a)           # restored again: ins[1]
show("9 words removed twice and restored twice (in/out indexing)", h)

# 10. rollback of three consecutive edits by one editor
h, hr = base()
grp = []
for k in range(3):
    rid = 50 + k; h.rev(rid, "10", hr + 100 + 0.1 * k)
    rm = h.live[5 + 3 * k:6 + 3 * k]; h.remove(rid, rm); grp.append((rm, h.add(rid, "10", 2)))
h.rev(60, "20", hr + 101)
for rm, ad in grp:
    h.remove(60, ad); h.restore(60, rm)
show("10 one rollback undoing three consecutive edits by the same editor", h)
