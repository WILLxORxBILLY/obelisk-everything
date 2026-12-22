from pathlib import Path
from datetime import datetime, timezone
import collections
import csv
import gzip
import hashlib
import json
import re

here = Path(__file__).resolve().parent
base = Path('/Volumes/Seagate/2026-11-03-192630.inprogress/Data/Users/founder/Developer/Obelisk_real')
chosen = {
    '20261012_211927_0b43bc': {144338: 'original Markdown link', 145026: 'dated seven-theme summary and generator', 147421: 'reported reread length', 148798: 'handoff completion'},
    '20261013_153554_7d76a6': {149705: 'completed reconciliation delivery', 149909: 'reported OPEN-ITEMS.md role and extent', 149938: 'repeated package delivery', 150689: 'later ready unmerged integration PR'},
    '20261013_153605_1ce8c3': {148856: 'alternate launch with no completion record in this object'},
}

with (here/'october-hermes-object-receipts.tsv').open('w') as f:
    writer = csv.writer(f, delimiter='\t')
    writer.writerow(('session','catalog_line','gzip_object','SHA256','verified_bytes','object_line','message_id','timestamp_utc','stored_role','active','compacted','relevance'))
    for catalog_n, line in enumerate((base/'catalog/hermes.jsonl').open(),1):
        rec=json.loads(line)
        src=rec.get('source','')
        session=src.partition('#session=')[2]
        if session not in chosen:
            continue
        obj=base/rec['object']
        raw=gzip.open(obj,'rb').read()
        assert hashlib.sha256(raw).hexdigest()==rec['sha256'] and len(raw)==rec['bytes']
        for row_n, row in enumerate(raw.splitlines(),1):
            x=json.loads(row)
            mid=x['id']
            if mid not in chosen[session]:
                continue
            if mid==144338:
                assert '/obelisk-philosophy-20261012/REMAINING-SCOPE.md' in x['content']
            if mid==145026:
                assert 'build_remaining_research_scope.py' in x['content']
                snap=x['content'].split('Scope script classified all **57** groups:',1)[1].split('These classifications',1)[0]
                vals=[int(v) for v in re.findall(r'\bI(\d{2})\b',snap)]
                assert sorted(vals)==list(range(1,58))
            if mid==147421:
                assert '13,138 characters' in x['content']
            if mid==149909:
                assert 'WROTE `OPEN-ITEMS.md` — `102` lines' in x['content']
            writer.writerow((session,catalog_n,obj,rec['sha256'],len(raw),row_n,mid,datetime.fromtimestamp(x['timestamp'],timezone.utc).isoformat(),x['role'],x.get('active'),x.get('compacted'),chosen[session][mid]))
            print(session,mid,row_n,chosen[session][mid])
coverage=Path.home()/'Documents/Archives/obelisk-provenance-transcripts/kant-20261012/reconciliation/COVERAGE.json'
p=coverage.read_bytes()
with (here/'october-open-items-anchor-receipts.tsv').open('w') as f:
    writer=csv.writer(f, delimiter='\t')
    writer.writerow(('coverage_source','coverage_SHA256','reference','occurrences'))
    counts=collections.Counter(re.findall(rb'OPEN-ITEMS\.md#[a-z0-9-]+',p))
    for hit,n in sorted(counts.items()):
        writer.writerow((coverage,hashlib.sha256(p).hexdigest(),hit.decode(),n))
