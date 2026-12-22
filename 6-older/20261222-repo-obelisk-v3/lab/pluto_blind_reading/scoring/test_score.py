"""Synthetic regression oracles. Never discovers or opens held-out streams."""
from copy import deepcopy
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

from fixture import fixture, make, write_rows

RUN = Path(__file__).resolve().parents[1]/'run.py'
spec = importlib.util.spec_from_file_location('blind_score_under_test', RUN)
sc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sc)


class Scores(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.folder = Path(tmp.name)/'toy'
        make(self.folder)
        self.paths = {name: self.folder/(stem+'.jsonl') for name, stem in
                      [('packet','packet'),('key1','key1'),('key2','key2'),('keyword','keyword'),
                       ('text','context'),('state','lag'),('audit','audit')]}

    def report(self):
        return sc.score(self.paths, self.paths['audit'])

    def test_fixed_counts(self):
        r = self.report()
        e = r['evaluations']['consensus']; a = e['by_arm']
        self.assertEqual((r['packet_n'], e['n'], e['target_k'], e['matched_k']), (7, 6, 4, 3))
        self.assertEqual([a[x]['matched_ids'] for x in sc.ARMS], [list('abc'), list('bca'), list('bfa')])
        self.assertEqual([a[x]['matched']['false_affirm'] for x in sc.ARMS], [2, 1, 1])
        self.assertEqual([a[x]['full']['false_affirm'] for x in sc.ARMS], [5, 2, 1])
        self.assertEqual([a[x]['full']['correct'] for x in sc.ARMS], [1, 3, 3])
        self.assertEqual(a['state']['top80_ids'], list('edcb'))
        self.assertEqual(a['state']['top80_non_unclear_over_reference_n'], 1/6)
        self.assertEqual(a['state']['full']['answered_accuracy'], 2/3)
        self.assertEqual(a['state']['full']['role_recall']['unclear'], 1)
        self.assertIsNone(a['state']['full']['role_recall']['qualified'])
        self.assertEqual(a['state']['full']['macro_recall'], .5)
        self.assertEqual(a['text']['full']['confusion_truth_by_prediction']['unclear']['affirm'], 1)
        self.assertFalse(e['numerical_criteria_met'])

    def test_joins_and_group_contributions(self):
        e = self.report()['evaluations']['consensus']
        p = e['pairs']['text__state']
        self.assertEqual(p['common_matched']['ids'], list('ab'))
        self.assertEqual(p['common_answered']['ids'], list('ab'))
        self.assertEqual(e['common_answered_all']['ids'], list('ab'))
        self.assertEqual(p['full']['correctness'], dict(both=1,left_only=2,right_only=2,neither=1))
        self.assertEqual(p['common_matched']['by_arm']['state']['false_affirm'], 0)
        self.assertEqual([g['text_minus_state_false_affirm'] for g in e['groups'].values()], [1,0,-1,0])
        test = e['group_sign_test']
        self.assertEqual((test['improved'],test['worsened'],test['tied'],test['two_sided_p']), (1,1,1,1))

    def test_key_sensitivity(self):
        r = self.report(); e = r['evaluations']
        self.assertEqual(r['agreement']['disagreement_ids'], ['g'])
        self.assertEqual(r['agreement']['key1_by_key2']['qualified']['affirm'], 1)
        for s, expected in [('key1',(4,3)), ('key2',(3,4))]:
            self.assertEqual(e[s]['n'], 7)
            self.assertEqual(tuple(e[s]['by_arm'][a]['full']['correct'] for a in ('text','state')), expected)
        self.assertEqual(e['key2']['by_arm']['text']['full']['true_affirm_recall'], .5)
        self.assertEqual(e['key2']['by_arm']['text']['full']['missed_affirm'], 1)
        self.assertIsNone(r['cases'][-1]['streams']['text']['consensus_exact'])

    def test_separate_evidence_and_alias_review(self):
        r = self.report(); cases = {c['id']: c['streams'] for c in r['cases']}
        row = cases['d']['text']
        self.assertTrue(row['consensus_exact'])
        self.assertEqual(row['locations'], ['context'])
        self.assertEqual((row['support_review'],row['attribution_review']), ('implausible','plausible'))
        self.assertNotEqual(row['speaker'], cases['d']['key1']['speaker'])
        self.assertFalse(cases['e']['text']['span_verbatim'])
        self.assertFalse(cases['f']['state']['span_verbatim'])
        self.assertEqual(cases['a']['text']['attribution_review'], 'not_reviewed')
        qa = r['evidence_and_completeness']['text']
        self.assertEqual((qa['reported_retries'],qa['retry_count_unknown_rows'],qa['missing_rows']), (2,6,0))
        self.assertEqual(sc.score(self.paths)['evaluations'], r['evaluations'])

    def test_order_invariance(self):
        before = self.report()
        for name, rows in fixture().items():
            write_rows(self.paths[name], reversed(rows))
        after = self.report()
        self.assertNotEqual(before.pop('input_sha256'), after.pop('input_sha256'))
        self.assertEqual(before, after)

    def test_no_consensus_no_score(self):
        rows = fixture()['key2']
        for row in rows:
            row['role'] = 'question'
        write_rows(self.paths['key2'], rows)
        e = self.report()['evaluations']['consensus']
        self.assertEqual((e['n'], e['matched_k']), (0,0))
        self.assertIsNone(e['matched_coverage']); self.assertIsNone(e['group_sign_test']['two_sided_p'])
        self.assertIsNone(e['by_arm']['state']['full']['macro_recall'])
        self.assertFalse(e['numerical_criteria_met'])

    def test_all_abstain_is_not_success(self):
        rows = fixture()['keyword']
        for row in rows:
            row['role'] = 'unclear'
        write_rows(self.paths['keyword'], rows)
        e = self.report()['evaluations']['consensus']
        self.assertEqual(e['matched_k'], 0)
        self.assertIsNone(e['by_arm']['text']['matched']['accuracy'])
        self.assertEqual(e['by_arm']['keyword']['full']['correct'], 1)
        self.assertEqual(e['by_arm']['keyword']['full']['missed_affirm'], 1)
        self.assertFalse(e['numerical_criteria_met'])

    def test_group_test_and_safeguards(self):
        # Six groups of ten rows: seven shared affirm hits, one text-only false affirm and
        # two low-confidence negatives in each. Signs must be group signs, not case signs.
        packet, truth, readers = {}, {}, {a:{} for a in sc.ARMS}
        for g in range(6):
            for j in range(10):
                i = f'{g}:{j}'; packet[i] = {'group':str(g)}
                truth[i] = 'affirm' if j < 7 else 'other'
                for a in sc.ARMS:
                    readers[a][i] = dict(role='affirm' if a == 'text' and j == 7 else truth[i], confidence=1-j/10)
        def evaluate():
            return sc.evaluate(truth, packet, readers)
        e = evaluate(); t = e['group_sign_test']
        self.assertEqual((e['matched_k'], t['informative'], t['two_sided_p']), (48, 6, 1/32))
        self.assertAlmostEqual(t['improvement_fraction_ci95_given_non_tie'][0], .025**(1/6))
        self.assertEqual(t['improvement_fraction_ci95_given_non_tie'][1], 1)
        self.assertTrue(e['numerical_criteria_met'])
        readers['state']['0:0']['role'] = 'other'
        self.assertFalse(evaluate()['numerical_gate']['full_true_affirm_recall_not_lower'])
        readers['state']['0:0']['role'] = 'affirm'
        for g in range(6):
            for j in (8,9):
                readers['state'][f'{g}:{j}']['role'] = 'deny'
        self.assertFalse(evaluate()['numerical_gate']['full_accuracy_not_lower'])
        e = sc.evaluate({i:'other' for i in truth}, packet, readers)
        self.assertFalse(e['numerical_criteria_met']); self.assertIsNone(e['numerical_gate']['full_true_affirm_recall_not_lower'])
        self.assertEqual(sc.sign_test([1]*5+[0]*20)['two_sided_p'], 1/16)

    def test_malformed_or_incomplete_streams_rejected(self):
        original = fixture()
        for name, field, bad in [('key1','role','unknown'), ('text','role',{}), ('packet','order',True),
                                 ('state','confidence',True), ('state','confidence',1.001), ('text','speaker','  '),
                                 ('text','span',None), ('packet','context',None), ('text','retries',-1),
                                 ('audit','attribution','yes'), ('audit','id','ghost')]:
            with self.subTest(name=name,field=field,bad=bad):
                rows=deepcopy(original[name]); rows[0][field]=bad
                write_rows(self.paths[name],rows)
                with self.assertRaises(ValueError): self.report()
                write_rows(self.paths[name],original[name])
        for name, rows in [('text', original['text'][1:]), ('key1',original['key1']+[original['key1'][0]]),
                           ('state',original['state']+[dict(original['state'][0],id='extra')]),
                           ('packet',original['packet']+[dict(original['packet'][0],id='z')]),
                           ('audit',original['audit']*2), ('key1',[])]:
            with self.subTest(name=name,rows=len(rows)):
                write_rows(self.paths[name],rows)
                with self.assertRaises(ValueError): self.report()
                write_rows(self.paths[name],original[name])
        one=json.dumps(original['state'][0])
        for bad in [one+'\n\n', one[:-1]+',"role":"other"}', 'null', '{',
                    one[:-1]+',"foo":NaN}', one[:-1]+',"foo":1e1000}']:
            self.paths['state'].write_text(bad+'\n',encoding='utf-8')
            with self.assertRaisesRegex(ValueError,r'lag\.jsonl:\d+:'): self.report()

    def test_reader_file_bindings(self):
        full = self.report()['evaluations']['consensus']['by_arm']
        self.assertEqual((full['text']['full']['false_affirm'],full['state']['full']['false_affirm']), (2,1))
        self.paths['text'], self.paths['state'] = self.paths['state'], self.paths['text']
        with self.assertRaisesRegex(ValueError, 'text must bind to context.jsonl; got lag.jsonl'):
            self.report()

    def test_cli_exclusive_output(self):
        out = self.folder/'score.json'
        cmd = [sys.executable, str(RUN)]
        for name, path in self.paths.items():
            cmd.extend(['--'+name, str(path)])
        cmd.extend(['--out', str(out)])
        result = subprocess.run(cmd, capture_output=True); self.assertEqual(result.returncode,0,result.stderr)
        frozen = out.read_bytes(); self.assertEqual(json.loads(frozen),self.report())
        self.assertEqual(subprocess.run(cmd,capture_output=True).returncode,2)
        self.assertEqual(out.read_bytes(), frozen)
        out.unlink(); write_rows(self.paths['key1'],fixture()['key1'][:-1])
        result = subprocess.run(cmd, capture_output=True); self.assertEqual(result.returncode,2)
        self.assertIn(b"missing=['g']",result.stderr); self.assertFalse(out.exists())


if __name__ == '__main__':
    unittest.main()
