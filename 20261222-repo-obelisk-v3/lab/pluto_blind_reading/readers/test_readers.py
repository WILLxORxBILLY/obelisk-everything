"""Invented inputs only. No discovery/globbing of packet or key directories."""
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from .run import ARMS, HERE, items, predictions, run
from .text import contextual

FIXTURE = HERE/'fixtures/invented.jsonl'


class ReadersTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.lines = FIXTURE.read_text().splitlines()
        cls.records = list(predictions(cls.lines))

    def test_schema_and_base_roles(self):
        roles = 'affirm unclear question quote past qualified deny other affirm unclear other unclear'.split()
        for (pred,_),line,role in zip(self.records,self.lines,roles,strict=True):
            row = json.loads(line)
            self.assertEqual(pred['context']['role'],role)
            for arm in ARMS:
                p = pred[arm]; self.assertEqual(set(p),{'id','role','speaker','span','confidence'})
                self.assertEqual(p['id'],row['id']); self.assertTrue(p['speaker'].strip())
                self.assertTrue(p['span'] and p['span'] in row['text']); self.assertTrue(0<=p['confidence']<=1)
        self.assertEqual(self.records[3][0]['context']['speaker'],'Mira')
        self.assertEqual(self.records[6][0]['keyword']['role'],'affirm')

    def test_read_precedes_current_write(self):
        first,second = self.records[:2]
        self.assertEqual(set(first[1]['prior']['phase_predictions'].values()),{0.})
        self.assertEqual(first[1]['postdecision_operation']['kind'],'classical_port_observe')
        self.assertGreater(first[1]['postdecision_operation']['delta_R_fro'],0.)
        # Same lexical route, post-evolution PRE-write prior. A positive unit
        # observation does not imply the next physical quadrature is positive.
        self.assertAlmostEqual(second[1]['prior']['phase_predictions']['affirm'],-.015211972960913,places=8)
        self.assertEqual(second[0]['lag'],second[0]['context'])
        # Omitting the first event removes the following native signal, not a role.
        row=json.loads(self.lines[0]); row['text']='Just a toy orbit.'
        pred, audit=list(predictions([json.dumps(row),self.lines[1]]))[1]
        self.assertEqual(audit['prior']['phase_predictions']['affirm'],0.)
        self.assertEqual(pred['lag'],pred['context'])

    def test_decoder_positive_control_not_a_native_observation(self):
        fragment = 'Pluto, the ninth planet.'
        for a,p,role in ((.15,.09,'affirm'),(.04,.18,'past'),(.09,0.,'unclear'),(.16,.15,'unclear')):
            state = {'affirm':a,'past':p}
            self.assertEqual(contextual(fragment,'',state)[0]['role'],role)
            self.assertEqual(contextual('Pluto is not the ninth planet.','',state)[0]['role'],'deny')

    def test_no_future_read_and_no_cross_group_state(self):
        def no_suffix():
            yield self.lines[0]
            raise RuntimeError('lookahead')
        self.assertEqual(next(predictions(no_suffix())),self.records[0])
        self.assertEqual(list(predictions(self.lines[9:])),self.records[9:])
        self.assertEqual(self.records[9][0]['lag'],self.records[9][0]['context'])

    def test_context_gate_and_neutral_ablation(self):
        for (pred,audit),line in zip(self.records,self.lines,strict=True):
            row=json.loads(line)
            zero=contextual(row['text'],row['context'],{'affirm':0,'past':0,'deny':0})[0]
            self.assertEqual(zero,{k:v for k,v in pred['context'].items() if k!='id'})
            if audit['rule'] != 'tenseless_full_reference':
                self.assertEqual(pred['lag'],pred['context'])
        self.assertEqual(contextual('It remains the ninth planet.','')[0]['role'],'unclear')
        self.assertEqual(contextual('Pluto is ninth from the Sun.','')[0]['role'],'other')
        self.assertEqual(contextual('Pluto was called the ninth planet.','')[0]['role'],'past')

    def test_packet_fails_closed(self):
        a=json.loads(self.lines[0]); b={**a,'group':'B','id':'b'}
        for rows in ([],[a,a],[a,{**a,'id':'a2'}],[a,b,{**a,'id':'c'}],
                     [{**a,'gold':'affirm'}],[{**a,'context':None}],[{**a,'order':True}]):
            with self.subTest(rows=rows), self.assertRaises(ValueError):
                list(items(map(json.dumps,rows)))
        with self.assertRaises(ValueError):
            list(items(['{"id":"a",'+self.lines[0][1:]]))

    def test_summary_reconciles_to_predictions(self):
        with TemporaryDirectory() as d:
            out=Path(d)/'outputs'; run(FIXTURE,out)
            streams=[[json.loads(x) for x in (out/(a+'.jsonl')).read_text().splitlines()] for a in ARMS]
            actual=[a['id'] for a,b in zip(*streams[1:],strict=True) if a['role']!=b['role']]
            report=json.loads((out/'summary.json').read_text())
            self.assertEqual(report['changed_ids'],actual); self.assertEqual(actual,[])
            self.assertEqual(report['role_changed'],len(actual)); self.assertEqual(report['groups'],2)
            with self.assertRaises(FileExistsError):
                run(FIXTURE,out)
            invalid=Path(d)/'bad'; invalid.write_text(self.lines[0]+'\n{}\n')
            with self.assertRaises(ValueError):
                run(invalid,Path(d)/'bad_out')
            self.assertFalse((Path(d)/'bad_out').exists())


if __name__=='__main__':
    unittest.main()
