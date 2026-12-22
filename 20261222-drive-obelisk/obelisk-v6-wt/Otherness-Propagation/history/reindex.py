"""Inventory all local Codex rollout segments including compressed files.
Input is read-only. No raw prompt, hidden content, authentication data,
unrelated filenames or tool text is exported."""
from pathlib import Path
import csv,re,hashlib,os,json,sqlite3,collections,subprocess,sys,datetime
from concurrent.futures import ThreadPoolExecutor
if not __debug__:raise RuntimeError('Use assertions')
os.chdir(Path(__file__).resolve().parent)
C=Path.home()/'.codex'
cut='2026-12-13T05:07:25.314Z'
ms=int(datetime.datetime.fromisoformat(cut[:-1]+'+00:00').timestamp()*1000)
db=sqlite3.connect('file:'+str(C/'state_5.sqlite')+'?mode=ro',uri=True)
reg={i:(cwd,path,arch) for i,cwd,path,arch in db.execute('select id,cwd,rollout_path,archived from threads where created_at_ms<=?',(ms,))}
stems=sorted(p for base in (C/'sessions',C/'archived_sessions') for p in base.rglob('*.jsonl*') if p.name.endswith(('.jsonl','.jsonl.zst')))
terms={'origin':r'otherness|\baxiom\b|distinction|other than','composition':r'composition|composable|tensor|gluing|Weyl','quantum':r'quantum|qubit|Pauli|Schmidt|Hilbert','records':r'memory|record|recovery|persistence|replay|trace|holonomy','space':r'gravity|geometry|curvature|metric|locality|geodesic','life':r'biolog|bioelect|organism|conscious|life sciences|sensor','logic':r'invariant|quotient|dualit|logical|theorem|lemma','evolution':r'evolution|game|feedback|dynamics','formal':r'lean\b|mathlib','math':r'\\(?:frac|begin|left|sum|forall|mathbb|cdot|leq|sqrt|otimes)|[⊕∀∑∃≥≤≠≃∈⊗]'}
terms.update({'irreducibility':r'irreducib|invariant (?:sub)?space|no proper (?:nonzero )?(?:sub)?space','exchange':r'transvection|exchange|admissible operation','family':r'joint irreduc|common invariant|simultaneous invariant|switching|control family|reachability','autonomous':r'autonomous|single update|single word|one fixed (?:rule|map|update)|single generator'})
T={k:re.compile(v,re.I) for k,v in terms.items()}
project=re.compile(r'\bobelisk(?:al|v[1-6])?\b|\bspecial otherness\b',re.I)
idpat=re.compile(r'([a-f0-9]{8}(?:-[a-f0-9]{4}){3}-[a-f0-9]{12})')
self_id='01a26cea-c1bf-74f0-aa1f-66031af16abf'
def read(p):
    z=p.suffix=='.zst';err=0;head=0;txt=0;first=last='';n=0;d=hashlib.sha256();out=[];q=collections.Counter();hits=0;uid='';cwd='';par='';role='';decomp=None
    if z:
        decomp=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE);f=decomp.stdout
    else:f=p.open('rb')
    with f:
        for line,raw in enumerate(f,1):
            stamp=raw[14:38].decode('ascii','replace') if raw.startswith(b'{"timestamp":"') else ''
            if stamp>cut:continue
            if stamp and line>1 and (b'"type":"response_item"' not in raw[:100] or b'"type":"message"' not in raw[:190]) and b'"type":"task_started"' not in raw[:175]:
                n+=1;first=first or stamp;last=stamp;d.update(raw);continue
            try:j=json.loads(raw)
            except Exception:err+=1;continue
            t=j.get('timestamp','')
            if t>cut:continue
            n+=1;first=first or t;last=t;d.update(raw)
            b=j.get('payload') or {}
            if not isinstance(b,dict):continue
            if j.get('type')=='session_meta' and not head:
                head=line;uid=b.get('id','');cwd=b.get('cwd','');src=b.get('source');role='delegated' if isinstance(src,dict) and 'subagent' in src else 'main'
                if role=='delegated' and isinstance(src['subagent'],dict):par=src['subagent'].get('thread_spawn',{}).get('parent_thread_id','')
            if j.get('type')=='event_msg' and b.get('type')=='task_started':q['starts']+=1
            if j.get('type')!='response_item' or b.get('type')!='message' or b.get('role') not in ('user','assistant'):continue
            s='\n'.join(o.get('text','') for o in b.get('content',[]) if isinstance(o,dict) and o.get('type') in ('input_text','output_text')).strip()
            if not s or s.startswith(('<environment_context>','Side conversation boundary.','<turn_aborted>','<permissions instructions>')):continue
            r='user' if b['role']=='user' else b.get('phase') or 'assistant'
            found=bool(project.search(s));hits+=found
            tags=[k for k,v in T.items() if v.search(s)]
            q.update(tags);q[r]+=1
            out.append((line,t,r,hashlib.sha256(s.encode()).hexdigest(),len(s),','.join(tags),found))
    if decomp and decomp.wait():err+=1
    if not uid:
        mi=idpat.search(p.name)
        if mi:uid=mi[1]
    regcwd=reg.get(uid,('',None,None))[0]
    match=re.search(r'(?i)obelisk-v([1-6])',cwd+' '+regcwd)
    band='v'+match[1] if match else 'other-project' if 'obelisk' in (cwd+regcwd).lower() else 'reference' if hits else 'unrelated'
    return dict(uid=uid,par=par,head=head,band=band,n=n,first=first,last=last,digest=d.hexdigest(),z=z,arch='archived_sessions' in p.parts,err=err,out=out,hits=hits,role=role,q=q)
with ThreadPoolExecutor(4) as pool: allrows=list(pool.map(read,stems))
rows=[r for r in allrows if r['n'] or r['err']]
parents={r['uid']:r['par'] for r in rows if r['par']}
def selfline(u):
    seen=set()
    while u not in seen:
        if u==self_id:return True
        seen.add(u)
        if u not in parents:return False
        u=parents[u]
    return False
def mode(r):return 'compiler' if selfline(r['uid']) else r['band']
for k in sorted(set(mode(r) for r in rows)):
    a=[r for r in rows if mode(r)==k]
    print(k,len(a),'segments',len(set(r['uid'] for r in a)),'ids',sum(r['n'] for r in a),'rows',sum(len(r['out']) for r in a),'visible',sum(r['err'] for r in a),'parse errors')
with open('segments.tsv','w') as a,open('public.tsv','w') as b:
    s=csv.writer(a,delimiter='\t');s.writerow('thread group lane first last zstd archived header events malformed digest hits user final_answer commentary assistant starts'.split()+list(T))
    m=csv.writer(b,delimiter='\t');m.writerow('thread group segment_first line utc role sha256 characters tags'.split())
    for r in rows:
        k=mode(r)
        if k=='unrelated':continue
        s.writerow([r['uid'],k,r['role'],r['first'],r['last'],int(r['z']),int(r['arch']),r['head'],r['n'],r['err'],r['digest'],r['hits']]+[r['q'][a] for a in 'user final_answer commentary assistant starts'.split()+list(T)])
        for num,t,who,h,l,tags,hit in r['out']:
            if k!='reference' or hit:m.writerow([r['uid'],k,r['first'],num,t,who,h,l,tags])
ids={r['uid'] for r in rows}
print('files',len(stems),'through cutoff',len(rows),'compressed',sum(x['z'] for x in rows),'in archive directory',sum(x['arch'] for x in rows),'headers',sum(bool(x['head']) for x in rows),'events',sum(x['n'] for x in rows))
print('registry',len(reg),'distinct file IDs',len(ids),'matched',len(set(reg)&ids),'unmatched registry',len(set(reg)-ids),'unregistered',len(ids-set(reg)))
for u in set(reg)-ids:
 if 'obelisk' in reg[u][0].lower():print('missing project ID',u)
