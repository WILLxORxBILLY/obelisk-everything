from pathlib import Path
import json,sqlite3,hashlib,datetime,re,collections,os,subprocess
os.umask(0o077)
home=Path.home()/'.codex'
out=Path('sessions');out.mkdir(exist_ok=True)
roster={x['id']:x['title'] for x in json.load(open('../house-29203/codex-coverage.json'))['roster'][:54]}
for x in map(json.loads,open(home/'session_index.jsonl')):
 if x['id'][:8] in ['01a294a0','01a288cc','01a289f0','01a2847e','01a26fb9']:roster[x['id']]=x['thread_name']
roster.update({'01a29494-d45e-7053-a0cb-3ad1f7afb0f4':'Consolidated research register','01a2939b-863f-71b3-b1c9-31b1942085c9':'Paper discovery'})
roster['01a24348-e736-7ee3-83f9-1cf2c895ebb8']='Carry over primitive theorems'
files=collections.defaultdict(list)
for root in ['sessions','archived_sessions']:
 for f in (home/root).rglob('rollout-*.jsonl*'):
  m=re.search('[a-f0-9]{8}-(?:[a-f0-9]{4}-){3}[a-f0-9]{12}',f.name)
  if m and m[0] in roster and f.name.endswith(('.jsonl','.jsonl.zst')):files[m[0]].append(f)
cut='2026-12-20T18:22:06.297Z'
manifest=[];idx=open('occurrences.tsv','w');print('session\tentry\trole\tsegment\tline\ttime\tsha256',file=idx)
for k,name in roster.items():
 rows=[];segs=[];turn=0
 for j,p in enumerate(sorted(files[k])):
  h=hashlib.sha256();count=0
  proc=subprocess.Popen(['zstd','-dc',str(p)],stdout=subprocess.PIPE) if p.suffix=='.zst' else None
  with (proc.stdout if proc else open(p,'rb')) as f:
   for i,l in enumerate(f,1):
    if l[:55].split(b'"')[3].decode()>cut:break
    count=i;h.update(l)
    if b'"item_completed"' not in l[:350]:continue
    x=json.loads(l);a=x['payload'].get('item',{});t=a.get('type')
    if t not in ('UserMessage','AgentMessage'):continue
    role='U' if t=='UserMessage' else 'C' if a.get('phase')=='commentary' else 'A'
    turn+=role=='U'
    s='\n'.join(b.get('text','[attachment]') for b in a['content'])
    sha=hashlib.sha256(s.encode()).hexdigest()
    if re.search(r'cryptanaly|cryptograph|breaking RSA|ECDLP|ECDH|ML-KEM|lattice attack|sha-?256 (?:preimage|collision attack)|sk-[\w-]{24,}',s,re.I) or name.upper()=='P VS NP':s='[metadata only]'
    rows.append([turn,role,j,i,x['timestamp'],s]);print(k,turn,role,j,i,x['timestamp'],sha,sep='\t',file=idx)
  if proc:assert not proc.wait()
  segs.append([str(p),count,h.hexdigest()])
 r=dict(id=k,name=name,segments=segs,counts=dict(collections.Counter(x[1] for x in rows)),masked=sum(x[-1]=='[metadata only]' for x in rows))
 manifest.append(r)
 (out/(k+'.js')).write_text('show('+json.dumps(rows,ensure_ascii=False)+')')
 print(k[:8],name[:16],r['counts'],r['masked'],flush=True)
Path('manifest.json').write_text(json.dumps(dict(cut=cut,records=manifest),indent=1))
