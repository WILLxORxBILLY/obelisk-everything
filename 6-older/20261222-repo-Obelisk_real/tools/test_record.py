import unittest, tempfile, pathlib, sys, json, gzip
sys.path.insert(0, str(pathlib.Path(__file__).parent))

class StoreTests(unittest.TestCase):
    def test_store_roundtrip_dedup_and_tamper(self):
        from record import Store, verify
        with tempfile.TemporaryDirectory() as td:
            root=pathlib.Path(td); store=Store(root)
            a=store.add(b'Exact raw words.\n', 'test://one', 'fixture')
            b=store.add(b'Exact raw words.\n', 'test://two', 'fixture')
            self.assertEqual(a['sha256'], b['sha256'])
            self.assertEqual(gzip.decompress((root/a['object']).read_bytes()), b'Exact raw words.\n')
            self.assertEqual(verify(root)['entries'], 2)
            Store(root).add(b'Exact raw words.\n', 'test://one', 'fixture')
            self.assertEqual(verify(root)['entries'], 2)
            (root/a['object']).write_bytes(b'corrupt')
            with self.assertRaises(ValueError): verify(root)

    def test_library_text_is_preserved_as_context_not_assumed_external(self):
        from record import Store, entries
        from ingest import ingest_file
        with tempfile.TemporaryDirectory() as td:
            root=pathlib.Path(td);source=root/'library/sources/store/aa/founder.md'
            source.parent.mkdir(parents=True);source.write_text('Obelisk: my original statement.\n')
            ingest_file(Store(root),source)
            self.assertEqual(len(list(entries(root))),1)

    def test_changed_source_retains_both_editions(self):
        from record import Store, entries
        from ingest import ingest_file
        with tempfile.TemporaryDirectory() as td:
            root=pathlib.Path(td);source=root/'notes.md'
            source.write_text('Obelisk: original raw statement.\n')
            ingest_file(Store(root),source,True)
            source.write_text('Obelisk: corrected raw statement.\n')
            ingest_file(Store(root),source,True)
            self.assertEqual(len(list(entries(root))),2)

class PrivacyTests(unittest.TestCase):
    def test_research_fields_are_not_hidden_reasoning(self):
        from ingest import clean
        value={'analysis':'A human-authored scientific analysis.', 'system':'An observed system.', 'observations':[1,2]}
        self.assertEqual(clean(value),value)

    def test_visible_records_preserve_human_queue_and_drop_thinking(self):
        from ingest import visible_event
        e={'type':'assistant','uuid':'a','message':{'role':'assistant','content':[{'type':'thinking','thinking':'HIDDEN'},{'type':'text','text':'Visible exact.\n'}]}}
        result=visible_event(e)
        self.assertNotIn('HIDDEN', json.dumps(result))
        self.assertEqual(result['message']['content'][0]['text'],'Visible exact.\n')
        q={'type':'attachment','uuid':'b','attachment':{'type':'queued_command','origin':{'kind':'human'},'humanTurn':True,'prompt':'No, correct that.'}}
        self.assertEqual(visible_event(q)['attachment']['prompt'],'No, correct that.')
        self.assertIsNone(visible_event({'type':'response_item','payload':{'type':'reasoning','summary':[{'text':'hidden'}]}}))
        self.assertIsNone(visible_event({'type':'system','content':'PRIVATE INSTRUCTIONS'}))
        self.assertEqual(visible_event({'type':{'name':'schema'},'text':'data'})['text'],'data')

if __name__=='__main__': unittest.main()
