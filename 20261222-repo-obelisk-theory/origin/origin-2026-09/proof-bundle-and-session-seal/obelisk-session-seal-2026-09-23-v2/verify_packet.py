"""Verify the versioned continuation packet and unchanged prior seal."""
from pathlib import Path
import argparse,hashlib,json,sqlite3,subprocess,sys

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--source-db');a=ap.parse_args()
    R=Path(__file__).resolve().parent
    m=json.loads((R/'MANIFEST.json').read_text());entries=m['files'];paths={x['path'] for x in entries}
    assert len(paths)==len(entries)
    for x in entries:
        p=R/x['path'];assert p.resolve().is_relative_to(R) and p.is_file()
        assert sha(p)==x['sha256'] and p.stat().st_size==x['bytes'],x['path']
    actual={p.relative_to(R).as_posix() for p in R.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    assert actual-paths=={'MANIFEST.json'} or actual-paths=={'MANIFEST.json','VERIFY-RESULT.json'}
    prov=json.loads((R/'PROVENANCE.json').read_text())
    saved={p.relative_to(R/'prior-seal').as_posix():sha(p) for p in (R/'prior-seal').rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    assert saved==prov['prior_files']
    p=subprocess.run([sys.executable,'-B',str(R/'prior-seal/verify_seal.py')],capture_output=True,text=True)
    assert p.returncode==0,p.stderr; prior=json.loads(p.stdout)
    rows=[json.loads(x) for x in (R/'shape-source/visible-rows.jsonl').read_text().splitlines()]
    boundary=json.loads((R/'shape-source/SOURCE-BOUNDARY.json').read_text()); byid={x['id']:x for x in rows}
    assert len(rows)==len(byid)==boundary['row_count'] and max(byid)==boundary['cutoff_row']
    assert all(x['role'] in ('user','assistant') and x['session_id']==boundary['session_id'] for x in rows)
    assert sha(R/'shape-source/visible-rows.jsonl')==boundary['source_rows_sha256']
    assert sha(R/'shape-source/IDEATE-SEAL.md')==boundary['synthesis_sha256']
    assert all(hashlib.sha256(x['content'].encode()).hexdigest()==x['content_sha256'] for x in rows)
    cov=json.loads((R/'SOURCE-COVERAGE.json').read_text());expected={x['id'] for x in rows if x['role']=='user'}
    assert expected==set(boundary['founder_rows'])=={x['row'] for x in cov['entries']} and len(expected)==cov['founder_turns']
    for x in cov['entries']: assert (x['verbatim'],x['content_sha256'])==(byid[x['row']]['content'],byid[x['row']]['content_sha256'])
    assert cov['assistant_context_for_final_assent'] in byid
    original=json.loads((R/'prior-seal/audit/review-dispositions.json').read_text())['entries']
    delta=json.loads((R/'review-delta.json').read_text()); assert delta['finding_count']==len(delta['entries'])==len(original)
    assert {(x['review'],x['finding']) for x in delta['entries']}=={(x['review'],x['finding']) for x in original}
    assert all(x['current_source_delta'] for x in delta['entries'])
    for name in ['HANDOFF.md','DETERMINED-AND-OPEN.md','AUDIT-DELTA.md','NEXT-SESSION.txt','ENTRYPOINT.md']:
        t=(R/name).read_text(); assert '[truncated]' not in t
    assert 'balance and alignment' in (R/'DETERMINED-AND-OPEN.md').read_text()
    assert '4641' in (R/'AUDIT-DELTA.md').read_text()
    checked=None
    if a.source_db:
        c=sqlite3.connect(Path(a.source_db).resolve().as_uri()+'?mode=ro',uri=True);c.row_factory=sqlite3.Row;c.execute('PRAGMA query_only=ON');c.execute('BEGIN')
        keys=['id','session_id','role','content','timestamp','platform_message_id','active','compacted','_compressed_summary']
        live=[dict(x) for x in c.execute("SELECT "+','.join(keys)+" FROM messages WHERE session_id=? AND role IN ('user','assistant') AND content IS NOT NULL AND content!='' ORDER BY id",(boundary['session_id'],))]
        assert live==[{k:x[k] for k in keys} for x in rows], 'Source changed or differs; re-reconcile before sealing'
        c.rollback();c.close();checked=len(live)
    print(json.dumps({'status':'PASS_CONTINUATION_V2','manifest_files':len(entries),'original_seal_files_unchanged':len(saved),'shape_visible_rows':len(rows),'shape_founder_turns':len(expected),'prior_review_findings_reconciled':len(original),'source_rows_checked_read_only':checked,'prior_seal_verification':prior,'scope':'Integrity, source fidelity/accounting and operator-continuity update; not canonical incorporation or a new theory/proof/empirical acceptance.'},indent=2))
if __name__=='__main__':main()
