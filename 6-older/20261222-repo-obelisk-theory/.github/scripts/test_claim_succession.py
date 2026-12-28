import unittest
from claims_register import Approvals, apply_rulings

class SuccessionTests(unittest.TestCase):
    def test_retired_ruling_is_retained_when_later_approved_successor_exists(self):
        approvals=Approvals({'old':{'order':1,'rules_on':{'id':'CL-001','ruling':'approve'},'verbatim':'yes','date':'old','source':{}},'new':{'order':2,'verbatim':'clarify','date':'new','source':{}}})
        rows=[{'id':'CL-001','status':'retired','statement':'old','successor_id':'CL-002','successor_approval':'new'}, {'id':'CL-002','status':'approved','statement':'new','approval':{'key':'new'}}]
        errors=[]; apply_rulings(rows,approvals,errors)
        self.assertEqual(errors,[])
        self.assertEqual(rows[0]['status'],'retired')
        self.assertEqual(rows[1]['statement'],'new')
    def test_unknown_or_unapproved_successor_still_fails(self):
        a=Approvals({'old':{'order':1,'rules_on':{'id':'CL-001','ruling':'approve'}}})
        for successor in ['CL-404',None]:
            errors=[];apply_rulings([{'id':'CL-001','status':'retired','successor_id':successor}],a,errors)
            self.assertTrue(errors)
