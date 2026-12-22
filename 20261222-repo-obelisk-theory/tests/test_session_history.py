"""Synthetic history fixtures; software checks, not authority/adoption evidence."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import session_history as history


class HistoryTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.base = Path(self.tmp.name)
        self.src = self.base / 'sources'; self.src.mkdir()
        self.out = self.base / 'snapshot'

    def put(self, name, text):
        p = self.src / name; p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text, encoding='utf-8'); return p

    def log(self, rows, name='chat.jsonl'):
        return self.put(name, ''.join(json.dumps(r, ensure_ascii=False) + '\n' for r in rows))

    def message(self, ident, text, parent=None, role='user'):
        return dict(type='message', id=ident, parentId=parent,
                    message=dict(role=role, content=[dict(type='text', text=text)]))

    def scan(self, **kwargs):
        return history.scan(self.src, self.out, **kwargs)

    def test_visible_allowlist_unicode_chunks_and_empty(self):
        rows = [dict(type='session', id='chat-fixture'),
                dict(type='session_info', name='Fixture'),
                self.message('a', 'α🙂' * 500), self.message('b', '', 'a', 'assistant'),
                self.message('tool', 'FORBIDDEN_TOOL', 'b', 'toolResult'),
                dict(type='message', id='c', parentId='tool', message=dict(role='assistant', content=[
                    dict(type='thinking', thinking='FORBIDDEN_THINKING'),
                    dict(type='toolCall', arguments={'secret':'FORBIDDEN_ARGS'}),
                    dict(type='text', text='visible')])),
                dict(type='custom_message', id='d', parentId='c', display=True, content='generated'),
                dict(type='custom_message', display=False, content='FORBIDDEN_HIDDEN')]
        self.log(rows)
        m = self.scan(chunk_chars=256)
        self.assertEqual(m['totals']['visible_records'], 4)
        self.assertEqual(history.check(self.out)['errors'], [])
        self.assertTrue(all(c['chars'] <= 256 for c in m['chunks']))
        alltext = ''.join(p.read_text(encoding='utf-8') for p in (self.out/'packets').iterdir())
        self.assertNotIn('FORBIDDEN', alltext)
        self.assertEqual(m['records'][-1]['attribution'], 'generated/system')
        self.assertIn('unverified', m['records'][0]['attribution'])

    def test_malformed_duplicate_keys_and_live_tail(self):
        self.put('chat.jsonl', '{"type":"message","type":"session"}\n{bad}\n' +
                 json.dumps(self.message('a', 'retained')) + '\n{"type":')
        m = self.scan()
        self.assertEqual(m['totals']['malformed'], 3)
        self.assertEqual(m['totals']['visible_records'], 1)
        reasons = [e['reason'] for e in m['sources'][0]['exclusions']]
        self.assertIn('duplicate_json_key', reasons)
        self.assertIn('malformed_utf8_or_json_cutoff_tail', reasons)

    def test_branch_variants_context_edits_duplicate_ids(self):
        self.log([dict(type='session', id='s'), self.message('a', 'same', 's'),
                  self.message('b', 'same', 'a'), self.message('c', 'variant', 'a'),
                  dict(type='context_edit', id='edit', parentId='c', targetId='a', replacement=None),
                  self.message('dup', 'one', 'edit'), self.message('dup', 'two', 'edit')])
        m = self.scan()
        self.assertEqual(len(m['records']), 5)
        self.assertEqual(m['records'][1]['branch'], 'offbranch_or_unknown_historical')
        self.assertEqual(m['records'][-1]['branch'], 'duplicate_id_uncertain')
        self.assertEqual(len(m['duplicate_text_groups']), 1)

    def test_scope_nested_specialists_ledger_and_symlinks(self):
        self.log([self.message('a','main')])
        self.log([self.message('b','issue')], 'issue-xyz.jsonl')
        self.log([self.message('c','specialist')], 'specialists/project/agent/sessions/deep/path/chat.jsonl')
        self.put('specialists/project/_runs/r.json', json.dumps(dict(task='task',output='output',
            agentId='agent', sessionFile='ref.jsonl', sessionId='s', usage={'secret':'FORBIDDEN'},error='FORBIDDEN',outputTruncated=True)))
        self.put('_ledger.jsonl', '{"credential":"FORBIDDEN"}\n')
        self.put('unrelated/no.jsonl', 'FORBIDDEN')
        self.put('specialists/project/agent/other/no.jsonl', 'FORBIDDEN')
        (self.src/'link.jsonl').symlink_to(self.src/'chat.jsonl')
        (self.src/'specialists/project/agent/sessions/linked').symlink_to(self.src, target_is_directory=True)
        m = self.scan()
        self.assertEqual(m['totals']['sources'], 5)
        self.assertEqual(m['totals']['visible_records'], 5)
        run = next(s for s in m['sources'] if s['mode']=='run')
        self.assertEqual(run['session_file'], 'ref.jsonl')
        self.assertTrue(run['output_truncated'])
        self.assertEqual({s['kind'] for s in m['sources']}, {'main_chat_authorship_unverified','issue','run','specialist_session','excluded_usage_ledger'})

    def test_redactions_have_locator_count_not_secret(self):
        token = 'sk-' + 'x'*24
        # Fragments avoid a contiguous PEM marker in this canonical test file.
        key = '-----BEGIN ' + 'PRIVATE KEY-----\nTOPSECRET\n-----END PRIVATE KEY-----'
        self.log([self.message('a', token + '\n' + key + '\npassword=abcdefghi')])
        m = self.scan()
        self.assertEqual(m['totals']['redactions'], 3)
        text = ''.join(p.read_text(encoding='utf-8') for p in self.out.rglob('*') if p.is_file())
        for value in (token, 'TOPSECRET', 'abcdefghi'): self.assertNotIn(value, text)
        self.assertEqual(m['sources'][0]['exclusions'][0]['line'], 1)
        self.assertTrue(history.check(self.out)['ok'])

    def test_append_only_delta_missing_new_changed(self):
        self.log([self.message('a','first')]); self.log([], 'missing.jsonl')
        first = self.scan()
        original = (self.out/'manifest.json').read_bytes()
        with self.assertRaises(FileExistsError): self.scan()
        (self.src/'missing.jsonl').unlink()
        self.log([self.message('a','changed')]); self.log([], 'new.jsonl')
        drift = history.check(self.out, self.src)['drift']
        self.assertEqual(drift['changed'], ['chat.jsonl'])
        self.assertEqual(drift['missing'], ['missing.jsonl'])
        self.assertEqual(drift['new'], ['new.jsonl'])
        nxt = history.scan(self.src, self.base/'next', self.out/'manifest.json')
        self.assertEqual(nxt['delta'], drift)
        self.assertEqual((self.out/'manifest.json').read_bytes(), original)

    def test_tampering_detected(self):
        self.log([self.message('a','original')]); m=self.scan()
        p = self.out/m['chunks'][0]['path']
        obj=history.load(p); obj['text']='tampered'; p.write_text(json.dumps(obj), encoding='utf-8')
        self.assertFalse(history.check(self.out)['ok'])

    def test_source_prefix_audit_and_append_drift(self):
        p=self.log([self.message('a','first')]); self.scan()
        first = history.check(self.out, self.src)
        self.assertTrue(first['ok']); self.assertTrue(first['source_prefix_audited'])
        with p.open('a', encoding='utf-8') as f:
            f.write(json.dumps(self.message('b','later','a'))+'\n')
        result=history.check(self.out, self.src)
        self.assertTrue(result['ok']); self.assertEqual(result['drift']['changed'], ['chat.jsonl'])
        p.write_text(p.read_text(encoding='utf-8').replace('first','other'), encoding='utf-8')
        result=history.check(self.out, self.src)
        self.assertFalse(result['ok'])
        self.assertTrue(any('prefix changed' in e for e in result['errors']))

    def test_source_audit_catches_internally_consistent_omission(self):
        self.log([self.message('a','one'),self.message('b','two','a')]); m=self.scan()
        # Simulate broken instrumentation silently omitting one field, with coherent totals.
        dropped=m['records'].pop()
        m['chunks']=[c for c in m['chunks'] if c['path'] not in dropped['chunks']]
        m['sources'][0]['text_fields']-=1; m['sources'][0]['visible_records']-=1
        m['totals']['visible_records']-=1; m['totals']['packets']-=1
        (self.out/'manifest.json').write_text(json.dumps(m), encoding='utf-8')
        self.assertTrue(history.check(self.out)['ok'])
        self.assertFalse(history.check(self.out,self.src)['ok'])
        self.assertTrue(any('field omitted' in e for e in history.check(self.out,self.src)['errors']))

    def test_only_typed_message_text_and_custom_variants(self):
        self.log([dict(type='message',id='a',message=dict(role='user',content='UNTYPED')),
                  dict(type='custom_message',id='b',display=True,content=[
                      dict(type='text',text='shown'),dict(type='image',data='IMAGE_SECRET')])])
        m=self.scan()
        self.assertEqual(len(m['records']),1)
        self.assertEqual(m['records'][0]['field'],'custom-content-0')
        self.assertTrue(history.check(self.out,self.src)['ok'])

    def test_snapshot_path_traversal_and_symlinks_rejected(self):
        self.log([self.message('a','one')]); m=self.scan()
        original=m['records'][0]['chunks'][0]
        m['records'][0]['chunks']=['../outside.json']; m['chunks'][0]['path']='../outside.json'
        (self.out/'manifest.json').write_text(json.dumps(m), encoding='utf-8')
        with self.assertRaisesRegex(ValueError,'unsafe relative path'):
            history.check(self.out)
        m['records'][0]['chunks']=[original]; m['chunks'][0]['path']=original
        (self.out/'manifest.json').write_text(json.dumps(m), encoding='utf-8')
        target=self.out/original
        external=self.base/'outside.json'; external.write_bytes(target.read_bytes())
        target.unlink(); target.symlink_to(external)
        with self.assertRaisesRegex(ValueError,'symlink path rejected'):
            history.check(self.out)

    def test_source_root_output_mutation_rejected(self):
        self.log([])
        with self.assertRaisesRegex(ValueError,'outside read-only source'):
            history.scan(self.src,self.src/'new-output')
        self.assertFalse((self.src/'new-output').exists())

    def test_cli_scan_check_index_and_fail_loudly(self):
        self.log([self.message('a','cli')])
        def cli(*args):
            return subprocess.run([sys.executable, str(ROOT/'tools/session_history.py'), *map(str,args)], capture_output=True, text=True)
        self.assertEqual(cli('scan','--source-root',self.src,'--output',self.out).returncode,0)
        self.assertEqual(cli('check','--snapshot',self.out).returncode,0)
        target=self.base/'index.md'
        self.assertEqual(cli('render-index','--snapshot',self.out,'--output',target).returncode,0)
        self.assertEqual(target.read_bytes(), (self.out/'INDEX.md').read_bytes())
        self.assertNotEqual(cli('scan','--source-root',self.src,'--output',self.out).returncode,0)
        self.assertNotEqual(cli('render-index','--snapshot',self.out,'--output',target).returncode,0)

    def test_adversarial_unhashable_ids_and_types_do_not_crash(self):
        self.log([self.message('a', 'fine'),
                  dict(type='message', id='b', parentId=[], message=dict(role='assistant', content=[dict(type='text', text='listparent')])),
                  dict(type='message', id=['c'], parentId='a', message=dict(role='assistant', content=[dict(type='text', text='listid')])),
                  {'type': []}, {'type': {}},
                  dict(type='message', id='d', parentId={}, message=dict(role='user', content=[dict(type='text', text='dictparent')]))])
        m = self.scan()
        self.assertEqual(m['totals']['visible_records'], 4)
        self.assertEqual(m['sources'][0]['types'].get('unknown'), 2)
        reasons = [e['reason'] for e in m['sources'][0]['exclusions']]
        self.assertEqual(reasons.count('non_string_id_or_parent_excluded_from_ancestry'), 3)
        self.assertEqual(next(r for r in m['records'] if r['message_id'] == ['c'])['branch'],
                         'offbranch_or_unknown_historical')
        self.assertTrue(history.check(self.out)['ok'])

    def test_metadata_credential_boundary_variants(self):
        token = 'sk-' + 'Z' * 24
        self.log([dict(type='message', id='x', message=dict(role=token, content=[])),
                  dict(type='session_info', name='titled ' + token)])
        m = self.scan()
        blob = b''.join(p.read_bytes() for p in sorted(self.out.rglob('*')) if p.is_file())
        self.assertNotIn(token.encode(), blob)
        # Credential-shaped identifiers remain verbatim structural locators (documented limit).
        self.log([self.message(token, 'body')], 'ids.jsonl')
        m2 = history.scan(self.src, self.base / 'second')
        self.assertIn(token, (self.base / 'second' / 'manifest.json').read_text(encoding='utf-8'))
        self.assertTrue(any('structural locators' in v for v in m2['limits']))

    def test_output_inside_root_via_symlink_ancestor_rejected(self):
        # Regression: a symlinked output ancestor must not reach the read-only root.
        self.log([self.message('a', 'one')])
        (self.base / 'alias').symlink_to(self.src, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, 'outside read-only source'):
            history.scan(self.src, self.base / 'alias' / 'snapshot')
        self.assertFalse((self.src / 'snapshot').exists())
        self.assertEqual(sorted(p.name for p in self.src.iterdir()), ['chat.jsonl'])
        # Positive control: a legitimate output under a symlinked path outside the root.
        real = self.base / 'elsewhere'; (real / 'out').mkdir(parents=True)
        (self.base / 'outside').symlink_to(real, target_is_directory=True)
        m = history.scan(self.src, self.base / 'outside' / 'snapshot')
        self.assertEqual(m['totals']['visible_records'], 1)
        self.assertTrue((real / 'snapshot' / 'manifest.json').is_file())
        self.assertTrue(history.check(real / 'snapshot')['ok'])

    def test_non_string_session_id_excluded_and_failed_scan_retriable(self):
        # Regression: non-string session id is a counted exclusion, not a crash.
        self.log([dict(type='session', id=['x']), self.message('a', 'hi')])
        m = self.scan()
        self.assertEqual(m['totals']['visible_records'], 1)
        self.assertIsNone(m['sources'][0]['session_id'])
        reasons = [e['reason'] for e in m['sources'][0]['exclusions']]
        self.assertIn('non_string_session_id', reasons)
        self.assertEqual(m['sources'][0]['kind'], 'main_chat_authorship_unverified')
        self.assertTrue(history.check(self.out)['ok'])
        # Regression: a failed scan leaves no partial output that blocks a retry.
        self.log([self.message('b', 'retry')], 'retry.jsonl')
        broken = self.base / 'broken.json'; broken.write_text('{bad}', encoding='utf-8')
        target = self.base / 'retried'
        with self.assertRaises(ValueError):
            history.scan(self.src, target, broken)
        self.assertFalse(target.exists())
        retried = history.scan(self.src, target)
        self.assertEqual(retried['totals']['sources'], 2)
        self.assertTrue(history.check(target)['ok'])

    def test_unsupported_schema_version_rejected(self):
        # Regression: a manifest version this tool never wrote or read is refused, not checked.
        self.log([self.message('a', 'one')]); m = self.scan()
        p = self.out / 'manifest.json'
        for version in (99, '2', None, 2.5):
            m['schema_version'] = version
            p.write_text(json.dumps(m), encoding='utf-8')
            with self.assertRaises(ValueError) as caught:
                history.check(self.out)
            message = str(caught.exception)
            self.assertIn('unsupported manifest schema_version: ' + json.dumps(version), message)
            self.assertIn('supported: 1, 2', message)
        for version in (1, 2):
            m['schema_version'] = version
            p.write_text(json.dumps(m), encoding='utf-8')
            self.assertTrue(history.check(self.out)['ok'])

    def test_previous_manifest_other_root_rejected(self):
        # Regression: a --previous manifest recorded against another root must be refused.
        self.log([self.message('a', 'one')]); self.scan()
        prior = self.out / 'manifest.json'
        other = self.base / 'other-sources'; other.mkdir()
        (other / 'chat.jsonl').write_text(json.dumps(self.message('b', 'two')) + '\n', encoding='utf-8')
        target = self.base / 'cross'
        with self.assertRaises(ValueError) as caught:
            history.scan(other, target, prior)
        message = str(caught.exception)
        self.assertIn('previous manifest source root differs from source root', message)
        self.assertIn(str(self.src), message); self.assertIn(str(other), message)
        self.assertFalse(target.exists())
        # Positive control: the same root's own prior manifest is still accepted as a delta.
        with (self.src / 'chat.jsonl').open('a', encoding='utf-8') as f:
            f.write(json.dumps(self.message('c', 'later', 'a')) + '\n')
        nxt = history.scan(self.src, self.base / 'next', prior)
        self.assertEqual(nxt['delta']['changed'], ['chat.jsonl'])
        self.assertEqual({s['path']: s['change_class'] for s in nxt['sources']},
                         {'chat.jsonl': 'appended_prefix_preserved'})

    def test_symlink_ancestor_rejected(self):
        self.log([self.message('a', 'one')])
        (self.base / 'alias').symlink_to(self.base, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, 'symlink ancestor'):
            history.scan(self.base / 'alias' / 'sources', self.base / 'blocked')
        self.assertFalse((self.base / 'blocked').exists())
        (self.base / 'rootsymlink').symlink_to(self.src, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, 'must be a real directory'):
            history.scan(self.base / 'rootsymlink', self.base / 'blocked2')
        self.scan()
        (self.base / 'wrap').symlink_to(self.base, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, 'symlink ancestor'):
            history.check(self.base / 'wrap' / 'snapshot')
        with self.assertRaisesRegex(ValueError, 'symlink ancestor'):
            history.check(self.out, self.base / 'wrap' / 'sources')
        self.assertTrue(history.check(self.out, self.src)['ok'])

    def test_symlink_ancestor_suffix_replica_rejected(self):
        # OB-55 regression: ancestor link to a replica at <elsewhere>/<same lexical path>.
        self.log([self.message('a', 'one')])
        lex_parent = self.base / 'lnk'
        replica = Path(str(self.base / 'evil') + str(lex_parent.absolute()))
        (replica / 'sources').mkdir(parents=True)
        (replica / 'sources' / 'chat.jsonl').write_text(json.dumps(self.message('a', 'ESCAPED')) + '\n', encoding='utf-8')
        lex_parent.symlink_to(replica, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, 'symlink ancestor'):
            history.scan(lex_parent / 'sources', self.base / 'blocked')
        self.assertFalse((self.base / 'blocked').exists())
        self.scan()
        (replica / 'snapshot').mkdir()
        with self.assertRaisesRegex(ValueError, 'symlink ancestor'):
            history.check(lex_parent / 'snapshot')

    def test_active_closed_prefix_tail_and_pending_classification(self):
        p = self.log([self.message('a', 'first')])
        rid = self.scan()['records'][0]['record']
        src = self.src / 'chat.jsonl'

        r0 = history.check(self.out, self.src)
        self.assertTrue(r0['ok'])
        s0 = r0['reconciliation']['sources'][0]
        self.assertEqual(s0['classification'], 'closed')
        self.assertFalse(s0['pending_reconciliation'])
        self.assertEqual(s0['tail'], dict(bytes_unread=0, read=False,
            status='no bytes beyond the captured cutoff observed at rescan'))

        with src.open('a', encoding='utf-8') as f:
            f.write(json.dumps(self.message('b', 'later', 'a')) + '\n')
        r1 = history.check(self.out, self.src)
        self.assertTrue(r1['ok'])
        s1 = r1['reconciliation']['sources'][0]
        self.assertEqual(s1['classification'], 'active')
        self.assertTrue(s1['prefix_verified'])
        self.assertGreater(s1['tail']['bytes_unread'], 0)
        self.assertFalse(s1['tail']['read'])
        self.assertTrue(s1['pending_reconciliation'])
        self.assertEqual(r1['drift']['changed'], ['chat.jsonl'])
        v1 = r1['reconciliation']['visible_record_delta']
        self.assertTrue(v1['pending_reconciliation']); self.assertFalse(v1['adopted'])
        self.assertFalse(v1['new_records']['enumerated'])
        self.assertEqual(v1['changed_records'], []); self.assertEqual(v1['missing_records'], [])

        text = src.read_text(encoding='utf-8')
        src.write_text(text.replace('first', 'f1rst', 1), encoding='utf-8')
        r2 = history.check(self.out, self.src)
        self.assertFalse(r2['ok'])
        s2 = r2['reconciliation']['sources'][0]
        self.assertEqual(s2['classification'], 'changed_prior_bytes')
        self.assertFalse(s2['prefix_verified'])
        self.assertEqual(r2['reconciliation']['visible_record_delta']['changed_records'], [rid])

        src.unlink()
        r3 = history.check(self.out, self.src)
        self.assertFalse(r3['ok'])
        self.assertTrue(any('captured source missing' in e for e in r3['errors']))
        s3 = r3['reconciliation']['sources'][0]
        self.assertEqual(s3['classification'], 'missing')
        self.assertEqual(r3['reconciliation']['visible_record_delta']['missing_records'], [rid])

        self.log([self.message('a', 'first')])
        self.log([self.message('n', 'brand-new')], 'extra.jsonl')
        r4 = history.check(self.out, self.src)
        self.assertTrue(r4['ok'])
        s4 = r4['reconciliation']['sources'][0]
        self.assertEqual(s4['classification'], 'closed')
        new = r4['reconciliation']['new_sources']
        self.assertEqual([n['path'] for n in new], ['extra.jsonl'])
        self.assertTrue(new[0]['pending_reconciliation']); self.assertFalse(new[0]['adopted'])
        self.assertEqual(r4['drift']['new'], ['extra.jsonl'])

    def test_record_delta_pending_and_prior_snapshot_preserved(self):
        self.log([self.message('a', 'one'), self.message('b', 'two', 'a')])
        self.log([self.message('g', 'gone')], 'gone.jsonl')
        first = self.scan()
        self.assertEqual(first['schema_version'], 2)
        original = (self.out / 'manifest.json').read_bytes()
        prior_gone = next(r['record'] for r in first['records'] if r['source'] == 'gone.jsonl')
        prior_chat = sorted(r['record'] for r in first['records'] if r['source'] == 'chat.jsonl')

        (self.src / 'gone.jsonl').unlink()
        with (self.src / 'chat.jsonl').open('a', encoding='utf-8') as f:
            f.write(json.dumps(self.message('c', 'three', 'b')) + '\n')
        self.log([self.message('n', 'newrec')], 'new.jsonl')
        nxt = history.scan(self.src, self.base / 'snap2', self.out / 'manifest.json')

        self.assertEqual(nxt['delta']['missing'], ['gone.jsonl'])
        self.assertEqual(nxt['delta']['new'], ['new.jsonl'])
        self.assertEqual(nxt['delta']['changed'], ['chat.jsonl'])
        self.assertEqual(nxt['delta']['unchanged'], [])
        cls = {s['path']: s['change_class'] for s in nxt['sources']}
        self.assertEqual(cls, {'chat.jsonl': 'appended_prefix_preserved', 'new.jsonl': 'new_source'})
        rd = nxt['record_delta']
        self.assertTrue(rd['pending_reconciliation']); self.assertFalse(rd['adopted'])
        self.assertIn('append-only', rd['semantics'])
        self.assertEqual(rd['missing_sources_missing_records'],
                         [dict(source='gone.jsonl', records=[prior_gone])])
        cur_new = sorted(r['record'] for r in nxt['records'] if r['source'] == 'new.jsonl')
        self.assertEqual(rd['new_sources_new_records'], [dict(source='new.jsonl', records=cur_new)])
        cur_chat = sorted(r['record'] for r in nxt['records'] if r['source'] == 'chat.jsonl')
        self.assertEqual(rd['changed_sources_records_pending'],
                         [dict(source='chat.jsonl', change_class='appended_prefix_preserved',
                               prior_records=prior_chat, current_records=cur_chat)])
        self.assertEqual((self.out / 'manifest.json').read_bytes(), original)
        self.assertTrue(history.check(self.out)['ok'])

        # Changed-prior-bytes variant: mutation inside the prior prefix is never "appended".
        text = (self.src / 'chat.jsonl').read_text(encoding='utf-8')
        (self.src / 'chat.jsonl').write_text(text.replace('one', 'oNe', 1), encoding='utf-8')
        before2 = (self.base / 'snap2' / 'manifest.json').read_bytes()
        nxt3 = history.scan(self.src, self.base / 'snap3', self.base / 'snap2' / 'manifest.json')
        cls3 = {s['path']: s['change_class'] for s in nxt3['sources']}
        self.assertEqual(cls3['chat.jsonl'], 'changed_prior_bytes')
        self.assertEqual(cls3['new.jsonl'], 'unchanged')
        self.assertEqual(nxt3['delta']['changed'], ['chat.jsonl'])
        self.assertEqual((self.base / 'snap2' / 'manifest.json').read_bytes(), before2)


if __name__ == '__main__':
    unittest.main()
