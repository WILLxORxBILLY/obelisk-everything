"""Read-only validation of proof name bindings, packet, database and evidence metadata."""
from sources import *
from html.parser import HTMLParser
import urllib.parse as url
class Links(HTMLParser):
 def __init__(self):super().__init__();self.targets=[];self.ids=set()
 def handle_starttag(self,t,attrs):
  v=dict(attrs)
  if 'id'in v:assert v['id'] not in self.ids;self.ids.add(v['id'])
  if t=='a':self.targets.append(v['href'])
p=Links();p.feed((D/'index.html').read_text())
for a in p.targets:
 if a.startswith('#'):assert a[1:] in p.ids
 elif not a.startswith('codex:'):
  f=Path(url.unquote(url.urlparse(a).path))
  assert (D/f).exists(),a
print('HTML link targets',len(p.targets))
db=sqlite3.connect('file:'+str(D/'ledger.sqlite')+'?mode=ro&immutable=1',uri=True)
assert list(db.execute('pragma foreign_key_check'))==[] and db.execute('pragma integrity_check').fetchone()[0]=='ok'
assert [db.execute('select count(*) from '+k).fetchone()[0]for k in ('object','operand')]==get('ledger.json')['total']
def facts(oid):return json.loads(db.execute('select facts from object where id=?',[oid]).fetchone()[0])
def resolved(rec):
 assert sha((D/rec['path']).read_bytes())==rec['sha']
for k, in db.execute("select id from object where kind in ('artifact','edition source','signed source','basis evaluation')"):resolved(facts(k))
totals=collections.Counter()
for tag in ['Policies','Selector','FuturesCheck','Postcondition','Handoff','CasesCheck','Additional','ReturnCheck','GroupsCheck','CompiledCheck']:
 key='new native' if tag in ['Policies','Selector','FuturesCheck','Postcondition','Handoff'] else 'static'
 for field in ['source','log']:resolved(facts('proof.'+tag)[field])
 names=[s['declaration'] for j in get(tag+'.json')for s in j['claims']]
 lines=(D/(tag+'.log')).read_text().splitlines()
 assert lines==["'"+name+"' depends on axioms: [propext]"for name in names]
 assert len(set(names))==len(lines)
 totals[key+' programs']+=len(get(tag+'.json'));totals[key+' projections']+=len(lines)
print(dict(totals))
assert sum(v for k,v in totals.items() if k.endswith('projections'))==5211
assert not any('sorryAx'in f.read_text() or 'error:'in f.read_text() for f in D.glob('*.log'))
assert all('does not depend on any axioms'in l for l in (D/'Conservation.log').read_text().splitlines())
for n,h in get('Task85.json')['privateFiles'].items():assert sha((D/n).read_bytes())==h
assert len(set(re.findall(r'\bO(?:F|\d+)\.\d+',Path('Decisions.md').read_text())))==33
assert len(list(csv.DictReader((R/'Residuals.tsv').open(),delimiter='\t')))==99
assert (D/'qa.log').read_text().endswith('PASS\n')
print('passed')
