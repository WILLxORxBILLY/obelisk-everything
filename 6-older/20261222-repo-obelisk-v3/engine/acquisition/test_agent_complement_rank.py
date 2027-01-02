import itertools
import json
import math
from pathlib import Path
import tempfile
import unittest
import numpy as np

import agent_complement_rank as rank


class AgentRankTests(unittest.TestCase):
    def test_fixed_item_population_and_integer_answers(self):
        items=rank.make_items()
        self.assertEqual(items,rank.make_items())
        self.assertEqual(len(items),100)
        self.assertEqual(len({x['id'] for x in items}),100)
        self.assertTrue(all(len([i for i in items if i['family']==f])==10 for f in {i['family'] for i in items}))
        for item in items:self.assertEqual(rank.grade('FINAL: '+item['answer'],item['answer'])[0],1)

    def test_items_against_independent_solutions(self):
        for item in rank.make_items():
            w=item['witness'];answer=int(item['answer']);family=item['family']
            if family=='crt':
                m,n,a,b=w;self.assertEqual(answer,next(x for x in range(m*n) if x%m==a and x%n==b))
            elif family=='paths':
                m,n,bx,by=w;dp=np.zeros((m+1,n+1),dtype=object);dp[0,0]=1
                for x in range(m+1):
                    for y in range(n+1):
                        if (x,y)==(bx,by):dp[x,y]=0
                        elif (x,y)!=(0,0):dp[x,y]=(dp[x-1,y] if x else 0)+(dp[x,y-1] if y else 0)
                self.assertEqual(answer,dp[m,n])
            elif family=='divisibility':
                n,a,b,c=w;self.assertEqual(answer,sum((k%a==0 or k%b==0) and k%c!=0 for k in range(1,n+1)))
            elif family=='inventory':
                start,ship,sale,days=w;self.assertEqual(answer,start+sum(ship-sale*k for k in range(1,days+1)))
            elif family=='binomial':
                n,k=w;row=[1]
                for _ in range(n):row=[1]+[a+b for a,b in zip(row,row[1:])]+[1]
                self.assertEqual(answer,row[k])

    def test_grader_does_not_guess(self):
        for text in ['42','Answer is 42','FINAL: 42\nmore','FINAL: 42\nFINAL: 42','FINAL: 4.2e1']:
            self.assertEqual(rank.grade(text,'42')[0],0)
        self.assertEqual(rank.grade('reason\nFINAL: +0042','42')[0],1)

    def test_literal_shuffle_is_exactly_invariant(self):
        rng=np.random.default_rng(2);c=rng.integers(0,2,(100,24));v=rng.integers(0,2,(100,24,24,2))
        original=rank.item_tables(c,v)
        for _ in range(10):
            idx=rng.integers(100,size=100)
            tables=rank.item_tables(c[idx],v[idx]);shuffled=rank.literal_shuffle(c[idx],v[idx],rng)
            for a,b in zip(tables,shuffled):np.testing.assert_allclose(a.mean(axis=0),b,atol=1e-15)

    def test_reference_rank_cannot_remove_more_than_two_modes(self):
        rng=np.random.default_rng(4);a=rng.random(24);r=(a[:,None]+a[None,:])/2
        self.assertLessEqual(np.linalg.matrix_rank(r),2)
        s=np.diag([.2]*8+[0.]*16);p=s+r
        self.assertLessEqual(np.linalg.matrix_rank(p),10)

    def test_psd_shift_can_destroy_low_rank(self):
        s=np.diag([-1.,.5]+[0.]*22)
        self.assertEqual(np.linalg.matrix_rank(s),2)
        self.assertEqual(np.linalg.matrix_rank(s+np.eye(24)),23)
        self.assertEqual(rank.signature(s),dict(positive=1,negative=1,zero=22))

    def test_negative_modes_count_in_proposed_rank(self):
        # Constant per-item interaction has no item-bootstrap error; a negative
        # eigenvalue is a detected mode and must not be counted as absent signal.
        c=np.ones((100,3));v=np.zeros((100,3,3,2))
        result=rank.spectra(c,v,resamples=100)
        self.assertEqual(result['spectra']['S']['proposed_effective_rank'],1)
        self.assertEqual(result['spectra']['S']['proposed_signature']['negative'],1)
        self.assertEqual(result['verdict'],'inconclusive')

    def test_cost_includes_self_pair_two_revisions_and_singles(self):
        estimate=rank.cost_estimate()
        self.assertEqual(estimate['total_requests'],62400)
        self.assertEqual(estimate['revision_requests'],60000)
        self.assertEqual(sum(x['requests'] for x in estimate['scenarios']['expected']['models']),62400)
        self.assertEqual(rank.cost_estimate(200)['total_requests'],124800)

    def test_preparation_never_overwrites_or_claims_access(self):
        with tempfile.TemporaryDirectory() as d:
            path=Path(d)/'new';plan=rank.prepare(path)
            self.assertFalse(plan['spending_approved']);self.assertFalse(plan['model_access_verified'])
            self.assertEqual(len(list(rank.expected_keys(plan,rank.make_items()))),62400)
            with self.assertRaises(FileExistsError):rank.prepare(path)

    def test_payload_contains_no_answer_or_peer_identity(self):
        item={'question':'Compute 6*7.','answer':'secret-gold'};agent={'system_prompt':'answer'}
        p=rank.revision_payload(agent,item,'my answer','peer answer')
        self.assertNotIn('secret-gold',str(p));self.assertNotIn('model',str(p))

    def test_acquisition_rejects_indefinite_input(self):
        self.assertEqual(rank.acquisition_replay(np.diag([-1.]+[0.]*23),.1)['status'],'not_applicable')

    def test_direct_acquisition_and_prepaid_cost(self):
        s=np.ones((24,24))*.1
        result=rank.acquisition_replay(s,1e-10)
        for policy in ('maxdiag','random'):
            first=result['results'][policy]['48']
            self.assertEqual(first['pair_reads'],47)
            self.assertEqual(first['total_reads_including_singles'],71)
            self.assertTrue(first['within_noise_floor'])

    def test_missing_records_are_not_scored_as_wrong_answers(self):
        plan={'agents':[{},{}],'plan_sha256':'fixture'};items=[{'id':'x','answer':'42'}]
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'outcomes.jsonl';p.write_text('')
            result=rank.load_outcomes(p,plan,items)
            self.assertFalse(result['complete']);self.assertEqual(result['missing'],8)

    def test_failure_propagation_and_unknown_cost_are_retained(self):
        plan={'agents':[{},{}],'plan_sha256':'fixture'};items=[{'id':'x','answer':'42'}]
        rows=[]
        for key in rank.expected_keys(plan,items):
            status='ok'
            if key=='single/0/x':status='api_failure'
            if key.startswith('revision/0/'):status='blocked_initial_failure'
            rows.append(dict(task_id=key,plan_sha256='fixture',status=status,text='FINAL: 42'))
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'outcomes.jsonl';p.write_text(''.join(json.dumps(r)+'\n' for r in rows))
            result=rank.load_outcomes(p,plan,items)
            self.assertTrue(result['complete']);self.assertEqual(result['failure_rate'],5/8)
            self.assertEqual(result['statuses']['blocked_initial_failure'],4)
            self.assertEqual(result['unknown_cost_records'],4)
            np.testing.assert_array_equal(result['singles'],[[0,1]])

    def test_duplicate_records_are_rejected(self):
        plan={'agents':[{},{}],'plan_sha256':'fixture'};items=[{'id':'x','answer':'42'}]
        row=dict(task_id='single/0/x',plan_sha256='fixture',status='ok',text='FINAL: 42')
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'outcomes.jsonl';p.write_text((json.dumps(row)+'\n')*2)
            with self.assertRaisesRegex(ValueError,'duplicate'):rank.load_outcomes(p,plan,items)


if __name__=='__main__':unittest.main()
