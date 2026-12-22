"""Reproduce the placement diagnostics from the frozen record, without changing it.

Use `python -m lab.pluto_reference.placement_checks --output <metrics.json>` in repo root.
This is a routing check, not evaluation against observed physical cell locations or public beliefs.
"""
from __future__ import annotations

import argparse
import gzip
import hashlib
import itertools
import json
import math
import os
import platform
import re
from collections import Counter, defaultdict
from difflib import SequenceMatcher
from pathlib import Path

import numpy as np
import scipy
from scipy.optimize import linear_sum_assignment
from scipy.spatial.distance import pdist, squareform
from scipy.stats import rankdata

from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.smooth_profiles import SmoothCell
from . import placement as p


def file_hash(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def content_words(text):
    # Return original *surface* terms, so transform applies its light stem exactly once.
    return [u for u in re.findall('[a-z]+', text.casefold()) if p.tokens(u)]


def all_words(text):
    return re.findall('[a-z0-9]+', text.casefold())


def closest_wording(text, train):
    q = all_words(text)
    shingles = {tuple(q[i:i+4]) for i in range(len(q)-3)}
    candidates = []
    for r in train:
        w = all_words(r['text'])
        other = {tuple(w[i:i+4]) for i in range(len(w)-3)}
        overlap = len(shingles & other) / max(1, len(shingles))
        span = SequenceMatcher(None, q, w, autojunk=False).find_longest_match().size
        exact = bool(q) and span == len(q)
        near = (bool(shingles) and overlap >= 0.60) or (len(q) >= 5 and span/len(q) >= 0.80)
        candidates.append((exact, near, max(overlap, span/max(1, len(q))), overlap, span, r['id']))
    exact, near, _, overlap, span, rid = max(candidates)
    bucket = 'verbatim_words' if exact else ('near_copy' if near else ('short_undetermined' if len(q) < 5 else 'new_by_screen'))
    return {'class': bucket, 'closest_train_id': rid, 'query_words': len(q), 'fourgram_fraction': overlap,
            'longest_contiguous_match': span, 'continuous_fraction': span / max(1, len(q))}


def holdout(fit, held, perms, *, exclude_query_terms=False):
    rows, ws, ys = [], [], []
    for r in held:
        terms = content_words(r['text'])
        query, answer = ' '.join(terms[::2]), ' '.join(terms[1::2])
        if exclude_query_terms:
            seen = set(p.tokens(query))
            answer = ' '.join(w for w in terms[1::2] if not set(p.tokens(w)) & seen)
        route = p.transform(fit, query, evidence_state='known')  # lexical probe ONLY, not a historical write
        y, hit, _ = p.lexical_scores(fit, answer)
        row = {'id': r['id'], 'page': r['page'], 'routed': route['write'], 'reason': route['reason'],
               'remainder_has_terms': bool(hit), 'remainder_terms': len(hit), 'query_terms': len(route['matched_terms'])}
        if route['write'] and hit:
            w = np.array(route['weights']); y = np.array(y)
            row.update(weighted=float(w @ y), uniform=float(y.mean()), excess=float(w @ y - y.mean()))
            ws.append(w); ys.append(y)
        rows.append(row)
    if not ws:
        return {'rows': rows, 'n_reserved': len(held), 'n_scored': 0, 'interpretation': 'no supported split-text pairs to score'}
    ws, ys = np.array(ws), np.array(ys)
    k = len(fit['cells']); cross = ws.T @ ys / len(ws)
    null = cross[np.arange(k)[None, :], perms].sum(axis=1)
    obs = np.trace(cross)
    by_page = {}
    for title in sorted({r['page'] for r in rows}):
        local = [r for r in rows if r['page'] == title]
        x = [r['excess'] for r in local if 'excess' in r]
        by_page[title] = {'reserved': len(local), 'scored': len(x), 'mean_excess': float(np.mean(x)) if x else None}
    all_x = [r['excess'] for r in rows if 'excess' in r]
    # Permute a common component association across all lines; do not treat lines as independent hypothesis tests.
    return {'rows': rows, 'n_reserved': len(held), 'n_routed': sum(r['routed'] for r in rows), 'n_scored': len(ws),
            'mean_weighted_cosine': float(obs), 'mean_uniform_cosine': float(ys.mean()),
            'mean_paired_excess': float(np.mean(all_x)), 'median_paired_excess': float(np.median(all_x)),
            'n_positive_excess': sum(x > 0 for x in all_x), 'n_possible_correspondences': len(null),
            'common_shuffle_2.5_50_97.5pct': np.quantile(null, [.025,.5,.975]).tolist(),
            'shuffle_fraction_at_least_observed': float(np.mean(null >= obs-1e-12)), 'by_page': by_page}


def rank_alignment(d1, d2, perms, k):
    i,j = np.triu_indices(k, 1)
    x, y = rankdata(d1), rankdata(d2)
    x -= x.mean(); x /= np.linalg.norm(x)
    y -= y.mean(); y /= np.linalg.norm(y)
    Y = squareform(y)
    scores = np.concatenate([Y[b[:, i], b[:, j]] @ x for b in np.array_split(perms, 64)])
    obs = float(x @ y)
    return {'spearman': obs, 'pairs': len(x), 'shuffle_2.5_50_97.5pct': np.quantile(scores, [.025,.5,.975]).tolist(),
            'shuffle_fraction_at_least_observed': float(np.mean(scores >= obs-1e-12))}


def native_checks(fit, perms):
    cells = fit['cells']; k = len(cells)
    cs = [SmoothCell(c['a'],c['b'],c['theta']) for c in cells]
    # Compare unweighted cell-profile overlaps only, not the apex dynamics.
    def profile_gram(orders):
        return ObeliskSystem(axiom=fit['axiom'], cells=cs, orders=orders,
                             placement_source='learned', reference=None).ops.G

    G0 = profile_gram((20,16,36))
    G = profile_gram((32,24,64))
    eig = np.linalg.eigvalsh(G)
    xyz = np.array([[c['r']*math.cos(c['theta']), c['r']*math.sin(c['theta']), c['h']] for c in cells])
    Dlex = pdist([c['centroid'] for c in fit['components']], metric='cosine')
    Dnative = pdist(xyz, metric='euclidean')
    Dprofile = np.sqrt(np.maximum(0,2 - 2*G[np.triu_indices(k,1)]))
    spread = {z: float(np.ptp([c[z] for c in cells])) for z in ('a','b')}
    spread.update(min_departure=float(min(c['departure'] for c in cells)),
                  min_pairwise_angle_radians=float(min(abs(np.angle(np.exp(1j*(c['theta']-d['theta'])))) for c,d in itertools.combinations(cells,2))))
    return {'native_gram_orders': [[20,16,36],[32,24,64]], 'rank': int(np.linalg.matrix_rank(G)),
            'min_gram_eigenvalue': float(eig[0]), 'gram_condition_number': float(eig[-1]/eig[0]),
            'gram_max_abs_grid_difference': float(np.abs(G0-G).max()), 'coordinate_spread':spread,
            'native_exterior_vs_lexical_distance':rank_alignment(Dlex,Dnative,perms,k),
            'native_profile_vs_lexical_distance':rank_alignment(Dlex,Dprofile,perms,k)}


def compare_fits(ref, alt):
    a, b = ref['vocabulary'], alt['vocabulary']; common = sorted(set(a)&set(b))
    ia, ib = {w:i for i,w in enumerate(a)}, {w:i for i,w in enumerate(b)}
    U = np.array([c['centroid'] for c in ref['components']])[:, [ia[w] for w in common]]
    V = np.array([c['centroid'] for c in alt['components']])[:, [ib[w] for w in common]]
    na, nb = np.linalg.norm(U,axis=1),np.linalg.norm(V,axis=1)
    sims = (U / na[:,None]) @ (V / nb[:,None]).T
    l,r = linear_sum_assignment(-sims)
    c1 = [ref['cells'][i] for i in l]; c2 = [alt['cells'][i] for i in r]
    A = np.array([[c['a'], c['b'], c['theta']] for c in c1])
    B = np.array([[c['a'], c['b'], c['theta']] for c in c2])
    raw = np.abs(np.angle(np.exp(1j * (A[:, 2] - B[:, 2]))))
    # The gauge is free: choose the best rotation and reflection in the plane, not a cell-specific correction.
    def align(sign):
        delta = A[:,2] - sign*B[:,2]; offset = np.angle(np.exp(1j*delta).sum())
        return np.abs(np.angle(np.exp(1j*(delta-offset))))
    aligned = min((align(1), align(-1)), key=lambda d: float(np.sum(1-np.cos(d))))
    return {'common_terms': len(common), 'minimum_retained_centroid_norm': float(min(na.min(),nb.min())),
            'matched_common_term_cosine_min_median_max': np.quantile(sims[l,r],[0,.5,1]).tolist(),
            'mean_abs_delta_a': float(np.abs(A[:,0]-B[:,0]).mean()), 'mean_abs_delta_b': float(np.abs(A[:,1]-B[:,1]).mean()),
            'mean_circular_delta_theta_raw_rad': float(raw.mean()), 'mean_circular_delta_theta_aligned_rad': float(aligned.mean()),
            'matched_ids': [[x['id'],y['id']] for x,y in zip(c1,c2)]}


def perturbations(fit, train):
    rows = sorted(train, key=lambda r:r['id'])
    chunks = [content_words(r['text']) for r in rows]
    bag = [w for a in chunks for w in a]
    rng = np.random.default_rng(415); rng.shuffle(bag)
    start = 0; rewired=[]
    for chunk in chunks:
        rewired.append(' '.join(bag[start:start+len(chunk)])); start += len(chunk)
    assert Counter(w for r in rows for w in p.tokens(r['text'])) == Counter(w for s in rewired for w in p.tokens(s))
    mixed = compare_fits(fit, p.fit_texts(rewired))
    deleted = {t:compare_fits(fit,p.fit_texts(r['text'] for r in rows if r['page']!=t)) for t in sorted({r['page'] for r in rows})}
    return {'within_corpus_word_rewire':mixed, 'rewire_seed':415, 'word_bag_identical':True,
            'source_deletion':deleted, 'matching':'maximum sum cosine on intersection of vocabularies; assignment only for comparison'}


def score_witnesses(fit, train, path):
    rows = [json.loads(s) for s in path.read_text('utf-8').splitlines()]
    prov = fit['provenance']; oldids = set(prov['oldids']); min_time = min(p._time(r['timestamp']) for r in rows)
    if oldids & {r['oldid'] for r in rows} or p._time(prov['latest_train_timestamp']) >= min_time:
        raise ValueError('chronological or revision overlap with replay')
    # Verify that replay's separately collected immutable revision fixtures also do not include a calibration oldid.
    fixture_ids = set()
    for fp in sorted((path.parent/'raw/http/wiki').glob('content-*.json.gz')):
        data=json.loads(gzip.decompress(fp.read_bytes()))
        fixture_ids.update(v['revid'] for page in data['query']['pages'] for v in page['revisions'])
    if not fixture_ids or fixture_ids & oldids or not {r['oldid'] for r in rows}.issubset(fixture_ids):
        raise ValueError('replay fixture membership or source separation failed')
    result=[]
    for row in rows:
        a = p.route_passage(fit, row)
        if a['write'] and not a['source_admitted']:
            raise AssertionError('write without source admission')
        forced = p.transform(fit, row['quote'], evidence_state='known')
        result.append(dict(id=row['id'],oldid=row['oldid'],norm_quote_sha256=p.sha(' '.join(all_words(row['quote']))),
                           copied_vs_train=closest_wording(row['quote'],train),
                           counterfactual_lexical_pass_if_all_admitted=forced['write'],**a))
    def group(key):
        buckets=defaultdict(list)
        for s in result: buckets[key(s)].append(s)
        return {k:{'rows':len(group),'unique_quotes':len({s['norm_quote_sha256'] for s in group}),
                   'source_admitted':sum(s['source_admitted'] for s in group),'routed':sum(s['write'] for s in group)}
                for k,group in sorted(buckets.items())}
    return {'input_sha256':file_hash(path),'n_rows':len(rows),'n_oldids':len({r['oldid'] for r in rows}),
            'n_unique_normalized_quotes':len({s['norm_quote_sha256'] for s in result}),
            'n_distinct_immutable_fixture_ids': len(fixture_ids), 'calibration_fixture_intersection':sorted(oldids&fixture_ids),
            'earliest_timestamp':min_time.isoformat(), 'latest_timestamp':max(p._time(r['timestamp']) for r in rows).isoformat(),
            'n_source_admitted':sum(s['source_admitted'] for s in result),'n_routed':sum(s['write'] for s in result),
            'n_source_blocked_but_lexically_placeable':sum(not s['source_admitted'] and s['counterfactual_lexical_pass_if_all_admitted'] for s in result),
            'by_wording':group(lambda s:s['copied_vs_train']['class']), 'by_evidence':group(lambda s:s['evidence_state']),
            'by_reason':dict(sorted(Counter(s['reason'] for s in result).items())),
            'routed_top_cell_counts':dict(sorted(Counter(fit['cells'][int(np.argmax(s['weights']))]['id'] for s in result if s['write']).items())),
            'rows':result}


def main(out):
    packed=p.HERE/'placement.json'; fit=json.loads(packed.read_text('utf-8'))
    train,held=p.split_rows(p.load_calibration()[0]); k=len(fit['cells'])
    if p.sha(p._canonical({k:v for k,v in fit.items() if k not in {'fit_sha256','provenance'}})) != fit['fit_sha256']:
        raise ValueError('invalid fit digest')
    perms=np.array(list(itertools.permutations(range(k))),dtype=np.int8)
    results={'method':'frozen retrospective lexical routing checks; no observed native locations or future truth target',
             'python':platform.python_version(),'numpy':np.__version__,'scipy':scipy.__version__,
             'thread_environment':{k:os.environ.get(k) for k in ('OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','BLIS_NUM_THREADS','NUMEXPR_NUM_THREADS')},
             'placement_file_sha256':file_hash(packed),'fit_sha256':fit['fit_sha256'],'code_sha256':file_hash(Path(__file__)),
             'train_reserved_counts':[len(train),len(held)],'n_documents_used':fit['optimizer']['n_used'],'n_features':len(fit['vocabulary']),
             'centroid_sizes':[c['members'] for c in fit['cells']], 'centered_variance_in_chart':sum(fit['axes']['fraction_centered_variance']),
             'heldout_split_text':holdout(fit,held,perms),'native_geometry':native_checks(fit,perms),
             'postfit_sensitivity_disjoint_terms':holdout(fit,held,perms,exclude_query_terms=True),
             'content_and_page_controls':perturbations(fit,train),'historical_replay':score_witnesses(fit,train,p.HERE/'data/passages.jsonl')}
    if file_hash(packed) != results['placement_file_sha256']:
        raise AssertionError('mutated fit')
    out.write_text(json.dumps(results,indent=2,ensure_ascii=False,allow_nan=False)+'\n',encoding='utf-8')
    h, r = results['heldout_split_text'], results['historical_replay']
    print('fit digest',fit['fit_sha256'],'| heldout: scored',h['n_scored'],'of',len(held),'| replay: routed',r['n_routed'],'of',r['n_source_admitted'],'admitted,',r['n_rows'],'rows total')


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument('--output',type=Path,required=True)
    main(ap.parse_args().output)
