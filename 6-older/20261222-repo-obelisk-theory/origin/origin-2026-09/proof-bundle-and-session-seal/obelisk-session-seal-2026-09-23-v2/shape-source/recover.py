from pathlib import Path
import sqlite3,json,hashlib,datetime,shutil,subprocess
R=Path('/Users/founder/.hermes/tmp/obelisk-shape-handoff'); R.mkdir(parents=True,exist_ok=True)
p=Path('/Users/founder/.hermes/profiles/ideate/state.db')
c=sqlite3.connect(p.as_uri()+'?mode=ro',uri=True); c.row_factory=sqlite3.Row; c.execute('PRAGMA query_only=ON'); c.execute('BEGIN')
sid='20260923_094541_356f0fbe'
fields='id,session_id,role,content,timestamp,platform_message_id,active,compacted,_compressed_summary'
rows=[dict(x) for x in c.execute(f"SELECT {fields} FROM messages WHERE session_id=? AND role IN ('user','assistant') AND content IS NOT NULL AND content!='' ORDER BY id",(sid,))]
c.rollback();c.close()
for x in rows: x['content_sha256']=hashlib.sha256(x['content'].encode()).hexdigest()
(R/'visible-rows.jsonl').write_text(''.join(json.dumps(x,ensure_ascii=False)+'\n' for x in rows))
(R/'DIALOGUE.md').write_text('# Scaffolding shape — original visible source\n\n'+''.join(f"## Row {x['id']} — {x['role']} — {datetime.datetime.fromtimestamp(x['timestamp'],datetime.timezone.utc).isoformat()}\n\n{x['content']}\n\n" for x in rows))
src=Path('/Users/founder/Developer/canonicle-oversight/ideate/2026-09-23-scaffolding-shape.md');shutil.copyfile(src,R/'IDEATE-SEAL.md')
metadata={'profile':'ideate','session_id':sid,'source_db':str(p),'query':'all nonempty visible user/assistant content, including inactive/compacted rows; no reasoning/tool payloads/system/developer content','cutoff_row':max(x['id'] for x in rows),'row_count':len(rows),'founder_rows':[x['id'] for x in rows if x['role']=='user'],'synthesis_path':str(src),'synthesis_sha256':hashlib.sha256(src.read_bytes()).hexdigest(),'source_rows_sha256':hashlib.sha256((R/'visible-rows.jsonl').read_bytes()).hexdigest(),'retrieved_at':datetime.datetime.now(datetime.timezone.utc).isoformat()}
(R/'SOURCE-BOUNDARY.json').write_text(json.dumps(metadata,indent=2)+'\n')
print(json.dumps(metadata,indent=2));print([(x['id'],x['role'],len(x['content'])) for x in rows])
