"""Verify the additive v6 rollouts and cumulative totals through 23:07:25.314.
Use python3 -B replay.py [workspace] on the original computer. No transcript output.
--write replaces only the local metadata tables. No credentials or tool bodies stored.
"""
import csv, sqlite3, hashlib, json, subprocess, re, io, sys, collections, datetime
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
if not __debug__:raise RuntimeError('Run without -O')
C=Path.home()/'.codex'
here=Path(__file__).resolve().parent
args=[Path(a) for a in sys.argv[1:] if a!='--write']
ws=next(p for p in args+[here,here.parent,here.parent.parent,here.parent.parent.parent,Path.cwd()] if (p/'Otherness-Foundations-2148/sessions').is_dir())
third=ws/'Otherness-Foundations-2036/sessions'
fourth=ws/'Otherness-Foundations-2148/sessions'
sources=[ws/'Obeliskal-Theory/sources',ws/'Otherness-Discoveries-2006/sessions',third,third/'addendum',fourth]
lo='2026-12-13T03:48:29.000Z'
hi='2026-12-13T05:07:25.314Z'
compiler='01a26cea-c1bf-74f0-aa1f-66031af16abf'
def read(folder,f):
    with (folder/(f+'.tsv')).open(newline='') as src:return list(csv.DictReader(src,delimiter='\t'))
def save(tag,head,rows):
    buf=io.StringIO(newline='')
    w=csv.writer(buf,delimiter='\t',lineterminator='\n')
    w.writerow(head.split());w.writerows(rows)
    file=here/(tag+'.tsv')
    if '--write' in sys.argv:file.write_bytes(buf.getvalue().encode())
    assert buf.getvalue().encode()==file.read_bytes(),tag
def sha(b):return hashlib.sha256(b).hexdigest()
old=read(fourth,'cumulative')
old_ids=set();old_files=set();old_hash=set();old_start=set();old_keys=set();old_turns=set()
slices=events=0
for i,d in enumerate(sources):
    for x in read(d,'segments'):
        slices+=1;events+=int(x['records'])
        old_ids.add(x['thread']);old_files.add(x.get('segment') or Path(x['path']).name)
    for x in read(d,'messages'):
        old_keys.add((x['segment'],int(x['line'])));old_hash.add(x['sha256'])
    for x in read(d,'turns'):
        old_start.add(x.get('id') or x['turn']);old_turns.add((x['segment'],int(x['line'])))
    assert [len(old_ids),len(old_files),slices,events,len(old_turns),len(old_start),len(old_keys),len(old_hash)]==list(map(int,list(old[i].values())[1:]))
def ms(t):return int(datetime.datetime.fromisoformat(t[:-1]+'+00:00').timestamp()*1000)
db=sqlite3.connect('file:'+str(C/'state_5.sqlite')+'?mode=ro',uri=True)
reg={u:(c,p or '',a,b)for u,c,p,a,b in db.execute('select id,cwd,attached_thread_parent_id,created_at_ms,updated_at_ms from threads where created_at_ms<=?',(ms(hi),))}
paths=sorted(p for d in ('sessions','archived_sessions') for p in (C/d).rglob('*.jsonl*') if p.name.endswith(('.jsonl','.jsonl.zst')))
def readfile(p):
    z=p.suffix=='.zst'; proc=None
    if z:
        proc=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE)
        src=proc.stdout
    else:src=p.open('rb')
    first=last='';records=0;digest=hashlib.sha256();tool=0
    messages=[];starts=[];ends=[];active=''
    with src:
        firstrow=json.loads(next(src))
        if firstrow.get('type')!='session_meta':
            # Historical one-object duplicate export, resolved in history/Lineage.md.
            assert firstrow.get('last_ts','')<lo and firstrow.get('meta',{}).get('id')=='01a20c18-1e35-7e71-9795-a48eaeb6a15d'
            return None
        meta=firstrow['payload'];head=firstrow['timestamp']
        u=meta['id'];origin=meta.get('source') or {}
        par=(origin.get('subagent',{}).get('thread_spawn',{}).get('parent_thread_id','') if isinstance(origin,dict) and isinstance(origin.get('subagent',{}),dict) else '')
        for n,raw in enumerate(src,2):
            t=raw[14:38].decode('ascii') if raw.startswith(b'{"timestamp":"') else json.loads(raw)['timestamp']
            if t>hi:continue
            if t<=lo:
                if b'"type":"task_started"' in raw[:195]:
                    j=json.loads(raw)
                    if j['type']=='event_msg' and j['payload'].get('type')=='task_started':active=j['payload'].get('turn_id','')
                continue
            first=first or t;last=t;records+=1;digest.update(raw)
            if b'"type":"response_item"' not in raw[:150] and b'"type":"event_msg"' not in raw[:150]:continue
            j=json.loads(raw);b=j.get('payload') or {};ty=b.get('type','')
            assert t==j['timestamp']
            if j['type']=='event_msg':
                if ty=='task_started':
                    active=b.get('turn_id','')
                    starts.append((t,n,active))
                if ty in ('task_complete','turn_aborted'):ends.append((t,n,b.get('turn_id',active),ty))
            if j['type']!='response_item':continue
            if ty in ('function_call_output','custom_tool_call_output','web_search_call','function_call','custom_tool_call','image_generation_call'):tool+=1
            if ty!='message' or b['role'] not in ('user','assistant'):continue
            body='\n'.join(o.get('text','') for o in b['content'] if o.get('type') in ('input_text','output_text')).strip()
            if not body or body.startswith(('<environment_context>','Side conversation boundary.','<turn_aborted>','<permissions instructions>')):continue
            who='user' if b['role']=='user' else b.get('phase') or 'assistant'
            messages.append((t,n,active,who,sha(body.encode()),bool(re.search(r'\bobelisk(?:al|v[1-6])?\b|\bspecial otherness\b',body,re.I))))
    if z:assert proc.wait()==0
    return (p,u,par,head,meta.get('cwd',''),first,last,records,digest.hexdigest(),tool,messages,starts,ends)
with ThreadPoolExecutor(5)as pool:records=[r for r in pool.map(readfile,paths)if r and r[3]<=hi]
parents={x[1]:x[2]for x in records if x[2]}
parents.update({k:v[1]for k,v in reg.items()if v[1] and k not in parents})
def root(u):
    seen=set()
    while u in parents:
        assert u not in seen
        seen.add(u);u=parents[u]
    return u
threads={};counts=collections.defaultdict(collections.Counter)
segs=[];msgs=[];starts=[];ends=[];bridge=[];scope=collections.Counter()
for p,u,par,h,c,first,last,n,dig,nt,mm,ss,ee in records:
    if not n:continue
    r=root(u)
    if r==compiler:
        scope['compilation segments']+=1
        if u==compiler:
            for t,line,step,who,d,hit in mm:
                if who in ('user','final_answer') and t>'2026-12-13T04:11:06.924Z':bridge.append((t,u,p.name,line,step,who,d))
        continue
    if 'obelisk-v6' not in (c+' '+reg.get(u,('',))[0]).lower() and r not in old_ids:
        scope['outside v6 segments']+=1
        scope['outside v6 matches']+=sum(x[-1] for x in mm)
        continue
    scope['archived']+=int('archived_sessions' in p.parts)
    scope['compressed']+=int(p.suffix=='.zst')
    assert u in reg and Path(c).name=='obelisk-v6-wt'
    name=p.name.removesuffix('.zst')
    lane='main' if r==u else 'delegated'
    threads[u]=(r,lane,par)
    ct=counts[u];ct['records']+=n;ct['tool']+=nt;ct['starts']+=len(ss);ct['segments']+=1
    segs.append((u,r,lane,name,first,last,n,dig))
    for t,line,step,who,d,hit in mm:
        assert who in ('user','commentary','final_answer') and (name,line)not in old_keys
        msgs.append((t,r,u,lane,name,line,step,who,d,int(d in old_hash)));ct[who]+=1
    for t,line,step in ss:
        assert (name,line) not in old_turns
        starts.append((t,r,u,lane,name,line,step,'seen' if step in old_start else 'new'))
    for t,line,step,kind in ee:
        ends.append((t,r,u,lane,name,line,step,kind));ct[kind]+=1
msgs.sort();starts.sort();ends.sort();segs.sort();bridge.sort()
assert len({(x[4],x[5])for x in msgs})==len(msgs)
save('segments','thread root lane segment first_utc last_utc records sha256_in_window_after_header',segs)
save('messages','utc root thread lane segment line turn role sha256 prior_hash',msgs)
save('endings','utc root thread lane segment line turn event',ends)
save('turns','utc root thread lane segment line turn prior_id',starts)
save('bridge','utc thread segment line turn role sha256',bridge)
save('threads','thread root lane parent segments starts human_or_inherited progress final complete aborted tools records',[(u,*a,*[counts[u][k]for k in 'segments starts user commentary final_answer task_complete turn_aborted tool records'.split()])for u,a in sorted(threads.items())])
finals=[];seen={}
for t,r,u,lane,name,n,step,who,d,prior in msgs:
    if who!='final_answer':continue
    finals.append((t,r,u,lane,name,n,step,d,prior,seen.get(d,'')));seen.setdefault(d,u+'@'+str(n))
save('finals','utc root thread lane segment line turn sha256 prior_hash first_identical_in_window',finals)
new=('dynamics',len(old_ids|set(threads)),len(old_files|{s[3]for s in segs}),slices+len(segs),events+sum(s[6]for s in segs),len(old_turns)+len(starts),len(old_start|{s[6]for s in starts}),len(old_keys)+len(msgs),len(old_hash|{x[8]for x in msgs}))
save('cumulative',' '.join(old[0]),[list(r.values())for r in old]+[new])
print('Cumulative',new)
print('Delta',len(threads),len(segs),len(msgs),len(starts),len(ends),len(finals),sum(counts[u]['tool']for u in threads))
print('Messages',collections.Counter((x[3],x[7],x[9])for x in msgs))
print('Starts',collections.Counter((x[3],x[7])for x in starts),'endings',collections.Counter((x[3],x[7])for x in ends))
print('Scope',len(records),'headers',len(set(r[1]for r in records)),'header IDs',len(reg),'registry IDs',scope)
print('All source IDs in registry',all(x[1]in reg for x in records))
print('No missing v6 registry entries',all(k in {r[1]for r in records} for k,v in reg.items()if 'obelisk-v6' in v[0].lower()))
print('Distinct finals',len(seen),len(set(seen)-old_hash),'new')
print('No preceding start',sum(not x[6]for x in msgs),'Bridge',len(bridge))
