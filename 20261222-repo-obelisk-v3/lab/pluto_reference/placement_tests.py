"""Regression and falsification checks for the Pluto placement (repo-root unittest command in placement.md)."""
from __future__ import annotations

import copy
import gzip
import hashlib
import json
import math
import tempfile
import unittest
from collections import Counter, defaultdict
from pathlib import Path

import numpy as np

from . import placement as p
from . import placement_checks as checks


class PlacementTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.path = p.HERE / 'placement.json'
        cls.fit = json.loads(cls.path.read_text())
        cls.rows, cls.manifest = p.load_calibration()
        cls.train, cls.reserved = p.split_rows(cls.rows)
        cls.passage_path = p.HERE / 'data/passages.jsonl'
        cls.passages = [json.loads(v) for v in cls.passage_path.read_text().splitlines()]
        cls.metrics = json.loads((p.HERE.parents[1] / '.arkenos/runs/pluto-rebuild/placement/metrics.json').read_text())

    def test_archive_training_and_replay_boundaries(self):
        prov = self.fit['provenance']
        self.assertEqual(set(prov['train_ids']), {r['id'] for r in self.train})
        self.assertEqual(set(prov['reserved_ids']), {r['id'] for r in self.reserved})
        self.assertTrue(set(prov['train_ids']).isdisjoint(prov['reserved_ids']))
        self.assertEqual((len(self.rows),len(self.train),len(self.reserved)), (160,127,33))
        self.assertTrue({r['text'] for r in self.train}.isdisjoint({r['text'] for r in self.reserved}))
        self.assertLess(max(p._time(r['timestamp']) for r in self.rows), min(p._time(r['timestamp']) for r in self.passages))
        self.assertTrue(set(prov['oldids']).isdisjoint({r['oldid'] for r in self.passages}))
        with self.assertRaisesRegex(ValueError,'post-cutoff'):
            p.split_rows([dict(self.train[0], timestamp='2004-12-31T14:00:00-10:00')])
        with self.assertRaisesRegex(ValueError,'timezone'):
            p.split_rows([dict(self.train[0], timestamp='2004-01-01T00:00:00')])

    def test_calibration_detects_modified_line_bytes(self):
        with tempfile.TemporaryDirectory() as td:
            root=Path(td); (root/'manifest.json').write_text(json.dumps(self.manifest)); (root/'lines.jsonl').write_text('{}\n')
            with self.assertRaisesRegex(ValueError,'evidence hash'):
                p.load_calibration(root)

    def test_exact_rebuild_and_feature_perimeter(self):
        self.assertEqual(self.fit, p.build())
        train = list(reversed([dict(r, fake_truth=True, role='made-up', page='do not fit me', count=10**9, oldid=999) for r in self.train]))
        # Change and repeat reserved wording, keeping it in the designated bucket; metadata and repeats are not features.
        s = 'unknown heldout quasar'
        while int(p.sha(s)[:8],16) % 5:
            s += 'x'
        rows = train + [dict(r,text=s) for r in self.reserved]
        train1,_ = p.split_rows(rows); inputs = [r['text'] for r in train1]; inputs += inputs[:9]
        self.assertEqual(p.sha(p._canonical(p.fit_texts(inputs))),self.fit['fit_sha256'])

    def test_reject_constant_corpus(self):
        with self.assertRaisesRegex(ValueError,'insufficient|nondegenerate'):
            p.fit_texts(['the planet the planet'] * 300)

    def test_all_coordinates_recovered_from_training_words(self):
        """Independently reconstruct each centroid assignment and all coordinates from train tokens + packed axes."""
        fit = self.fit; vocab=fit['vocabulary']; idx={w:i for i,w in enumerate(vocab)}
        idf = np.array(fit['idf']); cent=np.array([d['centroid'] for d in fit['components']]); vectors=[]; text_ids=[]
        df = Counter(w for row in self.train for w in set(p.tokens(row['text'])))
        np.testing.assert_allclose(idf, [1+math.log((1+len(self.train))/(1+df[w])) for w in vocab], atol=1e-11,rtol=0)
        for row in self.train:
            counts=Counter(p.tokens(row['text'])); x=np.zeros(len(vocab))
            for w,n in counts.items():
                if w in idx: x[idx[w]]=(1+math.log(n))*idf[idx[w]]
            if np.linalg.norm(x): vectors.append(x/np.linalg.norm(x)); text_ids.append(row['id'])
        X=np.array(vectors); labels=np.argmax(X@cent.T,axis=1); bar=X.mean(axis=0); axes=np.array(fit['axes']['loadings'])
        np.testing.assert_allclose(bar,fit['axes']['mean'],atol=1e-11,rtol=0)
        z=(X-bar)@axes.T; z/=z.std(axis=0,ddof=1)
        self.assertEqual(len(X),126)
        for i,cell in enumerate(fit['cells']):
            memb=X[labels==i]; expected=memb.mean(axis=0); expected/=np.linalg.norm(expected)
            np.testing.assert_allclose(expected,cent[i],atol=1e-11,rtol=0)
            z1,z2,z3,z4=z[labels==i].mean(axis=0); u,v=(1/(1+math.exp(-z3)),1/(1+math.exp(-z4)))
            np.testing.assert_allclose([cell['a'],cell['b'],cell['theta']],[max(u,v),min(u,v),math.atan2(z2,z1)%math.tau],atol=1e-9,rtol=0)
            self.assertTrue(0 <= cell['b'] < cell['a'] < 1 and 0 <= cell['theta'] < math.tau)
            self.assertEqual(len(memb),cell['members'])

    def test_pure_transform_states_and_auxiliary_terms(self):
        before=p._canonical(self.fit); sentence=p.AXIOM
        yes=p.transform(self.fit,sentence,evidence_state='known'); q=p.transform(self.fit,sentence,evidence_state='question')
        self.assertEqual(yes['weights'],q['weights']); self.assertEqual(q['reason'],'attributed_question_route')
        self.assertAlmostEqual(sum(yes['weights']),1); self.assertEqual(sum(w>0 for w in yes['weights']),2)
        self.assertTrue(all(w>=0 for w in yes['weights']))
        for state in ('partial','no_write','not a source state',None):
            a=p.transform(self.fit,sentence,evidence_state=state); self.assertFalse(a['write']); self.assertEqual(sum(a['weights']),0)
        self.assertFalse(p.transform(self.fit,sentence)['write']); self.assertEqual(before,p._canonical(self.fit))
        # This is an intentional limit, not inference of assent. Independent annotation must supply polarity/context.
        neg=p.transform(self.fit,'Pluto is not the ninth planet',evidence_state='known')
        self.assertEqual(yes['weights'],neg['weights'])

    def test_missing_oov_and_ambiguous_inputs_abstain(self):
        for text,reason in ((None,'missing_text'),('zqxy zqrtv qwxp','too_few_known_terms')):
            a=p.transform(self.fit,text,evidence_state='known'); self.assertEqual(a['reason'],reason); self.assertFalse(a['write'])
        c=copy.deepcopy(self.fit)
        for part in c['components']: part['centroid']=self.fit['components'][3]['centroid']
        a=p.transform(c,p.AXIOM,evidence_state='known'); self.assertEqual(a['reason'],'ambiguous_lexical_route'); self.assertEqual(sum(a['weights']),0)
        a=p.transform(self.fit,'pluto planet '+' '.join(['unknown'+chr(97+j) for j in range(12)]),evidence_state='known')
        self.assertEqual(a['reason'],'insufficient_vocabulary_coverage'); self.assertFalse(a['write'])

    def test_source_gates_and_observed_rows(self):
        row={r['id']:r for r in self.passages}
        for rid,expected in [('wiki-468784369-reported-question','question'),('wiki-9872967-traditional-list','known'),('wiki-71456304-count','partial'),('wiki-71263345-ceres','no_write')]:
            r=row[rid]; result=p.route_passage(self.fit,r); self.assertEqual(result['evidence_state'],expected)
            loc=r['locator']; raw=json.loads(gzip.decompress((p.HERE/'data'/loc['fixture']).read_bytes()))
            rev=next(v for page in raw['query']['pages'] for v in page['revisions'] if v['revid']==r['oldid'])
            span=rev['slots']['main']['content'][loc['start']:loc['end']]
            self.assertEqual(span,r['raw_quote']); self.assertEqual(p.sha(span),loc['raw_span_sha256'])
        r=copy.deepcopy(row['wiki-468784369-reported-question']); r['repetition']['quote_seen']=True
        self.assertFalse(p.route_passage(self.fit,r)['write']); self.assertFalse(p.route_passage(self.fit,{'quote': p.AXIOM})['write'])
        broken=copy.deepcopy(row['wiki-9872967-traditional-list']); broken['annotation']['role']='mixed'
        self.assertFalse(p.route_passage(self.fit,broken)['write'])
        for r in self.passages:
            a=p.route_passage(self.fit,r); self.assertFalse(a['write'] and r['admission']['eligible'] is not True)

    def test_run_record_and_content_controls(self):
        metrics=self.metrics; hist=metrics['historical_replay']; n=metrics['native_geometry']; ctl=metrics['content_and_page_controls']
        self.assertEqual(checks.file_hash(self.path),metrics['placement_file_sha256'])
        self.assertEqual(checks.file_hash(self.passage_path),hist['input_sha256']); self.assertEqual(self.fit['fit_sha256'],metrics['fit_sha256'])
        self.assertEqual(n['rank'],len(self.fit['cells'])); self.assertGreater(n['min_gram_eigenvalue'],0.01)
        self.assertLess(n['gram_max_abs_grid_difference'],0.002); self.assertTrue(ctl['word_bag_identical'])
        self.assertEqual(len(ctl['source_deletion']),5)
        for k in ('mean_abs_delta_a','mean_abs_delta_b','mean_circular_delta_theta_aligned_rad'):
            self.assertGreater(ctl['within_corpus_word_rewire'][k],1e-4)
        actual={r['id']:p.route_passage(self.fit,r) for r in self.passages}
        for r in hist['rows']:
            self.assertEqual(actual[r['id']]['weights'],r['weights']); self.assertEqual(actual[r['id']]['reason'],r['reason'])
        self.assertFalse(hist['calibration_fixture_intersection']); self.assertGreater(hist['n_source_blocked_but_lexically_placeable'],0)

    def test_copy_screen_against_real_example(self):
        r=next(r for r in self.passages if r['id']=='wiki-9872967-traditional-list')
        x=checks.closest_wording(r['quote'],self.train)
        self.assertEqual((x['class'],x['closest_train_id']),('verbatim_words','enwiki:9014416:L9'))
        synthetic=[{'id':'test','text':'one two three four five six seven eight nine ten'}]
        self.assertEqual(checks.closest_wording('one two three four five six seven eight new last',synthetic)['class'],'near_copy')
        self.assertEqual(checks.closest_wording('two extra',synthetic)['class'],'short_undetermined')


if __name__=='__main__':
    unittest.main()
