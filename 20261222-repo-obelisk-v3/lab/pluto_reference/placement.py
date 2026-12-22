"""Pre-replay, lexical native cells for the Pluto reference. No role or truth targets.

    python -m lab.pluto_reference.placement                    # offline frozen fit
    transform(json.load(fitfile), passage, evidence_state='question')

The transform is pure stdlib, does not update the model, and returns no sign or belief.
Numerical fitting imports NumPy lazily; run in a single-BLAS-thread process (see placement.md).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import re
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
AXIOM = 'Pluto is the ninth planet'
CUTOFF = '2005-01-01T00:00:00Z'  # exclusive; provenance guard, never a feature
SCHEMA = 'pluto-lexical-placement/1'
K, STARTS, SEED = 8, 12, 27183
GATES = {'min_distinct_terms': 2, 'min_coverage': 0.25, 'min_cosine': 0.06, 'min_margin': 0.015, 'top_n': 2}
STOP = set('a about above after again against all am an and any are as at be because been before being below between both but by can could did do does doing down during each few for from further had has have having he her here hers herself him himself his how i if in into is it its itself just me more most my myself no nor not now of off on once only or other our ours ourselves out over own same she should so some such than that the their theirs them themselves then there these they this those through to too under until up us very was we were what when where which while who whom why will with would you your yours yourself yourselves'.split())


def tokens(text):
    out = []
    for t in re.findall(r'[a-z]+', text.casefold().replace('’', "'")):
        if len(t) < 2 or t in STOP:
            continue
        if len(t) > 4 and t.endswith('ies'):
            t = t[:-3] + 'y'
        elif len(t) > 3 and t.endswith('s') and not t.endswith(('ss', 'us', 'is')):
            t = t[:-1]
        if t not in STOP:
            out.append(t)
    return out


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def _canonical(obj):
    return json.dumps(obj, sort_keys=True, ensure_ascii=False, separators=(',', ':'), allow_nan=False)


def _time(s):
    v = datetime.fromisoformat(s.replace('Z', '+00:00'))
    if v.tzinfo is None:
        raise ValueError('timestamps require a timezone')
    return v.astimezone(timezone.utc)


def load_calibration(directory=HERE / 'data' / 'calibration'):
    directory = Path(directory)
    manifest = json.loads((directory / 'manifest.json').read_text('utf-8'))
    body = (directory / 'lines.jsonl').read_bytes()
    if hashlib.sha256(body).hexdigest() != manifest['lines_sha256']:
        raise ValueError('calibration evidence hash mismatch')
    rows = [json.loads(s) for s in body.decode('utf-8').splitlines()]
    pages = {r['oldid']: r for r in manifest['pages']}
    if len(rows) != manifest['records'] or len({r['id'] for r in rows}) != len(rows):
        raise ValueError('missing or duplicate line identity')
    for r in rows:
        p = pages[r['oldid']]
        if any(r[k] != p[k] for k in ('page', 'timestamp')) or sha(r['text']) != r['text_sha256']:
            raise ValueError('line lineage mismatch')
        if _time(r['timestamp']) >= _time(CUTOFF):
            raise ValueError('post-cutoff calibration is forbidden')
    return rows, manifest


def split_rows(rows):
    """A repeated text lands in the same bucket. No held-out text goes to the fitter."""
    train, held = [], []
    for r in rows:
        if _time(r['timestamp']) >= _time(CUTOFF):
            raise ValueError('post-cutoff calibration is forbidden')
        (held if int(sha(r['text'])[:8], 16) % 5 == 0 else train).append(r)
    return train, held


def _spherical(X, np):
    """Cosine k-means++ then Lloyd iteration. No empty/single-line components accepted."""
    if len(X) < 2 * K:
        raise ValueError('insufficient usable lines for the declared basis')
    best = None
    for restart in range(STARTS):
        rng = np.random.default_rng(SEED + restart)
        centers = [X[int(rng.integers(len(X)))]]
        for _ in range(1, K):
            residual = np.maximum(0, 1 - (X @ np.array(centers).T).max(axis=1))
            if residual.sum() < 1e-10:
                break
            centers.append(X[rng.choice(len(X), p=residual / residual.sum())])
        if len(centers) != K:
            continue
        C = np.array(centers)
        last = None
        for step in range(100):
            labels = (X @ C.T).argmax(axis=1)
            if last is not None and np.array_equal(labels, last):
                if np.bincount(labels, minlength=K).min() < 2:
                    break
                objective = float((X * C[labels]).sum())
                if best is None or objective > best[0] + 1e-12:
                    best = (objective, restart, step, C.copy(), labels.copy())
                break
            means = np.array([X[labels == j].sum(axis=0) for j in range(K)])
            norms = np.linalg.norm(means, axis=1)
            if norms.min() < 1e-10:
                break
            C = means / norms[:, None]
            last = labels
    if best is None:
        raise ValueError('nondegenerate cosine clusters not supported by the corpus')
    return best


def _idf_vector(ts, vocab_index, idfs):
    freqs = Counter(ts)
    v = {vocab_index[t]: (1 + math.log(n)) * idfs[vocab_index[t]] for t, n in freqs.items() if t in vocab_index}
    norm = math.sqrt(sum(s * s for s in v.values()))
    return {i: s / norm for i, s in v.items()}, sorted(t for t in freqs if t in vocab_index)


def _pack(values):
    # Stable serialization of this small corpus fit, not a quantized optimizer.
    return [round(float(v), 12) for v in values]


def fit_texts(texts):
    """Only unlabelled text enters the learner. No dates, counts, roles, names of pages or oldids."""
    import numpy as np
    from engine.learned_map.relation_cells import compile_relations

    docs = sorted(set(texts))  # canonical row order, exact duplicate observations get no extra weight
    ts = [tokens(t) for t in docs]
    df = Counter(w for row in ts for w in set(row))
    vocab = sorted(w for w, n in df.items() if 2 <= n < 0.90 * len(docs))
    if len(vocab) < K:
        raise ValueError('insufficient nonconstant fitted vocabulary')
    lookup = {w: i for i, w in enumerate(vocab)}
    idf = np.array([1 + math.log((1 + len(docs)) / (1 + df[w])) for w in vocab])
    X = np.zeros((len(docs), len(vocab)))
    for j, row in enumerate(ts):
        for i, v in _idf_vector(row, lookup, idf)[0].items():
            X[j, i] = v
    mask = X.any(axis=1)
    X = X[mask]
    used = [s for s, m in zip(docs, mask) if m]
    obj, restart, steps, C, labels = _spherical(X, np)
    base = X.mean(axis=0)
    _, sv, vt = np.linalg.svd(X - base, full_matrices=False)
    if len(sv) < 5 or sv[3] < 1e-7 or min(sv[:4] - sv[1:5]) < 1e-8:
        raise ValueError('not four separated, nonzero PCA directions')
    axes = vt[:4].copy()
    pivots = np.argmax(np.abs(axes), axis=1)
    axes *= np.sign(axes[np.arange(4), pivots])[:, None]
    scale = sv[:4] / math.sqrt(len(X) - 1)
    order = sorted(range(K), key=lambda j: tuple(vocab[i] for i in np.argsort(-C[j], kind='stable')[:6]))
    levels, rel, details = {}, [], []
    for idx, j in enumerate(order):
        rid = f'lex-{idx + 1:02d}'
        cluster = X[labels == j]
        z = (cluster.mean(axis=0) - base) @ axes.T / scale
        if np.hypot(z[0], z[1]) < 1e-7 or abs(z[2] - z[3]) < 1e-7:
            raise ValueError('coalesced levels or undefined angular projection')
        k3, k4 = f'{rid}:pc3', f'{rid}:pc4'
        levels[k3], levels[k4] = [round(1 / (1 + math.exp(-float(v))), 12) for v in z[2:]]
        theta = round(math.atan2(z[1], z[0]) % math.tau, 12)
        rel.append({'id': rid, 'from': k3, 'to': k4, 'theta': theta})
        members = np.where(labels == j)[0]
        exemplar = int(members[(X[members] @ C[j]).argmax()])
        details.append({'id': rid, 'centroid': _pack(C[j]), 'n_lines': len(cluster), 'z': _pack(z),
                        'exemplar_text_sha256': sha(used[exemplar]),
                        'top_terms': [vocab[i] for i in np.argsort(-C[j], kind='stable')[:8]]})
    cells = compile_relations(AXIOM, levels, rel)['cells']
    for cell, d in zip(cells, details):
        cell['top_terms'] = d['top_terms']
        cell['members'] = d['n_lines']
        if cell['coalesced']:
            raise ValueError('coalesced native cell')
    return {'schema': SCHEMA, 'axiom': AXIOM, 'method': 'unit-tfidf/spherical-kmeans+centered-PCA4/native-two-setpoint-v1',
            'cells': cells, 'components': details, 'vocabulary': vocab, 'idf': _pack(idf), 'gates': dict(GATES),
            'axes': {'loadings': [_pack(v) for v in axes], 'mean': _pack(base), 'sd': _pack(scale),
                     'positive_pivots': [vocab[i] for i in pivots], 'first_five_singular_values': _pack(sv[:5]),
                     'fraction_centered_variance': _pack((sv[:4] ** 2) / (sv ** 2).sum())},
            'optimizer': {'seed': SEED, 'starts': STARTS, 'selected_start': restart, 'iterations': steps,
                          'training_sum_cosine': round(obj, 12), 'n_unique_lines': len(docs),
                          'n_used': len(used), 'n_empty': len(docs) - len(used)}}


def build(directory=HERE / 'data' / 'calibration'):
    rows, manifest = load_calibration(directory)
    train, held = split_rows(rows)
    model = fit_texts(r['text'] for r in train)
    model['fit_sha256'] = sha(_canonical(model))  # binds numerical model, not source IDs or labels
    model['provenance'] = {'calibration_manifest': 'data/calibration/manifest.json', 'cutoff_exclusive': CUTOFF,
                           'latest_train_timestamp': max(r['timestamp'] for r in train),
                           'input_lines_sha256': manifest['lines_sha256'],
                           'train_text_sha256': sha(_canonical(sorted({r['text'] for r in train}))),
                           'oldids': sorted({r['oldid'] for r in train}), 'train_ids': sorted(r['id'] for r in train),
                           'reserved_ids': sorted(r['id'] for r in held), 'split': 'text_sha256[:8] as hex % 5 == 0 => reserved'}
    return model


def lexical_scores(fit, text):
    if fit['schema'] != SCHEMA:
        raise ValueError('unknown placement version')
    words = tokens(text)
    lookup = {w: i for i, w in enumerate(fit['vocabulary'])}
    v, matched = _idf_vector(words, lookup, fit['idf'])
    sims = [sum(c['centroid'][i] * w for i, w in v.items()) for c in fit['components']]
    return sims, matched, len(set(words))


def transform(fit, text, *, evidence_state='no_write'):
    """Weights are *lexical routing*, not evidence strength. Authorize context externally first.

    known     explicit, independently admitted relationship to the whole reference (not truth)
    question  explicitly attributed and admitted question about that reference (not an assertion)
    partial   context present, ordinal/whole proposition unresolved: no write
    no_write  default, mixed/unsupported/unrelated/repeated/metadata-only: no write
    """
    states = {'known', 'question', 'partial', 'no_write'}
    valid = isinstance(evidence_state, str) and evidence_state in states
    state = evidence_state if valid else 'no_write'
    w = [0.0] * len(fit['cells'])
    ans = {'evidence_state': state, 'write': False, 'reason': '', 'weights': w,
           'matched_terms': [], 'coverage': 0.0, 'top_cosine': None, 'margin': None}
    if not valid:
        ans['reason'] = 'unrecognized_evidence_state'
    elif state == 'partial':
        ans['reason'] = 'partial_reference_not_authorized'
    elif state == 'no_write':
        ans['reason'] = 'source_not_authorized'
    elif not isinstance(text, str) or not text.strip():
        ans['reason'] = 'missing_text'
    else:
        scores, matched, n_words = lexical_scores(fit, text)
        order = sorted(range(len(scores)), key=lambda i: -scores[i])
        first, second = scores[order[0]], scores[order[1]]
        g = fit['gates']
        cov = len(matched) / max(1, n_words)
        ans.update(matched_terms=matched, coverage=cov, top_cosine=first, margin=first-second)
        if len(matched) < g['min_distinct_terms']:
            ans['reason'] = 'too_few_known_terms'
        elif cov < g['min_coverage']:
            ans['reason'] = 'insufficient_vocabulary_coverage'
        elif first < g['min_cosine']:
            ans['reason'] = 'weak_lexical_affinity'
        elif first - second < g['min_margin']:
            ans['reason'] = 'ambiguous_lexical_route'
        else:
            chosen = order[:g['top_n']]
            weight_sum = sum(scores[i] ** 2 for i in chosen)
            for i in chosen:
                w[i] = scores[i] ** 2 / weight_sum
            ans.update(write=True, reason='attributed_question_route' if state == 'question' else 'source_admitted_lexical_route')
    return ans


def route_passage(fit, row):
    """Adapter for the curated passages.jsonl. Fail closed; scope never selects a cell.

    Preserves useful partial evidence separately from a write about the complete A.
    An explicit eligibility bit AND recognized whole-reference state are required.
    """
    admission = row.get('admission') or {}
    annotation = row.get('annotation') or {}
    rep = row.get('repetition') or {}
    repeat = any(rep.get(k) for k in ('quote_seen', 'restored_prior_body', 'identical_to_parent_passage_id'))
    scope = annotation.get('scope')
    if repeat:
        state = 'no_write'
    elif scope in {'planet_status_only', 'membership_and_teaching_only', 'planet_status_and_system_count', 'system_count_only'}:
        state = 'partial'
    elif annotation.get('role') in {None, 'unknown', 'mixed'}:
        state = 'no_write'
    elif admission.get('eligible') is True and scope == 'full' and admission.get('state') in ('known', 'question'):
        state = admission['state']
    else:
        state = 'no_write'
    ans = transform(fit, row.get('quote'), evidence_state=state)
    ans.update(source_id=row.get('id'), source_admitted=admission.get('eligible') is True,
               source_reason=admission.get('reason'), role=annotation.get('role'), scope=scope)
    if repeat:
        ans['reason'] = 'previously_seen_or_restored'
    return ans


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=HERE / 'placement.json')
    args = parser.parse_args()
    packed = build()
    payload = json.dumps(packed, indent=2, ensure_ascii=False, allow_nan=False) + '\n'
    args.output.write_text(payload, encoding='utf-8')
    print(f"fit {packed['fit_sha256']} | {len(packed['cells'])} fixed cells | {len(packed['vocabulary'])} terms | {packed['optimizer']['n_used']} lines")
