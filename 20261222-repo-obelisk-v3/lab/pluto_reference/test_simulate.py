"""Regression checks on real frozen cells and source admission; history-wide checks: model_checks.py."""
from __future__ import annotations

import copy
import csv
import json
from pathlib import Path
import re
import shutil
import tempfile
import unittest

from . import simulate as sim
from . import model_inputs as inp
from . import model_io as io

np = sim.np


class PlutoEngineTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.fit,cls.sources,cls.rows,_=inp.load_inputs(sim.BASE)

    def test_passage_scope_repeat_and_clock(self):
        R={r['id']:r for r in self.rows}
        def writes(key): return R[key]['route']['write']
        self.assertTrue(writes('wiki-468784369-reported-question'))
        self.assertEqual(self.sources['wiki-468784369-reported-question']['annotation']['role'],'attributed_question')
        self.assertTrue(writes('wiki-714156260-pluto-entry'))
        for k in ('wiki-714156260-pallas','wiki-390325340-ought','wiki-757414686-ceres','wiki-71594321-lead','wiki-71594435-lead'):
            self.assertFalse(writes(k),k)
        self.assertEqual(R['wiki-71594321-lead']['route']['category'],'open_or_mixed_role')
        self.assertEqual(R['wiki-71594435-lead']['route']['category'],'repeated_or_restored')
        self.assertEqual((inp.timestamp(R['wiki-71594435-lead']['date'])-inp.timestamp(R['wiki-71594321-lead']['date'])).total_seconds(),45)
        self.assertTrue(all(r['reset'] for r in self.rows if r['gap_days'] is None or r['gap_days']>7))
        self.assertFalse(R['wiki-468784369-reported-question']['evolve'])  # second clause at same observed revision time
        self.assertIsNone(self.sources['google:series']['series'])
        self.assertTrue(any(r['route'] is None and r['metadata_only'] for r in self.rows))

    def test_explicit_admission_is_a_veto_and_repeat_is_not_a_write(self):
        row=copy.deepcopy(self.sources['wiki-468784369-reported-question'])
        row['admission']['eligible']=False; self.assertFalse(inp.classify(row,self.fit)['write'])
        row['admission']['eligible']=True; row['repetition']['quote_seen']=True
        self.assertFalse(inp.classify(row,self.fit)['write'])
        row['admission']['eligible']='true'; self.assertRaises(ValueError,inp.classify,row,self.fit)

    def test_count_attention_metamorphism(self):
        # A deliberately counterfactual fixture, never published as historical evidence:
        # double counts on each represented date but retain the same dates, texts, gates and geometry.
        with tempfile.TemporaryDirectory() as tmp:
            b=Path(tmp); data=b/'data'; (data/'calibration').mkdir(parents=True)
            for rel in ('placement.json','data/passages.jsonl','data/calibration/lines.jsonl'):
                shutil.copyfile(sim.BASE/rel,b/rel)
            tr=json.loads((sim.BASE/'data/trends.json').read_bytes()); tr['witnesses']=[]
            (data/'trends.json').write_text(json.dumps(tr))
            with (sim.BASE/'data/activity.csv').open(newline='') as f, (data/'activity.csv').open('w',newline='') as output:
                rd=csv.DictReader(f); wr=csv.DictWriter(output,fieldnames=rd.fieldnames); wr.writeheader()
                for r in rd: wr.writerow(r); wr.writerow(r|{'oldid':'count-probe:'+r['oldid']})
            _,distorted,other,_=inp.load_inputs(b); self.assertEqual(other,self.rows)
            key=next(k for k in self.sources if k.startswith('wiki:activity:'))
            self.assertEqual(distorted[key]['count'],2*self.sources[key]['count'])
            self.assertFalse(any(v['kind']=='sparse_attention_witness' for v in distorted.values()))
            original=sim.make_system(self.fit,0.); mutant=sim.make_system(self.fit,0.)
            for a,z in zip(self.rows,other):
                sim.step(original,a,'source',set());sim.step(mutant,z,'source',set())
                np.testing.assert_array_equal(original.mean,mutant.mean); np.testing.assert_array_equal(original.P_cl,mutant.P_cl)

    def test_content_blind_relabels_do_not_change_whole_history(self):
        original=sim.make_system(self.fit,0.); mutant=sim.make_system(self.fit,0.)
        for row in self.rows:
            changed=copy.deepcopy(row); rr=changed['route']
            if rr and rr['write']:
                rr['role']='quotation' if rr['role']=='attributed_question' else 'attributed_question'
                rr['routing']['weights']=np.roll(rr['routing']['weights'],1).tolist()
            sim.step(original,row,'blind',set());sim.step(mutant,changed,'blind',set())
            np.testing.assert_array_equal(original.mean,mutant.mean); np.testing.assert_array_equal(original.P_cl,mutant.P_cl)

    def test_no_state_prepared_as_historical_rest_or_label(self):
        s=sim.make_system(self.fit,0.); sim.prepare(s)
        self.assertTrue(s.eta>0); self.assertEqual(np.linalg.norm(s.mean),0)
        obs=sim.hilbert(s); r=s.R.copy(); s.axiom='DIAGNOSTIC display alias (no change to apex boundary)'
        self.assertEqual(obs,sim.hilbert(s)); np.testing.assert_array_equal(r,s.R)
        # Missing axiom must be the reason for refusal (not e.g. invalid roughness units).
        with self.assertRaisesRegex(ValueError,'non-empty apex axiom'):
            sim.ObeliskSystem('',s.cells,reference=s.reference,roughness_scale='none')

    def test_learned_audit_cannot_be_satisfied_by_labeled_declared_cells(self):
        # Same numeric sites but EXPLICITLY DECLARED for this negative test, not historical outcomes.
        learned=sim.make_system(self.fit,0.)
        s=sim.ObeliskSystem(sim.AXIOM,learned.cells,orders=sim.CFG['orders'],placement_source='declared',
                            reference=learned.reference,roughness_scale='none')
        sim.prepare(s); sim.evolve(s); sim.condition(s,np.eye(s.n_cells)[0],0.,['fixture:declared'],'source')
        s.query_interior_field(np.array([[.1,0,.5]])); s.query_exterior_cells()
        audit=s.construction_audit(require_apex=True,require_learned_placement=True)
        self.assertFalse(audit['valid_obelisk_run']); self.assertEqual(len(audit['missing']),1); self.assertIn('placement_source',audit['missing'][0])


class PortableFieldTests(unittest.TestCase):
    def test_missing_swapped_corrupt_or_reordered_shard_never_decodes(self):
        with tempfile.TemporaryDirectory() as tmp:
            b=Path(tmp); path=b/'model.json'; raw=np.arange(25*3,dtype=float).reshape(25,3)/21
            frames=[{'id':str(i),'density':row} for i,row in enumerate(raw)]
            shards=io.pack_density('a',frames,b)
            model={'schema':io.SCHEMA,'probes':{'xyz':[[0,0,0]]*3},'branches':{'a':{'frames':frames,'density_shards':shards}}}
            original=io.json_bytes(model); path.write_bytes(original)
            out=io.load_model(path); np.testing.assert_array_equal(raw,[f['density'] for f in out['branches']['a']['frames']])
            name=shards[0]['file']; f=b/name; valid=f.read_bytes(); f.unlink()
            with self.assertRaisesRegex(FileNotFoundError,re.escape(name)): io.load_model(path)
            f.write_bytes(valid[:-1]+bytes([valid[-1]^1]))
            with self.assertRaisesRegex(ValueError,re.escape(name)): io.load_model(path)
            f.write_bytes((b/shards[1]['file']).read_bytes())
            with self.assertRaisesRegex(ValueError,re.escape(name)): io.load_model(path)
            f.write_bytes(valid); frames[0],frames[1]=frames[1],frames[0]; path.write_bytes(io.json_bytes(model))
            with self.assertRaisesRegex(ValueError,re.escape(name)): io.load_model(path)


if __name__=='__main__': unittest.main()
