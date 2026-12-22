import importlib.util
import pathlib
import sys
import unittest
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/'scripts'))
import audit_exports as audit
class DispositionTests(unittest.TestCase):
    def test_only_declared_empty_configuration_is_exempt(self):
        self.assertTrue(hasattr(audit,'disposition'),'legacy checker exceptions need a narrow explicit disposition')
        missing={'check':'EXPR','status':'FAIL','message':'no expression objects (names expressions_N)'}
        self.assertEqual(audit.disposition(missing,True),'expected_empty_configuration')
        self.assertEqual(audit.disposition(missing,False),'failure')
        self.assertEqual(audit.disposition({**missing,'check':'CONE'},True),'failure')
        self.assertEqual(audit.disposition({**missing,'message':'positions lost'},True),'failure')
if __name__=='__main__':unittest.main()
