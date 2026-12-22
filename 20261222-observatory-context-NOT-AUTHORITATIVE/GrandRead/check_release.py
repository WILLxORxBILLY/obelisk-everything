"""Verify the locally authored edition without changing the original studies or documents."""
import json,hashlib,pathlib,sys,collections
P=pathlib.Path
def checksum(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def digest(p):return hashlib.sha256(p.encode()).hexdigest()[:8]
scope=P('delivery.json')
if sys.argv[1:]==['--record']:
 from verify import verify,data
 from page import pages
 reviews=json.loads(P('coverage.json').read_text())
 assert len(data)==len(reviews)==226 and sum(x['pages']for x in reviews)==1627
 assert all(not x['errors']and verify(x['id'])==x for x in reviews)
 h=json.loads(P('corpus.json').read_text())
 assert len(h)==178 and sum(len(r['rows'])for r in h.values())==32508
 assert len(json.loads(P('integration.json').read_text()))==6
 for k in ('weave','annex'):
  for q in [r for r in json.loads(P('integration.json').read_text())if r['input']==k]:
   assert q['codes']==[digest(p)for p in pages(k)]and q['result']==checksum(P(q['chapter']+'.md'))
   assert q['source']==checksum(P('history/'+k))
 assert json.loads(P('totals.json').read_text())['total']==[2893,39082]
 assert '785 missing []' in P('pass/final-test').read_text()
 files=[p for p in P('.').rglob('*')if p.is_file() and p!=scope and p.parts[0] not in {'tmp','__pycache__'}and '.DS_Store' not in p.parts and '__pycache__'not in p.parts]
 records={str(p):checksum(p)for p in sorted(files)}
 for ext in ('../Grand150/style.css','../Five-01a289a3/Foundations/lib/katex.min.css','../Five-01a289a3/Foundations/lib/katex.min.js','../Five-01a289a3/Foundations/lib/marked.umd.js'):
  records[ext]=checksum(P(ext))
 scope.write_text(json.dumps({'entry':'index.html','pdf':'output/pdf/Observatory.pdf','sources':'Register.md','reading':'coverage.json','integrations':'integration.json','native':'totals.json','sha256':records},indent=1))
m=json.loads(scope.read_text())['sha256']
bad=[f for f,h in m.items()if not P(f).is_file()or checksum(P(f))!=h]
print('Checked',len(m),'files; differences',bad[:12])
if bad:sys.exit(1)
