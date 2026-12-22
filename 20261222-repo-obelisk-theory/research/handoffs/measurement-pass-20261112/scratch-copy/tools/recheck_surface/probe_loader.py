"""Recheck: tool/summary rules, bot-name rule, fingerprint rule of load_fetched (copy of v7)."""
import json, os, tempfile
from collections import Counter
import surface_test as S

def tool(summary="", tags=()):
    t = [str(x).lower() for x in tags]
    return bool(any(p in x for x in t for p in S.TOOL_TAG_PARTS) or S.TOOL_SUMMARY.search(summary or ""))

cases = [
    # (description, summary, tags, should it count as a tool?)
    ("undo button, modern", "Undid revision 123456 by [[Special:Contributions/Foo|Foo]] ([[User talk:Foo|talk]])", ["mw-undo"], False),
    ("undo button with a reason naming rollback", "Undid revision 123456 by [[Special:Contributions/Foo|Foo]] ([[User talk:Foo|talk]]) not vandalism, no need to rollback", ["mw-undo"], False),
    ("undo button, old (no tag)", "Undid revision 123456 by [[Special:Contributions/Foo|Foo]] ([[User talk:Foo|talk]])", [], False),
    ("manual revert", "rv vandalism", [], False),
    ("manual restore", "Reverted to revision 123456 by Foo: rm unsourced", ["mw-manual-revert"], False),
    ("native rollback, modern", "Reverted edits by [[Special:Contributions/192.0.2.1|192.0.2.1]] ([[User talk:192.0.2.1|talk]]) to last revision by Foo", ["mw-rollback"], True),
    ("native rollback, older wording with help link", "[[Help:Reverting|Reverted]] edits by [[Special:Contributions/192.0.2.1|192.0.2.1]] ([[User talk:192.0.2.1|talk]]) to last version by Foo", [], True),
    ("native rollback, older wording with project link", "[[WP:RBK|Reverted]] edits by [[Special:Contributions/192.0.2.1|192.0.2.1]] ([[User talk:192.0.2.1|talk]]) to last version by Foo", [], True),
    ("Twinkle, link form", "Reverted 1 edit by [[Special:Contributions/X|X]] ([[User talk:X|talk]]) to last revision by Y ([[WP:TW|TW]])", [], True),
    ("Twinkle, short form", "Reverted 1 edit by X (talk): Unexplained removal of content (TW)", [], True),
    ("Twinkle good-faith", "Reverted [[WP:AGF|good faith]] edits by X (talk): not sourced ([[WP:TW|TW]])", [], True),
    ("Huggle", "Reverted edits by X (talk) (HG) (3.4.10)", ["huggle"], True),
    ("Huggle old", "Reverted edits by [[Special:Contributions/X|X]] ([[User talk:X|talk]]) to last version by Y (HG)", [], True),
    ("STiki", "Reverted 1 edit by X identified as test/vandalism using [[WP:STiki|STiki]]", [], True),
    ("RedWarn", "Reverting edit(s) by [[Special:Contributions/X|X]] ([[User_talk:X|talk]]) to rev. 123 by Y: Vandalism [[WP:RW|(RW 16.1)]]", ["RedWarn"], True),
    ("Ultraviolet", "Reverted edits by X (talk) to rev. 1 by Y: vandalism [[WP:UV|(UV 0.1.4)]]", ["Ultraviolet"], True),
    ("popups revert", "Reverted to revision 123456 by Y; vandalism. using [[WP:POPUPS|popups]]", [], True),
    ("Igloo", "Reverted edits by X (talk) to last version by Y using [[WP:IGL|Igloo]]", [], True),
    ("Lupin anti-vandal tool era", "rv vandalism by X using [[User:Lupin/Anti-vandal tool|Lupin's tool]]", [], True),
    ("ordinary summary: ultraviolet", "copyedit; explain ultraviolet (UV) absorption", [], False),
    ("ordinary summary: mercury symbol", "update mercury (Hg) emissions figures", [], False),
    ("ordinary summary: Taiwan code", "added flag for Taiwan (TW)", [], False),
    ("ordinary summary: a singer called Twinkle", "expanded discography of Twinkle, the 1960s singer", [], False),
    ("ordinary summary: audio-visual", "moved audio-visual (AV) section", [], False),
]
print("tool rule (expected -> got):")
for d, s, t, want in cases:
    got = tool(s, t)
    print(f"   {'ok ' if got == want else 'BAD'} {d}: expected {want}, got {got}")

names = ["Addbot", "Yobot", "Cydebot", "Xqbot", "Thijs!bot", "TXiKiBoT", "Cyberbot II", "Lowercase sigmabot III", "Citation bot 4",
         "SmackBot", "ClueBot NG", "Luckas-bot", "MiszaBot I", "Talbot", "Abbot", "NotABot", "I am not a Bot"]
print("bot-name rule:", {n: bool(S.BOT_NAME.search(n)) for n in names})

# fingerprint rule on a realistic sequence: v vandalises, b reverts to the prior content (exact, recent)
mw = [dict(revid=1, parentid=0, timestamp="2010-01-01T00:00:00Z", user="A", userid=1, sha1="s0", tags=[], comment=""),
      dict(revid=2, parentid=1, timestamp="2010-01-02T00:00:00Z", user="192.0.2.1", userid=0, anon="", sha1="sv", tags=[], comment=""),
      dict(revid=3, parentid=2, timestamp="2010-01-02T00:05:00Z", user="B", userid=2, sha1="s0", tags=["mw-undo"], comment="Undid revision 2")]
d = tempfile.mkdtemp(dir=os.environ.get("TMPDIR"))
json.dump(dict(revisions=[dict(id=r["revid"], editor=("0|192.0.2.1" if r["userid"] == 0 else str(r["userid"])), timestamp=r["timestamp"]) for r in mw], success=True), open(f"{d}/x_rev_ids.json", "w"))
json.dump(dict(all_tokens=[], success=True), open(f"{d}/x_all_content.json", "w"))
json.dump(dict(query=dict(pages=[dict(pageid=1, revisions=mw)])), open(f"{d}/x_tags_0.json", "w"))
json.dump([], open(f"{d}/bots.json", "w"))
art, rep = S.load_fetched(d, "x")
print("fingerprint rule: an ordinary undo of the last edit is marked a return to an earlier version:", art["identity_reverts"], dict(rep))
# hidden user / hidden comment / hidden sha1 in the encyclopedia list
mw.append(dict(revid=4, parentid=3, timestamp="2010-01-03T00:00:00Z", userhidden=True, sha1hidden=True, commenthidden=True, tags=[]))
json.dump(dict(query=dict(pages=[dict(pageid=1, revisions=mw)])), open(f"{d}/x_tags_0.json", "w"))
try:
    art, rep = S.load_fetched(d, "x"); print("hidden user/comment/fingerprint: ok", dict(rep))
except Exception as e:
    print("hidden user/comment/fingerprint: CRASH", type(e).__name__, e)
# word-history error reply without success:false (e.g. an 'Error' key) -> what does the loader do?
json.dump({"Error": "article not processed"}, open(f"{d}/x_rev_ids.json", "w"))
try:
    art, rep = S.load_fetched(d, "x"); rows = S.parse_article(art); print("error object without success flag: loader ok, parse gave", len(rows))
except Exception as e:
    print("error object without success flag: CRASH", type(e).__name__, e)
