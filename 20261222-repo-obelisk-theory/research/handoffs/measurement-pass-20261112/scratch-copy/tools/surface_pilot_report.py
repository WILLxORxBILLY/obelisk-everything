#!/usr/bin/env python3
"""Pilot report for the surface test. Agent-written, 2026-11-12. Reads files that surface_fetch.py saved.
BLIND BY DESIGN: it reports counts, sizes, timings and error rates only. It does not compute, print or
save any comparison of how often arrivals are sent back under more or less recent work, which is what the
test itself will ask. Usage: python3 surface_pilot_report.py <out_dir>"""
import os, sys, json
from collections import Counter
import surface_test as S

TAG_FROM = S.to_seconds("2021-01-01T00:00:00Z")      # the encyclopedia's own "reverted" tag is only reliable for recent years


def q(v, p):
    v = sorted(v)
    return v[min(len(v) - 1, int(p * len(v)))] if v else float("nan")


def main(out_dir):
    summ = json.load(open(os.path.join(out_dir, "summary.json")))
    print("fetch:", summ["state"], "| rejected:", summ["rejected"])
    if not summ.get("automated_list_complete", True):
        print("WARNING: the list of automated accounts was not fetched completely; automated accounts are under-recognised below.")
    tot = Counter(); rep_tot = Counter(); per = []; delays = []; sizes = []; names = set()
    tag = Counter(); failed = []
    for c in summ["chosen"]:
        slug = c["slug"]
        try:
            art, rep = S.load_fetched(out_dir, slug)
            st = Counter(); rows = S.parse_article(art, stats=st)
            old = S.WINDOW
            try:
                S.WINDOW = 7 * S.DAY                               # a wide window, only to see how long undoing takes
                wide = S.parse_article(art)
            finally:
                S.WINDOW = old
        except Exception as e:                                     # report and go on; one bad article must not hide the rest
            failed.append((slug, f"{type(e).__name__}: {e}")); continue
        names.update(rep.pop("names_automated_by_name_only", []))
        tot.update(st); rep_tot.update(rep)
        sizes.append(sum(os.path.getsize(os.path.join(out_dir, f)) for f in os.listdir(out_dir) if f.startswith(slug + "_")) / 1e6)
        E = [x for x in rows if S.eligible(x)]
        per.append(dict(arrivals=len(rows), eligible=len(E), sent_back_ordinary=sum(1 for x in E if S.clean(x)),
                        years=(rows[-1]["t"] - rows[0]["t"]) / (365.25 * S.DAY) if rows else 0))
        delays += [x["undo_delay"] / 3600.0 for x in wide if x["sent_back"] and x["undo_delay"] is not None]
        for x in rows:
            if x["sent_back"]:
                tot["sent_back_by_" + ("automated" if x["undoer_bot"] else "tool" if x["undoer_tool"] else "sweep_or_old_version" if x["collateral"]
                                       else "owner_of_displaced_words" if x["undoer_owner"] else "ordinary_editor")] += 1
                tot["undoing_was_a_" + str(x["undo_kind"])] += 1
            if x["t"] >= TAG_FROM and x["saves"] == 1:
                tag[(x["sent_back"], x["rev"] in set(art["tagged_reverted"]))] += 1
    n = len(per)
    print(f"articles read: {n} of {len(summ['chosen'])}; failed to read: {failed}")
    if not n:
        return
    print(f"size on disk per article, MB: median {q(sizes, .5):.1f}, largest {max(sizes):.1f}, total {sum(sizes):.0f}")
    print(f"format checks: editor ids agree with the encyclopedia's list on {rep_tot['editor_ids_agree']} of {rep_tot['editor_ids_checked']} revisions; "
          f"timestamps parse in {rep_tot['timestamps_parse']} of {n} articles; revisions the encyclopedia's list lacks: {rep_tot['revisions_missing_from_the_encyclopedia_list']}")
    if rep_tot["editor_ids_checked"] and rep_tot["editor_ids_agree"] / rep_tot["editor_ids_checked"] < 0.99:
        print("WARNING: editor ids disagree on more than 1% of revisions; check the format before trusting anything about automated accounts.")
    print(f"automated accounts recognised by name only (not on the list): {rep_tot['automated_by_name_only']} revisions, names: {sorted(names)}")
    print(f"tool-made revisions {rep_tot['tool_made_revisions']}; exact repeats of an earlier version {rep_tot['exact_repeats_of_an_earlier_version']}, "
          f"of which passing over two or more editors {rep_tot['returns_passing_over_two_or_more_editors']}")
    for k in sorted(tot):
        print(f"   {k}: {tot[k]}  ({tot[k] / n:.1f} per article)")
    for key in ("arrivals", "eligible", "sent_back_ordinary", "years"):
        v = [p[key] for p in per]
        print(f"per article, {key}: median {q(v, .5):.1f}, quarter {q(v, .25):.1f}, three quarters {q(v, .75):.1f}, total {sum(v):.0f}")
    print(f"hours from an arrival to its undoing (window widened to 7 days, {len(delays)} cases): median {q(delays, .5):.1f}, "
          f"three quarters within {q(delays, .75):.1f}, nine tenths within {q(delays, .9):.1f}; share within 24 h {sum(d <= 24 for d in delays) / max(1, len(delays)):.2f}, "
          f"within 48 h {sum(d <= 48 for d in delays) / max(1, len(delays)):.2f}, within 96 h {sum(d <= 96 for d in delays) / max(1, len(delays)):.2f}")
    t = tag
    print(f"against the encyclopedia's own 'reverted' tag (single-save arrivals since 2021): both say sent back {t[(True, True)]}, "
          f"word history only {t[(True, False)]}, tag only {t[(False, True)]}, neither {t[(False, False)]}")
    qs = lambda key: [q([p[key] for p in per], x) for x in (.25, .5, .75)]
    json.dump(dict(articles=n, quartiles_per_article={k: qs(k) for k in ("arrivals", "eligible", "sent_back_ordinary", "years")}, totals=dict(tot), format=dict(rep_tot), tag_check={str(k): v for k, v in tag.items()},
                   delays_hours=dict(median=q(delays, .5), p75=q(delays, .75), p90=q(delays, .9)), failed=failed),
              open(os.path.join(out_dir, "pilot_report.json"), "w"), indent=1)


if __name__ == "__main__":
    main(sys.argv[1])
