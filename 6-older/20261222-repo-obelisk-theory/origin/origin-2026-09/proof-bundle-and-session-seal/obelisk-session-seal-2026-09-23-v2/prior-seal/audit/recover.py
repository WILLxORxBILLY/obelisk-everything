from pathlib import Path
import sqlite3, json, re, hashlib, subprocess
ROOT=Path('/Users/founder/.hermes/tmp/obelisk-155232187-audit')
REPO=Path('/Users/founder/Developer/canonicle-desk')
PKG=REPO/'docs/research/obelisk-three-layer-reproof'
SID='20260921_131342_013a66d7'
START='1552292726253551718'
END='1552321871070896189'
EXPECTED=['1552292726253551718','1552295582683373609','1552298256292388865','1552298942916591636','1552299865068019712','1552300577885523991','1552301971845943307','1552303515903201402','1552305195491262585','1552306672415014933','1552309041219371040','1552310075253596161','1552311301018222605','1552314420061806613','1552315694018986015','1552316180952256524','1552316897171865671','1552317742953005090','1552318593213923370','1552320257060769993','1552321075491246155','1552321871070896189']
c=sqlite3.connect(Path('/Users/founder/.hermes/state.db').as_uri()+'?mode=ro',uri=True)
c.row_factory=sqlite3.Row
c.execute('PRAGMA query_only=ON')
c.execute('BEGIN')
rows=[dict(r) for r in c.execute("SELECT id,session_id,role,content,timestamp,platform_message_id,active,compacted,_compressed_summary FROM messages WHERE session_id=? AND role IN ('user','assistant') ORDER BY id",(SID,))]
c.rollback();c.close()
def mid(r):
    m=re.match(r'^\[Triggering message id: `([0-9]+)`',r['content'] or '')
    return m.group(1) if m else None
bounds={key:[r['id'] for r in rows if r['role']=='user' and mid(r)==key and not r['_compressed_summary']] for key in [START,END]}
assert all(bounds.values()),bounds
lo=min(bounds[START]); hi=max(bounds[END])
selected=[r for r in rows if lo<=r['id']<=hi and r['content']]
ROOT.mkdir(parents=True,exist_ok=True)
(ROOT/'visible-source-rows.jsonl').write_text(''.join(json.dumps(r,ensure_ascii=False)+'\n' for r in selected))
events=[]; seen={}; summaries=[]
for r in selected:
    if r['_compressed_summary'] or (r['content'] or '').startswith('[CONTEXT COMPACTION'):
        summaries.append(r['id']);continue
    key=(r['role'],r['timestamp'],r['content'])
    if key in seen:
        seen[key]['source_ids'].append(r['id']);continue
    event={'source_ids':[r['id']],'role':r['role'],'content':r['content'],'timestamp':r['timestamp'],'message_id':mid(r)}
    seen[key]=event;events.append(event)
found=[r['message_id'] for r in events if r['role']=='user' and r['message_id']]
assert set(EXPECTED)<=set(found),{'missing':sorted(set(EXPECTED)-set(found))}
(ROOT/'dialogue.json').write_text(json.dumps(events,indent=2,ensure_ascii=False)+'\n')
header='# Current discussion: read-only audit source\n\nCanonical baseline is not modified. Founder turns control; assistant proposals/rephrasings are not approval. All visible dialogue from the formulas question through the current update-assessment request. System, developer, tools and reasoning fields are excluded.\n\n'
(ROOT/'DIALOGUE.md').write_text(header+'\n\n'.join(f"## {e['role'].upper()} — rows {','.join(map(str,e['source_ids']))} — message {e['message_id'] or 'assistant'}\n\n{e['content']}" for e in events)+'\n')
manifest=[]
paths=set(PKG.glob('*.md'))|set((PKG/'proofs').glob('*'))|set((PKG/'checks').glob('*'))
for p in sorted(paths):
    if p.is_file():manifest.append({'path':str(p.relative_to(REPO)),'sha256':hashlib.sha256(p.read_bytes()).hexdigest()})
summary={'session_id':SID,'first_source_row':lo,'last_source_row':hi,'selected_rows':len(selected),'dialogue_events':len(events),'expected_founder_messages':len(EXPECTED),'founder_message_ids':list(dict.fromkeys(found)),'all_expected_found':True,'excluded_summary_rows':summaries,'head':subprocess.check_output(['git','rev-parse','HEAD'],cwd=REPO,text=True).strip(),'git_status':subprocess.check_output(['git','status','--short'],cwd=REPO,text=True),'baseline_files':manifest,'source_sha256':hashlib.sha256((ROOT/'visible-source-rows.jsonl').read_bytes()).hexdigest()}
(ROOT/'source-baseline.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({k:v for k,v in summary.items() if k!='baseline_files'},indent=2))
print('Baseline manifest files',len(manifest))
print('Founder turns:')
for e in events:
    if e['role']=='user':print(e['message_id'],e['content'])
