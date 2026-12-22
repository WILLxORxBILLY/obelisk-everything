"""Daily M, K, Trig and Inst channels for the five practice movements (DESIGN.md §1-2). Agent-written 2026-11-09 on
Billy's order of 18:12 CST. Standard library and numpy only; reads the CCC files and chronologies read-only and writes
only into ../data/. No pattern for any held-out movement is written or applied here.

Run: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B py/extract_daily.py   (from notes/empirical-prep-20261109)
"""
import csv
import datetime as dt
import hashlib
import json
import re
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
OUT = HERE.parent / 'data'
NOTES = HERE.parents[1]
CCC = NOTES / 'cone-model' / 'dynamics-test' / 'ml_pipeline' / 'raw' / 'ccc'
CHR_BLM = NOTES / 'cone-model' / 'dynamics-test' / 'chronology'
CHR_GEN = NOTES / 'cone-model' / 'generalization' / 'chronology'
START, END = dt.date(2017, 1, 1), dt.date(2025, 12, 22)
WEEK0 = dt.date(2017, 1, 2)
MOVES = ('blm', 'gun', 'abortion', 'immigration', 'israel_palestine')
CHANNELS = ('M', 'K', 'Trig', 'Inst', 'Trig_all')

# PREREGISTRATION.md with Amendment 1, as coded in generalization/ml_pipeline/run_test_amended.py (pattern, opposing side)
FOUR = {
    'gun': (r'gun|firearm|mass shooting|school shooting|shooting victims|gun violence|second amendment|2a|nra|assault weapon',
            r'for gun rights|second amendment rights|against gun control|2a'),
    'abortion': (r'abortion|roe|reproductive|pro-choice|pro-life|planned parenthood|dobbs',
                 r'against abortion|pro-life|for life|anti-abortion|for overturning roe'),
    'immigration': (r'immigra|\bice\b|deport|daca|refugee|asylum|border|migrant|travel ban|muslim ban',
                    r'for (immigration )?enforcement|for border (wall|security)|against (illegal )?immigration|for deport'),
    'israel_palestine': (r'palestin|gaza|israel|zionis|ceasefire|hamas|west bank',
                         r'for israel|in support of israel|against hamas|pro-israel|against antisemitism'),
}
PAT = {k: re.compile(v[0], re.I) for k, v in FOUR.items()}
OPP = {k: re.compile(v[1], re.I) for k, v in FOUR.items()}
# BLM's own rules C3/C4 (dynamics-test/ml_pipeline/01_eda.py MOVE, COUNTER; 02_prep.py clean_ccc)
BLM_MOVE = re.compile(r"black lives|blm\b|police (brutality|violence|killing|accountability|reform|misconduct)|racial justice|"
                      r"racism|racial equality|defund|justice for|george floyd|breonna|abolish (the )?police", re.I)
BLM_COUNTER = re.compile(r"police|blue lives|back the blue|law enforcement|first responders", re.I)

# Chronology types (DESIGN.md §2)
TRIG = {'four': {'trigger_attack_or_killing', 'trigger_enforcement_action', 'trigger_escalation', 'trigger_video_or_leak'},
        'blm': {'trigger_killing', 'trigger_video_release'}}
INST = {'four': {'trigger_ruling_or_law'},
        'blm': {'verdict_or_charging_decision', 'policy_federal', 'policy_state_local'}}
TRIG_ALL = {'four': TRIG['four'] | INST['four'],
            'blm': {'trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision'}}


def sha(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def day(s):
    try:
        return dt.date.fromisoformat(str(s).strip()[:10])
    except ValueError:
        return None


def read_ccc(log):
    csv.field_size_limit(10 ** 9)
    rows = []
    for name, sep in (('df_10808404.tab', '\t'), ('df_10822959.tab', '\t'), ('ccc-phase3-public.csv', ',')):
        with open(CCC / name, newline='', encoding='utf-8', errors='replace') as h:
            r = csv.reader(h, delimiter=sep)
            hd = next(r)
            ic = hd.index('claims') if 'claims' in hd else hd.index('claims_summary')
            idt, iv = hd.index('date'), hd.index('valence')
            seen, n0 = set(), 0
            for row in r:
                n0 += 1
                key = tuple(row)
                if key in seen:
                    continue                                   # rule C1: exact duplicate rows
                seen.add(key)
                g = lambda i: row[i] if i < len(row) else ''
                try:
                    v = float(g(iv))
                    v = int(v) if v in (0.0, 1.0, 2.0) else None   # rule C2
                except ValueError:
                    v = None
                rows.append((day(g(idt)), v, g(ic)))
            log['ccc_rows'][name] = {'read': n0, 'after_C1': len(seen), 'sha256': sha(CCC / name)}
    return rows


def nchron(s):
    return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())


def chronology(move):
    files = [CHR_BLM / f for f in ('triggers.csv', 'organisation.csv', 'outcomes.csv')] if move == 'blm' \
        else [CHR_GEN / f'{move}.csv']
    fam = 'blm' if move == 'blm' else 'four'
    out, seen, dropped = [], set(), {'not_established_or_unlisted': 0, 'not_day_precision': 0, 'duplicate': 0}
    for f in files:
        with open(f, newline='', encoding='utf-8') as h:
            for r in csv.DictReader(h):
                chans = [c for c, S in (('Trig', TRIG), ('Inst', INST), ('Trig_all', TRIG_ALL)) if r['type'] in S[fam]]
                if not chans:
                    continue
                if r['status'] != 'established' or nchron(r['in_independent_chronologies']) < 1:
                    dropped['not_established_or_unlisted'] += 1
                    continue
                d = day(r['date'])
                if r.get('date_precision') != 'day' or d is None:
                    dropped['not_day_precision'] += 1
                    continue
                key = (d, r['event'].strip())
                if key in seen:
                    dropped['duplicate'] += 1
                    continue
                seen.add(key)
                out.append({'date': d.isoformat(), 'channels': '+'.join(chans), 'type': r['type'], 'file': f.name,
                            'n_listings': nchron(r['in_independent_chronologies']), 'event': r['event'][:160]})
    return out, dropped


def main():
    OUT.mkdir(exist_ok=True)
    log = {'written': dt.datetime.now().isoformat(timespec='seconds'), 'ccc_rows': {}, 'movements': {}}
    rows = read_ccc(log)
    days = [START + dt.timedelta(d) for d in range((END - START).days + 1)]
    di = {d: k for k, d in enumerate(days)}
    nweeks = (END - WEEK0).days // 7 + 1
    D = {m: np.zeros((len(days), len(CHANNELS)), dtype=np.int64) for m in MOVES}
    tot = {m: {'M_all_dates': 0, 'K_all_dates': 0} for m in MOVES}
    blm_also_four, multi = 0, 0
    for d, v, cl in rows:
        hit4 = {m: bool(PAT[m].search(cl)) for m in FOUR}
        blm_hit = bool(BLM_MOVE.search(cl))
        is_multi = sum(hit4.values()) >= 2 or blm_hit              # Amendment 1, rule 3
        multi += is_multi and any(hit4.values())
        k = di.get(d) if d is not None else None
        # BLM, its own rules C3/C4
        if blm_hit and v in (0, 1):
            tot['blm']['M_all_dates'] += 1
            blm_also_four += any(hit4.values())
            if k is not None:
                D['blm'][k, 0] += 1
        if BLM_COUNTER.search(cl) and v == 2:
            tot['blm']['K_all_dates'] += 1
            if k is not None:
                D['blm'][k, 1] += 1
        if is_multi:
            continue
        for m in FOUR:
            if not hit4[m] or (m == 'gun' and 'police' in cl.lower()):
                continue
            opp = bool(OPP[m].search(cl))
            tot[m]['K_all_dates' if opp else 'M_all_dates'] += 1
            if k is not None:
                D[m][k, 1 if opp else 0] += 1
    for m in MOVES:
        ev, dropped = chronology(m)
        for e in ev:
            k = di.get(dt.date.fromisoformat(e['date']))
            if k is None:
                continue
            for c in e['channels'].split('+'):
                D[m][k, CHANNELS.index(c)] += 1
        with open(OUT / f'chronology_events_{m}.csv', 'w', newline='') as h:
            w = csv.DictWriter(h, fieldnames=list(ev[0].keys()))
            w.writeheader()
            w.writerows(ev)
        with open(OUT / f'daily_{m}.csv', 'w', newline='') as h:
            w = csv.writer(h)
            w.writerow(('date',) + CHANNELS)
            for d, r in zip(days, D[m]):
                w.writerow((d.isoformat(),) + tuple(int(x) for x in r))
        Wk = np.zeros((nweeks, len(CHANNELS)), dtype=np.int64)
        for d, r in zip(days, D[m]):
            if d >= WEEK0:
                Wk[(d - WEEK0).days // 7] += r
        with open(OUT / f'weekly_{m}.csv', 'w', newline='') as h:
            w = csv.writer(h)
            w.writerow(('week',) + CHANNELS)
            for j, r in enumerate(Wk):
                w.writerow(((WEEK0 + dt.timedelta(7 * j)).isoformat(),) + tuple(int(x) for x in r))
        log['movements'][m] = {
            'in_window_totals': {c: int(D[m][:, i].sum()) for i, c in enumerate(CHANNELS)},
            'days_with_event': {c: int((D[m][:, i] > 0).sum()) for i, c in enumerate(CHANNELS)},
            'all_dates_totals': tot[m], 'chronology_dropped': dropped,
            'chronology_events_outside_window': sum(1 for e in ev if not (START.isoformat() <= e['date'] <= END.isoformat()))}
    log['blm_M_events_also_matching_one_of_the_four_patterns'] = int(blm_also_four)
    log['events_matching_a_four_pattern_and_excluded_as_multi_issue'] = int(multi)
    # known answers: the amended run's totals (generalization/ml_pipeline/results_amended.json) and BLM rules C3/C4
    prior = json.loads((NOTES / 'cone-model' / 'generalization' / 'ml_pipeline' / 'results_amended.json').read_text())['data']
    checks = {m: {'M': [tot[m]['M_all_dates'], prior[m]['movement_events']], 'K': [tot[m]['K_all_dates'], prior[m]['opposing_events']]}
              for m in FOUR}
    checks['blm'] = {'M': [tot['blm']['M_all_dates'], 37264], 'K': [tot['blm']['K_all_dates'], 978]}
    log['known_answer_checks_[ours, prior]'] = checks
    log['known_answer_checks_all_equal'] = all(a == b for c in checks.values() for a, b in c.values())
    (OUT / 'extraction_log.json').write_text(json.dumps(log, indent=2))
    print(json.dumps({k: log[k] for k in ('known_answer_checks_[ours, prior]', 'known_answer_checks_all_equal')}, indent=1))
    for m in MOVES:
        print(m, log['movements'][m]['in_window_totals'], log['movements'][m]['days_with_event'])


if __name__ == '__main__':
    main()
