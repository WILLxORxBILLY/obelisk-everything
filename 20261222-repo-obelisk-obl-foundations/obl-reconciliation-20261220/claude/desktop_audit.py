from pathlib import Path
from collections import defaultdict, Counter
import re, csv, hashlib, json, zipfile
from code_audit import H, REC, RX, FOCUS, SENSITIVE, fake

D=H/'Library/Application Support/Claude'
MINI=Path('/Volumes/Mini-Dump/CLAUDE-EXPORT-20261207')
exports=[MINI,*sorted((H/'Downloads').glob('claude-export-2026-12-07*'))]
def sha(b):return hashlib.sha256(b).hexdigest()
def masked(s):return sha(s.encode())[:18]
def msgtext(x):
 t=x.get('text')
 if isinstance(t,str) and t.strip():return t
 b=x.get('content')
 if isinstance(b,str):return b
 if isinstance(b,list):return '\n'.join(y.get('text','') or '' for y in b if isinstance(y,dict) and y.get('type')=='text' and isinstance(y.get('text'),str))
 return ''
message_sets=[]; source_rows=[]; marks=[]; meta=[]
def retain(label,loc,sid, msgs, name='', timestamp='', ctx=''):
 relevant=bool(FOCUS.search(name))
 texts=[msgtext(x) for x in msgs]
 relevant=relevant or any(FOCUS.search(t) for t in texts if not SENSITIVE.search(t))
 ids={str(x.get('uuid') or x.get('message_id')) for x in msgs if x.get('uuid') or x.get('message_id')}
 parents=Counter(str(x.get('parent_message_uuid') or x.get('in_reply_to_message_id')) for x in msgs if x.get('parent_message_uuid') or x.get('in_reply_to_message_id'))
 roles=Counter(); held=0
 sequence=[]
 for i,(x,t) in enumerate(zip(msgs,texts)):
  r=x.get('sender') or x.get('role') or ('user' if x.get('author_account_uuid') and not x.get('author_agent_id') else 'agent' if x.get('author_agent_id') else 'other')
  r={'human':'user'}.get(r,r)
  if not t.strip(): roles[r+'_nontext']+=1;continue
  if SENSITIVE.search(t):held+=1;continue
  roles[r]+=1
  md=sha(t.encode()); sequence.append((r,md))
  flags=','.join(k for k,v in RX.items() if v.search(t))
  if relevant and r=='user' and flags and not fake(t,x):
   marks.append([label,loc,sid,ctx,i,x.get('uuid') or x.get('message_id') or '',x.get('created_at') or '',flags,len(t),md])
 count=sha(json.dumps(sequence,separators=(',',':')).encode())
 message_sets.append([label,loc if relevant else '',masked(loc),sid if relevant else masked(sid),ctx if relevant else masked(ctx),int(relevant),timestamp,len(msgs),len(ids),len(parents),sum(v>1 for v in parents.values()),len(parents.keys()-ids),roles['user'],roles['assistant']+roles['agent'],sum(v for k,v in roles.items() if k.endswith('_nontext')),held,count])

def collect(obj, label,loc,pointer='', inherited='', title=''):
 if isinstance(obj,list):
  for i,x in enumerate(obj):collect(x,label,loc,pointer+'/'+str(i),inherited,title)
  return
 if not isinstance(obj,dict):return
 sid=str(obj.get('uuid') or obj.get('conversationUuid') or obj.get('session_id') or inherited)
 name=str(obj.get('name') or obj.get('title') or title)
 for k,v in obj.items():
  if k in ('chat_messages','messages','chat') and isinstance(v,list) and (not v or isinstance(v[0],dict) and any(y in v[0] for y in ('sender','role','message_id','content','text'))):
   retain(label,loc,sid or pointer,v,name,str(obj.get('updated_at','')),pointer+'/'+k)
  elif k in ('tree','data','clientState','queries','state','chat','threads','children','messageTree','message_tree','claude_code_cloud') and isinstance(v,(list,dict)):
   collect(v,label,loc,pointer+'/'+k,sid,name)
def dat(label, loc, bb, fun=None):
 dig=sha(bb)
 try:
  a=json.loads(bb)
  if fun: fun(a,label,loc)
  else:collect(a,label,loc)
  source_rows.append([label,loc,len(bb),dig,'decoded'])
 except Exception as e: source_rows.append([label,loc,len(bb),dig,'unusable '+type(e).__name__])

def group_cloud(a,label,loc):
 rows=a.get('claude_code_cloud',[]);groups=defaultdict(list)
 for m in rows:groups[m.get('session_id') or m.get('thread_root_message_id') or m.get('channel_id') or 'unknown'].append(m)
 for sid,ms in groups.items():
  retain(label,loc,sid,ms,ctx='group:'+sid)
def safari_tree(obj,label,loc):
 root=obj['conversationUuid']; tree=obj['tree']
 groups=[('chat',root,tree['chat']),*[(f'thread/{i}',x['id'],x) for i,x in enumerate(tree.get('threads',[]))]]
 for section, sid, group in groups:
  messages=[]
  for row in group['rows']:
   body=row.get('body'); role='assistant' if row.get('author_agent_id') else 'user' if row.get('author_account_id') else 'other'
   messages.append({'text':body if isinstance(body,str) else '', 'role':role, 'message_id':row.get('id'), 'created_at':row.get('created_at')})
  retain(label,loc,sid,messages,ctx=section)
for r in exports:
 p=r/'conversations/conversations.json'
 if p.is_file():dat('ordinary-export',str(p),p.read_bytes())
 for key in ['claude_code_cloud','design_chats']:
  p=r/'zips'/f'{key}-000.zip'
  if not p.is_file():continue
  with zipfile.ZipFile(p) as z:
   for n in z.namelist():
    if n.endswith(('channel_session_transcripts.json','channels/messages.json')):dat('cloud-transcript' if 'transcripts' in n else 'cloud-channel',str(p)+'!'+n,z.read(n),group_cloud)
    elif key=='design_chats' and n.endswith('.json'): dat('design-export',str(p)+'!'+n,z.read(n))
p=H/'Downloads/conversations-000.zip'
with zipfile.ZipFile(p) as z:dat('ordinary-export',str(p)+'!conversations.json',z.read('conversations.json'))
for cat in ['account-exports','design-exports']:
 for p in sorted((REC/cat).glob('*.json')):dat(cat,str(p),p.read_bytes())
for cat in ['desktop-cache-search','desktop-indexeddb-search','indexeddb-full-record-search','time-machine-indexeddb-search','browser-profile-search']:
 for p in sorted((REC/'recovery-evidence'/cat).glob('*.json')):
  if p.stem.startswith(('inventory','verification','preserved-blob','independent','pre-sparse')):continue
  if p.name=='safari-327A546A3750-record-376.json':
   dat('safari-alternate-account',str(p),p.read_bytes(),safari_tree)
  else:
   dat(cat,str(p),p.read_bytes())
# Session indexes carry identifiers and lineage, not user messages or trusted settings.
for p in sorted((D/'claude-code-sessions').rglob('local_*.json')):
 try:
  a=json.loads(p.read_bytes()); s=a.get('spawnedFrom') or {}; c=a.get('startChain') or {}
  title=str(a.get('title') or ''); cwd=str(a.get('cwd') or a.get('originCwd') or '')
  relevant=bool(FOCUS.search(title+' '+cwd)); sid=str(a.get('sessionId') or ''); cli=str(a.get('cliSessionId') or '')
  par=str(s.get('sessionId') or ''); root=str(c.get('firstSessionId') or '')
  meta.append(['live desktop',str(p) if relevant else '',masked(str(p)),sid if relevant else masked(sid),cli if relevant else masked(cli),par if relevant else masked(par),root if relevant else masked(root),int(relevant),a.get('createdAt',''),a.get('lastActivityAt',''),a.get('completedTurns',''),a.get('isArchived',''),c.get('depth',''),str(a.get('recordKind') or '')])
 except (ValueError,TypeError,OSError,AttributeError):continue
p=REC/'recovery-evidence/desktop-session-metadata-and-summaries.json'
for x in json.loads(p.read_bytes())['sessions']:
 a=x.get('metadata') or {}
 if not isinstance(a,dict):continue
 s=a.get('spawnedFrom') or {}; c=a.get('startChain') or {}
 if not isinstance(s,dict):s={}
 if not isinstance(c,dict):c={}
 name=str(a.get('title') or ''); cwd=str(a.get('cwd') or a.get('originCwd') or '')
 relevant=bool(FOCUS.search(name+' '+cwd)); sid=str(a.get('sessionId') or ''); cli=str(a.get('cliSessionId') or '')
 par=str(s.get('sessionId') or ''); root=str(c.get('firstSessionId') or '')
 original=str(x.get('sourcePath') or '')
 meta.append(['recovered desktop',original if relevant else '',masked(original),sid if relevant else masked(sid),cli if relevant else masked(cli),par if relevant else masked(par),root if relevant else masked(root),int(relevant),a.get('createdAt',''),a.get('lastActivityAt',''),a.get('completedTurns',''),a.get('isArchived',''),c.get('depth',''),str(x.get('kind') or '')])
def out(path,header,rows):
 with open(path,'w') as f:
  w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(header.split());w.writerows(rows)
out('desktop-metadata.tsv','source relevant_path path_digest desktop_id cli_id spawning_session chain_root relevant created last_activity reported_turns archived chain_depth kind',meta)
out('export-bodies.tsv','source source_if_relevant path_digest session_id section relevant source_time message_rows message_ids referenced_parents fork_parent_nodes missing_parent_refs user_text assistant_text other_or_tool_rows suppressed_messages text_sequence_digest',message_sets)
out('export-sources.tsv','source path bytes sha256 decode',source_rows)
out('export-turn-locators.tsv','source location session section row_index message_uuid source_time categories chars sha256',marks)
print('sources',len(source_rows),'sessions',len(message_sets),'desktop metadata',Counter(x[0] for x in meta),'relevant',sum(x[7] for x in meta),'marks',len(marks))
print('by topic scope',Counter((x[0],x[5]) for x in message_sets))
