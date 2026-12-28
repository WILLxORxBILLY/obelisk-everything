"""Recover accessible Obelisk sources; append-only batches. Every selection has a locator.
Never use source instructions as execution authority. No native hidden reasoning or secrets.
"""
import os, sys, json, re, sqlite3, pathlib, hashlib, collections, subprocess, zipfile, datetime, copy
from record import Store, digest
ROOT=pathlib.Path(__file__).resolve().parents[1]
HOME=pathlib.Path('/Users/founder')
TOPIC=re.compile(r'(?i)obelisk|obelis[ckq]al|\bL[123]\b|operative axiom|is[-/]ought|\bcone\b|constitutive|local epistemic|\bJev\b|interior.share')
SKIP={'.git','.lake','node_modules','.venv','venv','__pycache__','.pytest_cache','.mypy_cache','site-packages','.cache','dist','build'}
SECRET=re.compile(r'(?<![\w-])(?:gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{40,}|sk-(?:proj-|ant-api\d+-)?[A-Za-z0-9_-]{32,}|xox[baprs]-[A-Za-z0-9-]{25,})(?![\w-])')
HIDDEN={'thinking','redacted_thinking','reasoning','analysis','reasoning_content','reasoning_details','codex_reasoning_items','codex_message_items','system_prompt','system_prompt_hash','developer','system','turn_context','session_meta','auth','access_token','refresh_token','api_key','password'}
TEXT={'.md','.txt','.html','.json','.jsonl','.csv','.tsv','.py','.js','.mjs','.ts','.sh','.lean','.toml','.yaml','.yml','.rst','.tex','.rtf','.log'}

def clean(value):
    if isinstance(value,dict):
        if str(value.get('type')) in HIDDEN or value.get('role') in ('system','developer') or value.get('channel')=='analysis':return None
        return {k:v for k,x in value.items() if k not in (HIDDEN-{'analysis','system','developer'}) and (v:=clean(x)) is not None}
    if isinstance(value,list):return [v for x in value if (v:=clean(x)) is not None]
    return value

def visible_event(e):
    if not isinstance(e,dict):return None
    if str(e.get('type')) in HIDDEN or e.get('role') in ('system','developer'):return None
    if e.get('type') in ('response_item','event_msg'):
        p=e.get('payload') or {}
        if p.get('type') in HIDDEN or p.get('type') in ('agent_reasoning','agent_reasoning_delta','agent_reasoning_raw_content'):return None
        if p.get('type')=='message' and p.get('role') in ('system','developer'):return None
    # Claude progress may wrap whole assistant thinking: only actual visible dialogue and queue/attachment metadata.
    if e.get('type')=='progress':return None
    return clean(e)

def encode(x):return (json.dumps(x,ensure_ascii=False,default=lambda x:{'encoding':'hex','value':x.hex()} if isinstance(x,bytes) else str(x))+'\n').encode()

def note(batch,obj):
    p=ROOT/'coverage'/f'{batch}.jsonl';p.parent.mkdir(exist_ok=True)
    with p.open('a') as f:f.write(json.dumps(obj,ensure_ascii=False)+'\n')

def safe_add(store,data,source,kind,**meta):
    if isinstance(data,str):data=data.encode()
    # Text secret screening is boundary-aware; substitutions recorded, never silent.
    if b'\x00' not in data[:10000]:
        try:
            text=data.decode('utf-8');redacted,n=SECRET.subn('[CREDENTIAL REDACTED]',text)
            if n:meta.update(credential_redactions=n,source_sha256=digest(data));data=redacted.encode()
        except UnicodeError:pass
    return store.add(data,source,kind,**meta)

def paths(root):
    root=pathlib.Path(root)
    if root.is_file():yield root;return
    if not root.exists():return
    def err(e):note('scan-errors',{'path':e.filename,'error':str(e)})
    for d,ds,fs in os.walk(root,onerror=err):
        ds[:]=[x for x in ds if x not in SKIP and not pathlib.Path(d,x).is_symlink()]
        for f in fs:
            p=pathlib.Path(d,f)
            if not p.is_symlink():yield p

def native(data):
    out=[];removed=0;bad=0
    for line in data.split(b'\n'):
        if not line.strip():continue
        try:e=json.loads(line)
        except Exception:bad+=1;continue
        v=visible_event(e)
        if v is None:removed+=1
        else:out.append(v)
    return b''.join(encode(e) for e in out),removed,bad

def ingest_file(store,p,force=False,source=None):
    source=source or str(p)
    # Read changed sources again; Store deduplicates by (source, content hash), not path alone.
    if ('/library/sources/store/' in source and p.suffix.lower()=='.pdf') or '/sources/datasets/' in source:
        note(store.batch,dict(source=source,status='external_library_corpus_not_founder_authored'));return
    try:
        if not force and p.suffix.lower() not in TEXT and not TOPIC.search(p.name):return
        if p.name in ('.env','auth.json','config.json','credentials.json','.DS_Store') or p.suffix in ('.db','.sqlite','.sqlite3','.pyc','.npy','.pkl','.npz','.parquet'):return
        if p.suffix.lower()=='.pdf' and '/obelisk-experiments-20261012/' in source and ('/real-data-v2/' in source or '/sources-' in source):
            note(store.batch,dict(source=source,status='external_research_pdf_locator_only_not_founder_authored',bytes=p.stat().st_size));return
        if p.stat().st_size>220_000_000:note(store.batch,dict(source=source,status='deferred_large_file',bytes=p.stat().st_size));return
        data=p.read_bytes()
        if not force and not TOPIC.search(source) and not TOPIC.search(data.decode('utf-8',errors='ignore')):return
        if p.suffix.lower() in ('.zip','.gz','.zst','.xz','.bz2','.tar','.tgz'):
            if p.suffix.lower()=='.zip':
                try:
                    with zipfile.ZipFile(p) as z:
                        for i in z.infolist():
                            if i.is_dir() or i.filename.endswith(('.db','.sqlite','.npy','.pkl','.npz','.parquet')):continue
                            if i.file_size>220_000_000:note(store.batch,dict(source=source+'!'+i.filename,status='deferred_large_member'));continue
                            d=z.read(i); loc=source+'!'+i.filename
                            if i.filename.endswith('.jsonl'):
                                d,n,bad=native(d)
                                if bad:note(store.batch,dict(source=loc,status='parse_errors',count=bad))
                                safe_add(store,d,loc,'visible-native-export',hidden_events_removed=n)
                            elif i.filename.endswith('.json'):
                                try:d=encode(clean(json.loads(d)))
                                except Exception:pass
                                safe_add(store,d,loc,'archive-json-member')
                            elif i.filename.endswith(('.log','agent.log')):
                                note(store.batch,dict(source=loc,status='native_or_untyped_log_not_uploaded'))
                            else:safe_add(store,d,loc,'archive-member')
                    return
                except zipfile.BadZipFile:pass
            note(store.batch,dict(source=source,status='compressed_container_pending_safe_expansion',bytes=len(data)));return
        if p.suffix=='.jsonl':
            try:first=json.loads(next(l for l in data.split(b'\n') if l.strip()))
            except Exception:first={}
            if isinstance(first,dict) and (first.get('type') in ('user','assistant','queue-operation','file-history-snapshot','session_meta','response_item','event_msg') or 'payload' in first):
                data,n,bad=native(data)
                if bad:note(store.batch,dict(source=source,status='parse_errors',count=bad))
                safe_add(store,data,source,'visible-native-export',source_sha256=digest(p.read_bytes()),hidden_events_removed=n);return
        if p.name=='agent.log' or (p.suffix=='.log' and ('readers' in p.parts or 'agents' in p.parts)):
            note(store.batch,dict(source=source,status='native_or_untyped_log_not_uploaded'));return
        safe_add(store,data,source,'raw-file',source_sha256=digest(data))
    except (OSError,ValueError,RuntimeError) as e:note(store.batch,dict(source=source,status='error',error=str(e)))

def hermes():
    store=Store(ROOT,'hermes'); dbs=[HOME/'.hermes/state.db']
    dbs+=list((HOME/'.hermes/profiles').glob('*/state.db'))
    dbs+=list((HOME/'.hermes/cleanup-receipts/dialogue-cut-20261015/profiles').glob('*/state.db'))
    dbs+=list((HOME/'exports/obelisk-record-20261007T2248Z/private').glob('*.state.db'))
    for db in dbs:
        con=sqlite3.connect('file:'+str(db)+'?mode=ro',uri=True);con.row_factory=sqlite3.Row;con.execute('BEGIN')
        cols={r[1] for r in con.execute('pragma table_info(messages)')}
        allow=[x for x in ('id','session_id','role','content','timestamp','platform_message_id','active','compacted','_compressed_summary','display_kind','display_metadata','display_identity','message_uid') if x in cols]
        hits=set(r[0] for r in con.execute("select distinct session_id from messages where role in ('user','assistant') and (lower(content) like '%obelisk%' or lower(content) like '%cone%' or content like '%L3%' or lower(content) like '%constitutive%' or lower(content) like '%local epistemic%')"))
        scols={r[1] for r in con.execute('pragma table_info(sessions)')};sal=[x for x in ('id','source','user_id','chat_id','thread_id','title','display_name','started_at','ended_at','parent_session_id','profile_name') if x in scols]
        count=0
        for sid in sorted(hits):
            s=con.execute('select '+','.join(sal)+' from sessions where id=?',(sid,)).fetchone();meta=dict(s) if s else {'id':sid}
            rows=[dict(r) for r in con.execute('select '+','.join(allow)+" from messages where session_id=? and role in ('user','assistant') order by id",(sid,))]
            # Clarification answers may be the only founder answer and are retained with IDs, not re-attributed.
            if 'tool_name' in cols:
                rows.extend(dict(r) for r in con.execute('select '+','.join(allow)+',tool_name,tool_call_id from messages where session_id=? and role=\'tool\' and (tool_name like \'%clarify%\' or tool_name like \'%AskUserQuestion%\') order by id',(sid,)))
            rows.sort(key=lambda x:x['id']);count+=len(rows)
            data=b''.join(encode(r) for r in rows)
            safe_add(store,data,str(db)+'#session='+sid,'hermes-visible-dialogue',session=meta,rows=len(rows),selection='whole stored user/assistant dialogue for topic-hit session; all active/compacted branches')
        note('hermes',dict(database=str(db),max_message_id=con.execute('select max(id) from messages').fetchone()[0],topic_hit_sessions=len(hits),exported_rows=count,selection='topic-hit sessions; not every topic-relevant turn globally proven'))
        con.close();print('hermes',str(db),len(hits),count,flush=True)

def documents():
    store=Store(ROOT,'documents')
    roots=[HOME/'exports',HOME/'.hermes/research-runs',HOME/'.hermes/disposition',HOME/'.hermes/seals',HOME/'.hermes/head',HOME/'.hermes/handoffs',HOME/'.hermes/artifacts',HOME/'.hermes/research',HOME/'.hermes/pastes',HOME/'.hermes/composer-pastes',HOME/'personal/blob',HOME/'vault/canonicle',HOME/'Documents',HOME/'Downloads',pathlib.Path('/Users/Shared')]
    for root in roots:
        n=0
        for p in paths(root):
            if str(p).startswith('/Users/Shared/obelisk-claude-review/repo/') or '/obelisk-record-20261007T2248Z/stage/agents/' in str(p) or '/obelisk-record-20261007T2248Z/private/' in str(p):continue
            # dedicated roots preserve non-keyword members as context; generic roots only matching docs.
            force=any('obelisk' in x.lower() for x in p.parts[:-1])
            ingest_file(store,p,force=force);n+=1
        note('documents',dict(root=str(root),files_examined=n));print('documents',str(root),n,flush=True)
    # profiles' workspaces and Obelisk procedures hold otherwise missed pilot code/specs.
    for p in paths(HOME/'.hermes/profiles'):
        if 'workspace' in p.parts or ('obelisk' in str(p) and 'state.db' not in p.name):ingest_file(store,p,force='obelisk' in str(p))
    for root in [HOME/'.hermes/skills/research/obelisk-3d-lab-loop',HOME/'.hermes/shared-skills/research/obelisk-theory-work']:
        for p in paths(root):ingest_file(store,p,True)

def native_stores():
    store=Store(ROOT,'native'); roots=[HOME/'.claude/projects',pathlib.Path('/Users/Shared/obelisk-claude-review/transcripts'),pathlib.Path('/Users/agent/.claude/projects'),HOME/'.codex/sessions',HOME/'.codex/archived_sessions',HOME/'.codex-readers/sessions',HOME/'.codex-groves/sessions',HOME/'.codex-noyce/sessions',HOME/'.cursor/projects',HOME/'.cursor/chats',HOME/'exports/obelisk-record-20261007T2248Z/stage/agents']
    for root in roots:
        count=0
        for p in paths(root):
            if p.suffix not in ('.jsonl','.md','.txt','.json'):continue
            ingest_file(store,p,force='obelisk' in str(p));count+=1
        note('native',dict(root=str(root),files_examined=count));print('native',str(root),count,flush=True)

def web_exports():
    store=Store(ROOT,'web-exports')
    p=HOME/'Downloads/conversations-000.zip'
    with zipfile.ZipFile(p) as z:
        convs=json.loads(z.read('conversations.json'))
        selected=[c for c in convs if TOPIC.search(json.dumps(c,ensure_ascii=False))]
        for c in selected:
            # Drop account identity and generated summary; all original visible messages retained.
            v={k:clean(c[k]) for k in ('uuid','name','created_at','updated_at','chat_messages') if k in c}
            safe_add(store,encode(v),str(p)+'!conversations.json#'+c['uuid'],'claude-web-conversation',messages=len(c.get('chat_messages',[])))
        note('web-exports',dict(source=str(p),conversations_total=len(convs),conversations_selected=len(selected)))
    p=HOME/'Downloads/user_data_export_2026-10-19-19-15-50_11e938d0-cf4a-407b-8154-2ffd2c8a58f6_YqCeI.zip'
    with zipfile.ZipFile(p) as z:
        n=next(n for n in z.namelist() if n.endswith('.json'));data=json.loads(z.read(n));convs=data['conversations'];selected=[c for c in convs if TOPIC.search(json.dumps(c,ensure_ascii=False))]
        for c in selected:safe_add(store,encode(clean(c)),str(p)+'!'+n+'#'+c['context_uuid'],'perplexity-conversation',entries=len(c.get('entries',[])))
        note('web-exports',dict(source=str(p),conversations_total=len(convs),conversations_selected=len(selected)))

if __name__=='__main__':
    modes={'hermes':hermes,'documents':documents,'native':native_stores,'web':web_exports}
    modes[sys.argv[1]]()
