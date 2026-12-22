import unittest,tempfile,pathlib,sys,json,zipfile
sys.path.insert(0,str(pathlib.Path(__file__).parent))
from record import Store,verify
class PackTests(unittest.TestCase):
 def test_pack_restore_exact_and_tamper_fails(self):
  from packs import build,restore
  with tempfile.TemporaryDirectory() as td:
   base=pathlib.Path(td);source=base/'source';store=Store(source)
   a=store.add(b'Original raw words\n','fixture://one','fixture')
   store.add(b'Other words\n','fixture://two','fixture')
   manifest=build(source,base/'packs',limit=30)
   self.assertEqual(sum(x['objects'] for x in manifest['assets']),2)
   target=base/'target';target.mkdir();(target/'catalog').mkdir()
   (target/'catalog/sources.jsonl').write_bytes((source/'catalog/sources.jsonl').read_bytes())
   restore(target,base/'packs',manifest)
   self.assertEqual(verify(target)['entries'],2)
   asset=base/'packs'/manifest['assets'][0]['name'];asset.write_bytes(b'tampered')
   with self.assertRaises(ValueError):restore(base/'bad',base/'packs',manifest)
 def test_path_escape_rejected(self):
  from packs import restore,sha_file
  with tempfile.TemporaryDirectory() as td:
   base=pathlib.Path(td);z=base/'objects-0001.zip'
   with zipfile.ZipFile(z,'w') as out:out.writestr('../escape',b'bad')
   manifest={'assets':[{'name':z.name,'sha256':sha_file(z),'bytes':z.stat().st_size,'objects':1}]}
   with self.assertRaises(ValueError):restore(base/'target',base,manifest)
   self.assertFalse((base/'escape').exists())
if __name__=='__main__':unittest.main()
