from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
from collections import Counter
import csv, json, re, hashlib, os

H=Path('/Users/will'); V=Path('/Volumes/Canonicle-Eval-Backup')
REC=V/'Claude-Backups/Claude-Recovery-2026-12-04'
U=re.compile(r'[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}',re.I)
ROLE=re.compile(rb'"type"\s*:\s*"(?:user|assistant|summary|queue-operation|system)"')
FOCUS=re.compile(r'(?i)\bobelisk\b|obelisk[- ]v[0-9]|qntm.?.?oblsk|quantum.obelisk|canonicle')
SENSITIVE=re.compile(r'(?i)cryptanaly|elliptic.curve.discrete.log|\b(ed?cd?lp|ml.kem|ffdhe|semiprime)\b|private.key|secret.token|api.key|mnemonic(?: seed)?|password')
CAT={
 'identity':r'always stay two|two stay two|one agent per expression|permanent (?:id|context)|context window|no metadata|expression is (?:an|the)|agent.*expression|expressions.*(?:merge|wire|meet)',
 'clock':r'no (?:global )?clock|clockless|no schedul|asynchron|first event|what does .first|actuality|must (?:continue|happen|occur|act)|compel|what causes',
 'force':r'force logic|preserv|infeasible|determina|\bcover[st]?\b|\bfibre\b|\bfiber\b|future behavior|counterfactual',
 'canon':r'(?:no |not |really |what |actual |original |first |only )?(?:axiom|primitive|canon|foundations)|do unto|dualities emerge|charge and otherness',
 'quantum':r'non.?invertible|symtft|fusion (?:2-|3-)?categor|metricless|non.?euclidean|lattice|stochasti|qubit|coheren|born rule',
 'runtime':r'(?<!\w)\.obl\b|programming language|rust and lean|write.*(?:rust|lean)|checked forgett|control theory|state transition|\bMarkov|isolate.*(?:session|process)|semantic dictionary|compil',
 'scope':r'what the fuck|did you actually|not what i|start over|roll.{0,15}back|go back|you.assum|not meant|not allowed|don.t change|never change|i mean',
}
RX={k:re.compile(p,re.I) for k,p in CAT.items()}
def text(m):
 c=m.get('content','')
 if isinstance(c,str):return c
 if isinstance(c,list): return '\n'.join(p.get('text','') for p in c if isinstance(p,dict) and p.get('type')=='text')
 return ''
def fake(s,obj):
 z=s.lstrip()
 return obj.get('isMeta') or not s or z.startswith(('<system-reminder>','<task-notification>','<local-command','<command-name','<command-message>','Base directory for this skill:','[CONTEXT COMPACTION','[IMPORTANT:','<teammate-message','<side-sessions-event>','<agent-message','Another Claude session sent a message:','Your response above was stopped by a safety classifier','[Image:','Caveat: The messages below')) or obj.get('isCompactSummary') or obj.get('source')=='compact'
def one(item):
 label,path,orig,known=item
 p=Path(path); counts=Counter(); roots=set(); parents=set(); edges=Counter(); events=set(); sessions=set(); agents=set(); public=[]; seed=[]; rootscope=bool(FOCUS.search(orig)); clip=[]; active=False; first='';last=''; weak=Counter(); exception=''
 s=hashlib.sha256()
 try:
  with p.open('rb') as f:
   for i,b in enumerate(f,1):
    counts['rows']+=1;s.update(b)
    if not ROLE.search(b):
     continue
    try:d=json.loads(b)
    except (ValueError, UnicodeError):
     counts['matching_invalid']+=1;continue
    if not isinstance(d,dict):counts['untyped']+=1; continue
    cname=d.get('type','')
    if d.get('sessionId'):sessions.add(str(d['sessionId']))
    if d.get('agentId'): agents.add(str(d['agentId']))
    u=d.get('uuid'); par=d.get('parentUuid')
    if u:
     u=str(u)
     if u in events:counts['repeated_event_ids']+=1
     events.add(u)
     if par: edges[str(par)]+=1; parents.add(str(par))
     else: roots.add(u)
    if d.get('logicalParentUuid'): counts['logical_edges']+=1
    if d.get('isSidechain'):counts['sidechain_events']+=1
    if cname=='summary': counts['summary']+=1
    t=d.get('timestamp','')
    if isinstance(t,str) and t:
     first=min(t,first) if first else t; last=max(t,last)
    m=d.get('message',{})
    if not isinstance(m,dict): continue
    role=m.get('role')
    if role not in ('user','assistant'):continue
    z=re.sub(r'<system-reminder>.*?</system-reminder>','',text(m),flags=re.S).strip()
    if fake(z,d):
     counts[role+'_non_dialogue']+=1
     continue
    counts[role]+=1
    if FOCUS.search(str(d.get('cwd',''))): rootscope=True
    if not z or SENSITIVE.search(z):counts['suppressed_or_nontext']+=1;continue
    if FOCUS.search(z): counts[role+'_project_mentions']+=1
    classes=[k for k,v in RX.items() if v.search(z)]
    for k in classes:weak[k]+=1
    if role!='user' or not classes: continue
    if len(z)>11000:
     counts['long_user_text']+=1; continue
    # Preserve locators, not unrelated prompt text.
    quote=any(a in z[:580] for a in ('# Files pasted','<!-- reply','\n> ', 'You said','=====', 'SUMMARY OF','<pasted_content','from gemini:','from codex:'))
    clip.append((i,str(d.get('uuid','')),t,','.join(classes),len(z),hashlib.sha256(z.encode()).hexdigest(),'user-quoted-context' if quote else 'user'))
 except OSError as ex: exception=type(ex).__name__
 expected=known or ''; digest=s.hexdigest()
 active=rootscope or counts['user_project_mentions']>0 or counts['assistant_project_mentions']>=2
 filepath=str(p) if active else ''
 sid=';'.join(sorted(sessions)) if active else ';'.join(sorted(hashlib.sha256(v.encode()).hexdigest()[:18] for v in sessions))
 if not sid:
  fnd=U.search(p.name)
  sid=(fnd[0] if active else hashlib.sha256(fnd[0].encode()).hexdigest()[:18]) if fnd else ''
 branch='subagent' if 'subagents' in orig or p.name.startswith('agent-') or agents else 'auxiliary' if label=='recovery-auxiliary' else 'root/continuation'
 row=[label,hashlib.sha256(path.encode()).hexdigest(),filepath,digest,expected,str(bool(expected and expected==digest)) if expected else '',p.stat().st_size if p.exists() else 0,branch,sid,';'.join(sorted(agents)) if active else len(agents),first,last,int(active),counts['rows'],counts['user'],counts['assistant'],counts['user_non_dialogue'],counts['summary'],counts['long_user_text'],counts['matching_invalid'],len(roots),sum(v>1 for v in edges.values()),len(parents-events),counts['sidechain_events'],counts['logical_edges'],counts['suppressed_or_nontext'],json.dumps(dict(weak),sort_keys=True),exception]
 return row, [[digest,filepath,*entry] for entry in clip] if active else []
def inventory():
 args=[]
 for k,root in [('local-code',H/'.claude/projects'),('backup-code',V/'claude-sessions'),('home-claude',H/'Claude'),('desktop-code',H/'Library/Application Support/Claude/local-agent-mode-sessions'),('recovery-auxiliary',REC/'auxiliary-history')]:
  for p in sorted(root.rglob('*.jsonl')):
   if any(x in p.parts for x in ('node_modules','.git','rpm','skills')):continue
   args.append((k,str(p),str(p),''))
 if not (REC/'coding-transcript-catalog.csv').exists():return args
 with (REC/'coding-transcript-catalog.csv').open() as f:
  for x in csv.DictReader(f):
   args.append(('recovered-code',str(REC/x['fileWithinRecovery']),x['originalSourceLocations'],x['sha256']))
 return args
if __name__=='__main__':
 args=inventory()
 print('files',dict(Counter(a[0] for a in args)),flush=True)
 with open('code-sessions.tsv','w') as f,open('code-turn-locators.tsv','w') as uf,ProcessPoolExecutor(max_workers=3) as pool:
  t=csv.writer(f,delimiter='\t',lineterminator='\n'); u=csv.writer(uf,delimiter='\t',lineterminator='\n')
  t.writerow('source path_digest relevant_path file_sha256 catalog_digest catalog_match bytes kind session_ids agent_ids source_start source_end relevant rows user_text assistant_text user_non_dialogue summaries long_user_text matching_invalid parentless_events fork_parent_nodes parent_refs_outside_file sidechain_events logical_edges omitted_messages categories error'.split())
  u.writerow('file_sha256 path physical_line event_uuid timestamp categories chars body_sha256 attributed_role'.split())
  for i,(row,turns) in enumerate(pool.map(one,args,chunksize=3),1):
   t.writerow(row);u.writerows(turns)
   if i%350==0: print(i,'/',len(args),flush=True); f.flush();uf.flush()
 print('done',len(args),flush=True)
