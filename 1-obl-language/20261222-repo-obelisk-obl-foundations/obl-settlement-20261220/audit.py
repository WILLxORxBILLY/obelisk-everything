"""Re-check study joins and the byte identity of fresh policy runs. No archived runs."""
from pathlib import Path
import json,hashlib,subprocess,sqlite3
D=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads((D/p).read_bytes())
old=read('bridge/links.json')
check=read('bridge/checked.json')
for x,h in check['files'].items():assert sha(D/'bridge'/x)==h
for x in [check['lib']]+check['banks']:assert sha(D/'bridge'/(x['module']+'.lean'))==x['file_hash']
for p in old['programs']:assert sha(D.parent/'house-29203/network/meaning'/p['path'])==p['digest']
for f,h in read('inquiry/freeze.json').items():assert sha(D/'inquiry'/f)==h
source=read('inquiry/run.json')
exe=D.parent/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
assert sha(exe)==old['engine']==source['binary']
lean=(D/'inquiry/Policies.log').read_text().splitlines()
assert len(lean)==len(source['programs'])==57
receiver=read('inquiry/receiver.json')
exact=0
for p,record in zip(source['programs'],lean):
 i=p['task'];file=D/'inquiry/native'/('task%02d.obl'%i)
 assert sha(file)==p['sha256'] and p['declaration']=='S'+sha(file)+'.j0'
 assert record=="'"+p['declaration']+"' depends on axioms: [propext]"
 raw=subprocess.check_output([str(exe),'run',str(file)])
 assert hashlib.sha256(raw).hexdigest()==p['rawRun']
 r=json.loads(raw)['payload']['result']
 assert r['all_satisfied']
 err=r['values']['errorBit']
 assert not any(err[:8]) and len(err)==64
 assert 56-sum(err[8:])==receiver['rows'][i]['held_out']['correct']
 exact+=64-sum(err)
assert exact==2880
g=sqlite3.connect((D/'graph.sqlite').as_uri()+'?mode=ro&immutable=1',uri=True)
assert g.execute('pragma integrity_check').fetchone()==('ok',) and not g.execute('pragma foreign_key_check').fetchall()
for k,v in read('graph.json')['objects'].items():assert g.execute('select count(*) from object where kind=?',(k,)).fetchone()==(v,)
assert sum(len(p['judgments']) for p in old['programs'])==3936
summary=dict(programs=len(old['programs']),historical_judgments=3936,unchanged_lean_banks=len(check['banks']),new_native_full_response_identical=len(lean),new_policy_rows=64*len(lean),correct=exact,all_task_level_counts_agree=True,sqlite='ok',machine='local same executable same host same absolute input paths')
print(summary)
(D/'audit.json').write_text(json.dumps(summary,indent=1)+'\n')

