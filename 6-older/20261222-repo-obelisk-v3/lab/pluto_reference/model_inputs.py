"""Source admission, provenance and observation clock for the Pluto replay. No fitting."""
from __future__ import annotations

import csv
import hashlib
import json
import math
from collections import Counter, defaultdict
from datetime import datetime

from . import placement

AXIOM = 'Pluto is the ninth planet'
# Categorical local-oscillator channels chosen BEFORE running the field; not measurements,
# angles of the physical cone, truth/polarity, weights, or estimates of a person's stance.
PHASE = {'assertion': 0., 'qualified_assertion': 0., 'conventional_order': math.pi / 4,
         'historical_report': math.pi / 2, 'quotation': 3 * math.pi / 4,
         'attributed_question': math.pi / 3, 'remembered_order': 5 * math.pi / 4,
         'advocacy': 3 * math.pi / 2}
MODEL = {'model:prior': 'Stipulated circular mixture on the resolved cell span; not an observed preparation.',
         'model:clock': 'Ordinal sample clock. No interpolation or evolution over unsampled years. Each >7-day gap starts afresh from the same prior.',
         'model:apex': 'Externally stipulated finite apex condition, not acquired or fitted from text.',
         'model:channel': 'One phase-coded classical native-port target per admitted observation. Unit target and variance are model inputs; not a survey, sensor or belief.',
         'model:blind': 'Same admitted event times, one target each; replace content/role by equal weights and zero phase.',
         'model:off': 'Withhold every external observation, keep the phase-free prior and the engine evolution.',
         'model:withhold': 'User-declared removal of a source event; no rescheduling or baseline refit.'}


def read_json(path):
    return json.loads(path.read_bytes())


def timestamp(text):
    # ISO timestamps in sources are UTC; reject silently local/ambiguous times.
    if not isinstance(text, str) or not text.endswith('Z'):
        raise ValueError('expected an ISO UTC timestamp, got ' + repr(text))
    return datetime.fromisoformat(text.replace('Z', '+00:00'))


def validate_fit(fit, base, passages):
    if fit['schema'] != placement.SCHEMA or fit['axiom'] != AXIOM:
        raise ValueError('wrong placement schema or reference')
    signature = json.dumps({k: v for k, v in fit.items() if k not in {'fit_sha256', 'provenance'}},
                           ensure_ascii=False, sort_keys=True, separators=(',', ':'), allow_nan=False)
    prov = fit['provenance']
    if hashlib.sha256(signature.encode()).hexdigest() != fit['fit_sha256']:
        raise ValueError('placement numerical fingerprint mismatch')
    if hashlib.sha256((base / 'data/calibration/lines.jsonl').read_bytes()).hexdigest() != prov['input_lines_sha256']:
        raise ValueError('calibration text differs from the placement record')
    ids = set(prov['oldids'])
    if (not ids or not prov['train_ids'] or set(prov['train_ids']) & set(prov['reserved_ids'])
            or ids & {p['oldid'] for p in passages} or not timestamp(prov['latest_train_timestamp'])
            < timestamp(prov['cutoff_exclusive']) <= min(timestamp(p['timestamp']) for p in passages)):
        raise ValueError('training-replay overlap, missing training evidence, or invalid time boundary')
    cells = fit['cells']
    if len(cells) < 2 or len({c['id'] for c in cells}) != len(cells):
        raise ValueError('fixed distinct cell identities required')
    for c in cells:
        if not (0 <= c['b'] < c['a'] < 1 and 0 <= c['theta'] < 2 * math.pi):
            raise ValueError('invalid or coalesced learned site')


def classify(row, fit):
    """Conservative source gate; never reclassify ambiguous words to get a drive."""
    ann, adm, rep = row['annotation'], row['admission'], row['repetition']
    if type(adm['eligible']) is not bool:
        raise ValueError('source gate must be an explicit boolean')
    repeat = bool(rep['quote_seen'] or rep['restored_prior_body'] or rep['identical_to_parent_passage_id'])
    role = ann['role']
    if not adm['eligible'] or repeat:
        if repeat:
            kind = 'repeated_or_restored'
        elif role in {'unknown', 'mixed'}:
            kind = 'open_or_mixed_role'
        elif ann['scope'] in {'other_body','mission','other_ordering'} or role in {'other_referent','other_ordering','mission'}:
            kind = 'irrelevant_to_A'
        else:
            kind = 'insufficient_or_baseline_context'
        return dict(write=False, category=kind, reason=adm['reason'], role=role)
    if ann['scope'] != 'full' or adm['state'] not in {'known','question'} or role not in PHASE:
        raise ValueError('admitted source but unsupported scope, state or role: ' + row['id'])
    routing = placement.transform(fit, row['quote'], evidence_state=adm['state'])
    return dict(write=routing['write'], category='admitted' if routing['write'] else 'lexical_abstention',
                reason=routing['reason'], role=role, routing=routing)


def load_inputs(base, *, frozen_fit=None):
    data = base / 'data'
    passages = [json.loads(line) for line in (data / 'passages.jsonl').read_text().splitlines() if line.strip()]
    fit = read_json(base / 'placement.json') if frozen_fit is None else frozen_fit
    validate_fit(fit, base, passages)
    trends = read_json(data / 'trends.json')
    if trends['reference'] != AXIOM:
        raise ValueError('Trends metadata refers to a different A')
    windows = {w['id']: (w['start_utc'][:10], w['end_exclusive_utc'][:10]) for w in trends['windows']}
    def period(day):
        return next((k for k, (s, e) in windows.items() if s <= day < e), 'selected witness outside activity windows')
    sources = {k: {'kind':'model_declaration', 'label':v} for k, v in MODEL.items()}
    sources['google:series'] = dict(kind='attention_measurement', source_file='data/trends.json',
                                    status=trends['status'], series=trends['series'], coverage=trends['coverage'],
                                    note='Missing series is not zero; search attention is not a stance.')
    for w in trends['witnesses']:
        primary = next(s for s in trends['sources'] if s['id'] == w['source_id'])
        sources['google:' + w['id']] = dict(w, kind='sparse_attention_witness', source_url=primary['url'],
                                           source_file='data/trends.json', primary_path=primary['path'])
    counts = defaultdict(Counter)
    metaids = set()
    with (data / 'activity.csv').open(newline='') as f:
        for r in csv.DictReader(f):
            day = r['timestamp'][:10]
            if period(day) != r['window'] or r['oldid'] in metaids:
                raise ValueError('duplicate or out-of-window revision metadata')
            metaids.add(r['oldid']); counts[day][r['current_title']] += 1
    rows = []
    for day, by_page in counts.items():
        key = 'wiki:activity:' + day
        sources[key] = dict(kind='revision_metadata_only', date=day, period=period(day), count=sum(by_page.values()),
                            by_page=dict(by_page), source_file='data/activity.csv', locator='UTC date = ' + day,
                            note='Daily activity on followed pages, not independent assertions or whole public activity.')
    for p in passages:
        key, time, oldid = p['id'], p['timestamp'], p['oldid']
        if key in sources or not p['quote'].strip() or f'oldid={oldid}' not in p['source_url'] or not p['locator']['raw_span_sha256']:
            raise ValueError('duplicate or untraceable passage: ' + key)
        route = classify(p, fit)
        sources[key] = dict(p, kind='wikipedia_passage', role=p['annotation']['role'],
                            context=p['annotation']['rationale'], source_file='data/passages.jsonl')
        rows.append(dict(date=time, period=period(time[:10]), source_keys=[key], label=p['page'] + ' · ' + p['annotation']['role'].replace('_',' '),
                         source=key, route=route, oldid=oldid, metadata_only=False, id=key))
    # One end-of-day tick only on represented activity dates without an inspected passage.
    # Counts do not set the magnitude/number of updates. A missing semantic sample is not no historical event.
    passage_days = {r['date'][:10] for r in rows}
    for day in sorted(counts.keys() - passage_days):
        key = 'wiki:activity:' + day
        rows.append(dict(date=day + 'T23:59:59Z', period=period(day), source_keys=[key],
                         label='Revision activity; no inspected semantic event', source=key, route=None, oldid=None,
                         metadata_only=True, id=key))
    rows.sort(key=lambda r: (r['date'], r['oldid'] or 0, r['id']))
    previous = None; segment = 0
    for r in rows:
        time = timestamp(r['date']); gap = None if previous is None else (time.date() - previous.date()).days
        reset = gap is None or gap > 7
        if reset:
            segment += 1
        # Clauses in the very same revision have an explicit serialization, not invented elapsed time.
        r.update(reset=reset, segment=segment, evolve=previous != time, gap_days=gap)
        previous = time
    return fit, sources, rows, {'activity_records':len(metaids), 'activity_windows':windows,
                                'attention_status':trends['status'], 'n_passages':len(passages),
                                'schedule':'Comparable model steps in source order; >7-day gaps reprepare. Metadata-only timestamps are UTC day-close ticks, not edits. Simultaneous clauses ordered by stable source key with zero intervening duration.',
                                'periods':'Sparse selected revision timestamps are not continuous speech, exposure, or observation.'}
