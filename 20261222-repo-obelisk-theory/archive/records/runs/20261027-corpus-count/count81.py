"""Corpus count S0 (tracker #81): writers with several dated essays on one subject.

Reads corpus-metadata.json only (no tool calls, no passage text). Rules are the
ones frozen in predictions.md §1 (committed 4cb016f); every place the data forced
a choice the frozen text did not settle is marked DECLARED-AFTER-FETCH below and
in RESULTS.md §2.
"""
import json, sys, os, statistics
from datetime import date
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
M = json.load(open(os.path.join(HERE, 'corpus-metadata.json')))
DOCS = {d['document_id']: d for d in M['documents']}
SECMAP = M['constitution_unit_to_section']
N_DOCS = len(DOCS)
assert N_DOCS == 136


def parse(d):
    if d is None or len(d) < 10:
        return None          # year-only or month-only: no day-level date
    y, m, dd = map(int, d.split('-'))
    return date(y, m, dd)


def writer_w1(d):
    return d['attribution'].strip().lower()


def writer_w2(d):
    a = d['attribution'].strip()
    if a.startswith('Publius'):
        return 'publius'
    return a.lower()


def essays():
    """Documents that can be a writer's look: not foundational, with a day-level date."""
    out = {}
    for k, d in DOCS.items():
        if d['collection'] == 'foundational':
            continue
        dt = parse(d.get('date_used'))
        if dt is None:
            continue
        out[k] = dt
    return out


ESS = essays()
SHOW_SMALL = '--small' in sys.argv

# [F7] the excluded set must be exactly the declared one (RESULTS D4): the four foundational texts and the
# one year-only document. A malformed date anywhere else stops the run instead of shrinking the tables.
DECLARED_EXCLUDED = {'articles-of-confederation', 'bill-of-rights-1791', 'constitution-1787',
                     'declaration-1776', 'rush-address-slave-keeping-1773'}
_excl = set(DOCS) - set(ESS)
if _excl != DECLARED_EXCLUDED:
    sys.exit(f'STOP [F7]: excluded set {sorted(_excl)} differs from declared {sorted(DECLARED_EXCLUDED)}')


def literal_disjoint(st, k):
    """[F1] Literal frozen rule (predictions.md §1.3): whole stands with >= k looks that share no document.
    Exact maximum by exhaustive search (no trimming)."""
    cand = [set(v['essays']) for v in st.values() if v['looks'] >= k]
    best = 0

    def rec(i, used, n):
        nonlocal best
        if n + (len(cand) - i) <= best:
            return
        if i == len(cand):
            best = max(best, n)
            return
        if not (cand[i] & used):
            rec(i + 1, used | cand[i], n + 1)
        rec(i + 1, used, n)

    rec(0, set(), 0)
    return best


def subjects_a():
    """(a) the document page's appears_in_debates governs."""
    s = defaultdict(set)
    for k in ESS:
        for deb in DOCS[k]['appears_in_debates']:
            s[k].add(deb)
    return s


def subjects_b(level, include_omitted=True):
    """(b) addresses-provision anchors. level = 'unit' or 'section'.
    DECLARED-AFTER-FETCH: units in omitted_unit_ids are counted as anchors in the
    primary reading (the tool matches a section query on them, e.g. Federalist 69
    is returned for Art II s3 only through an omitted unit); shown-only is the
    sensitivity reading."""
    s = defaultdict(set)
    for c in M['provision_connections']:
        k = c['from']
        if k not in ESS:
            continue
        units = list(c['anchored_units_shown'])
        if include_omitted:
            units += c['anchored_units_omitted_from_display']
        for u in units:
            if level == 'unit':
                s[k].add(u)
            else:
                s[k].add(SECMAP.get(u, 'UNMAPPED:' + u))
    return s


def stands(subj, wfun, drop=lambda k: False):
    st = defaultdict(set)
    for k, subs in subj.items():
        if drop(k):
            continue
        for sub in subs:
            st[(wfun(DOCS[k]), sub)].add(k)
    res = {}
    for key, ks in st.items():
        dates = sorted({ESS[k] for k in ks})
        res[key] = {'essays': sorted(ks, key=lambda k: (ESS[k], k)), 'dates': dates,
                    'looks': len(dates), 'gaps': [(b - a).days for a, b in zip(dates, dates[1:])]}
    return res


def disjoint(st, k):
    """Essay-disjoint stands with >= k looks: greedy lower bound and per-writer floor(E/k) upper bound.
    A stand trimmed to k looks uses all of its essays on the chosen k dates."""
    cand = [(key, v) for key, v in st.items() if v['looks'] >= k]
    # greedy: fewest available looks first, earliest dates first
    used = set()
    chosen = []
    for key, v in sorted(cand, key=lambda kv: (kv[1]['looks'], kv[0])):
        by_date = defaultdict(list)
        for e in v['essays']:
            if e not in used:
                by_date[ESS[e]].append(e)
        # a date is usable only if none of its essays in this stand is used
        free = [dt for dt in sorted(by_date) if len(by_date[dt]) == sum(1 for e in v['essays'] if ESS[e] == dt)]
        if len(free) >= k:
            pick = free[:k]
            for dt in pick:
                used.update(by_date[dt])
            chosen.append(key)
    per_w = defaultdict(set)
    for key, v in cand:
        per_w[key[0]].update(v['essays'])
    upper = sum(len(es) // k for es in per_w.values())
    return len(chosen), upper, chosen


def table(st):
    rows = {}
    for lab, lo, hi in [('2', 2, 2), ('3', 3, 3), ('4', 4, 4), ('5', 5, 5), ('6+', 6, 10 ** 6)]:
        rows[lab] = sum(1 for v in st.values() if lo <= v['looks'] <= hi)
    rows['>=4'] = sum(1 for v in st.values() if v['looks'] >= 4)
    rows['>=5'] = sum(1 for v in st.values() if v['looks'] >= 5)
    rows['>=6'] = sum(1 for v in st.values() if v['looks'] >= 6)
    return rows


def report(name, st):
    print('=' * 100)
    print(name)
    t = table(st)
    print('  stands by looks (exact):', {k: t[k] for k in ['2', '3', '4', '5', '6+']},
          '| >=4:', t['>=4'], '>=5:', t['>=5'], '>=6:', t['>=6'])
    ess_t = {lab: sum(1 for v in st.values() if lo <= len(v['essays']) <= hi)
             for lab, lo, hi in [('2', 2, 2), ('3', 3, 3), ('4', 4, 4), ('5', 5, 5), ('6+', 6, 10 ** 6)]}
    print('  stands by dated essays (same-date essays counted separately):', ess_t)
    wbest = defaultdict(int)
    for key, v in st.items():
        wbest[key[0]] = max(wbest[key[0]], v['looks'])
    print('  distinct writers whose best stand has >=k looks:',
          {k: sum(1 for b in wbest.values() if b >= k) for k in (2, 3, 4, 5, 6)},
          '| writers with >=2:', sorted(w for w, b in wbest.items() if b >= 2))
    for k in (4, 6):
        lo, hi, chosen = disjoint(st, k)
        cov = set()
        writers = set()
        for key, v in st.items():
            if v['looks'] >= k:
                cov.update(v['essays'])
                writers.add(key[0])
        print(f'  usable at {k} looks: all={sum(1 for v in st.values() if v["looks"] >= k)} '
              f'essay-disjoint greedy={lo} upper={hi} distinct writers={len(writers)} '
              f'documents covered={len(cov)} ({100 * len(cov) / N_DOCS:.1f}% of {N_DOCS})')
        print(f'    [F1] literal rule (whole stands share no document, no trimming): exact max={literal_disjoint(st, k)}')
    big = sorted([(key, v) for key, v in st.items() if v['looks'] >= 4], key=lambda kv: (-kv[1]['looks'], kv[0]))
    allg = [g for _, v in big for g in v['gaps']]
    if allg:
        print(f'  gaps over stands with >=4 looks: n={len(allg)} median={statistics.median(allg)} '
              f'min={min(allg)} max={max(allg)}')
        ratios = [max(v['gaps']) / min(v['gaps']) for _, v in big]
        print(f'  max/min gap ratio per >=4 stand: {[round(r, 1) for r in ratios]}; '
              f'share >=2: {sum(r >= 2 for r in ratios)}/{len(ratios)}')
    g2 = [g for v in st.values() if v['looks'] >= 2 for g in v['gaps']]
    if g2:
        print(f'  gaps over all stands with >=2 looks: n={len(g2)} median={statistics.median(g2)} min={min(g2)} max={max(g2)}')
    small = sorted([(key, v) for key, v in st.items() if 2 <= v['looks'] <= 3], key=lambda kv: (-kv[1]['looks'], kv[0]))
    if SHOW_SMALL:
        for key, v in small:
            print(f'   ({v["looks"]} looks) {key[0]} | {key[1]} | '
                  + ', '.join(f'{e}@{ESS[e].isoformat()}' for e in v['essays']) + f' | gaps {v["gaps"]}')
    for key, v in big:
        print(f'   {v["looks"]} looks | {key[0]} | {key[1]} | '
              + ', '.join(f'{e}@{ESS[e].isoformat()}' for e in v['essays'])
              + f' | gaps {v["gaps"]}')
    return t


def main():
    disp = lambda k: 'disputed' in DOCS[k]['flags']
    A = subjects_a()
    BU = subjects_b('unit')
    BS = subjects_b('section')
    BUs = subjects_b('unit', include_omitted=False)
    BSs = subjects_b('section', include_omitted=False)
    print('tracker #81 | count81.py | corpus-metadata.json sha256 computed outside')
    print('source_version', M['source_version'], '| essays with day-level dates:', len(ESS),
          '| excluded (foundational or no day date):', sorted(set(DOCS) - set(ESS)))
    print('unmapped units:', sorted({u for s in BS.values() for u in s if u.startswith('UNMAPPED')}))
    res = {}
    for nm, subj in [('(a) curated debates', A), ('(b-unit) provision paragraph', BU), ('(b-section) article/section', BS)]:
        for wn, wf in [('W1', writer_w1), ('W2 pen name', writer_w2)]:
            res[(nm, wn)] = report(f'{nm} | {wn}', stands(subj, wf))
        res[(nm, 'W1 disputed dropped')] = report(f'{nm} | W1 disputed dropped', stands(subj, writer_w1, disp))
    for nm, subj in [('(b-unit) shown-only', BUs), ('(b-section) shown-only', BSs)]:
        res[(nm, 'W1')] = report(f'{nm} | W1', stands(subj, writer_w1))
    # (a) consistency: document pages against debate listings
    print('=' * 100)
    mism = []
    for deb, v in M['debates'].items():
        listed = set(v['docs'])
        paged = {k for k, d in DOCS.items() if deb in d['appears_in_debates'] and d['collection'] != 'foundational'}
        if listed != paged:
            mism.append((deb, sorted(listed - paged), sorted(paged - listed)))
    print('(a) debate listing vs document pages, mismatches (listed-not-paged, paged-not-listed):', mism)
    wo = [c['from'] for c in M['provision_connections'] if c['whole_document_only']]
    print('whole-document-only provision connections (no provision; outside (b)):', len(wo), sorted(wo))


if __name__ == '__main__':
    main()
