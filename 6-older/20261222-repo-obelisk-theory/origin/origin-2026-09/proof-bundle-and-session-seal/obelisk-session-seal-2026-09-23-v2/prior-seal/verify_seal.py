"""Offline integrity/accounting verification for this sealed session packet."""
from pathlib import Path
import argparse,hashlib,json,re,sqlite3

def digest(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    parser=argparse.ArgumentParser(); parser.add_argument('--source-db'); args=parser.parse_args()
    root=Path(__file__).resolve().parent
    manifest=json.loads((root/'MANIFEST.json').read_text())
    entries=manifest['files']; paths=[x['path'] for x in entries]
    assert len(paths)==len(set(paths))
    for x in entries:
        p=root/x['path']; assert p.resolve().is_relative_to(root.resolve()) and p.is_file()
        assert p.stat().st_size==x['bytes'] and digest(p)==x['sha256'],x['path']
    actual={p.relative_to(root).as_posix() for p in root.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    assert actual-set(paths)<=set(manifest['excluded']),actual-set(paths)
    boundary=json.loads((root/'SOURCE-BOUNDARY.json').read_text())
    rows=[json.loads(x) for x in (root/'sources/all-visible-rows.jsonl').read_text().splitlines()]
    events=json.loads((root/'sources/events.json').read_text()); byid={x['id']:x for x in rows}
    assert len(rows)==len(byid)==boundary['counts']['source_rows']
    represented=[]
    for event in events:
        represented.extend(event['source_ids'])
        originals=[byid[i] for i in event['source_ids']]
        for x in originals:
            assert (x['role'],x['content'],x['timestamp'])==(event['role'],event['content'],event['timestamp'])
        assert len({x['tool_payload_sha256'] for x in originals})==1
    assert len(represented)==len(set(represented))==len(rows)
    assert set(represented)==set(byid) and len(events)==boundary['counts']['distinct_events']
    assert max(byid)==boundary['cutoff_row']
    assert boundary['cutoff_message'] in byid[boundary['cutoff_row']]['content']
    assert all(x['role'] in ('user','assistant') for x in rows)
    protected={'reasoning','reasoning_content','reasoning_details','codex_reasoning_items','codex_message_items','tool_calls','api_content'}
    assert not any(protected & set(x) for x in rows)
    session_ids={x['message_id'] for x in events if x['kind']=='founder_message'}
    source=json.loads((root/'audit/source-baseline.json').read_text())
    expected=set(source['founder_message_ids']); assert len(expected)==22
    assert expected<=session_ids
    coverage=json.loads((root/'audit/source-coverage.json').read_text())
    assert {x['source_message'] for x in coverage['entries']}==expected
    review_ids=[]
    for name in ['source-review','math-review','cross-review']:
        f=json.loads((root/'audit'/name/'findings.json').read_text())
        review_ids.extend((name,x['id']) for x in f['findings'])
    dispositions=json.loads((root/'audit/review-dispositions.json').read_text())
    assert len(review_ids)==len(set(review_ids))==36
    assert {(x['review'],x['finding']) for x in dispositions['entries']}==set(review_ids)
    for x in json.loads((root/'COPY-MAP.json').read_text()):
        assert digest(root/x['copy'])==x['copy_sha256']
        if x['identical']: assert x['source_sha256']==x['copy_sha256']
    for x in source['baseline_files']:
        assert digest(root/'baseline'/x['path'])==x['sha256']
    for name in ['HANDOFF.md','DETERMINED-AND-OPEN.md','NEXT-SESSION.txt','audit/DIALOGUE.md','audit/UPDATE-ASSESSMENT.md','audit/REVIEW-ADJUDICATION.md']:
        assert (root/name).is_file()
    for mid in re.findall(r'(?<!\d)\d{19}(?!\d)',(root/'DETERMINED-AND-OPEN.md').read_text()):
        assert mid in expected,('Unknown focused source anchor',mid)
    source_checked=None
    if args.source_db:
        c=sqlite3.connect(Path(args.source_db).resolve().as_uri()+'?mode=ro',uri=True); c.execute('PRAGMA query_only=ON'); c.execute('BEGIN')
        for row in rows:
            live=c.execute('SELECT role,content,timestamp FROM messages WHERE id=? AND session_id=?',(row['id'],row['session_id'])).fetchone()
            assert live and live[0]==row['role'] and live[2]==row['timestamp']
            assert hashlib.sha256(live[1].encode()).hexdigest()==row['source_content_sha256']
            if not row['content_redacted']: assert live[1]==row['content']
        count=c.execute("SELECT COUNT(*) FROM messages WHERE session_id=? AND id<=? AND role IN ('user','assistant') AND content IS NOT NULL AND content!=''",(boundary['source_session'],boundary['cutoff_row'])).fetchone()[0]
        assert count==len(rows)
        c.rollback(); c.close(); source_checked=count
    result={'status':'PASS_SEALED_SESSION','manifest_files':len(entries),'retained_visible_rows':len(rows),'distinct_events':len(events),'focused_founder_messages':len(expected),'review_findings':len(review_ids),'bound_baseline_files':len(source['baseline_files']),'source_rows_matched_read_only_store':source_checked,'scope':'Integrity, complete retained-visible-row accounting through cutoff, audit/source mapping and selected-baseline preservation; not whole-theory proof or implementation completion.'}
    print(json.dumps(result,indent=2))
if __name__=='__main__': main()
