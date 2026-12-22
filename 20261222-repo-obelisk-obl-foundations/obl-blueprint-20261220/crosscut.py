"""Reconcile stored receipts by source digest across distinct local editions. Static inspection."""
from pathlib import Path
from collections import Counter,defaultdict
import hashlib,json,sqlite3,subprocess
h=Path.home()
n=Path(__file__).resolve().parent.parent/'house-29203/network'
def sha(b):return hashlib.sha256(b).hexdigest()
def read(p):return json.loads(p.read_bytes())
reg=read(n/'meaning/registry.json')['programs']
goals={v['sha256']:v for v in reg.values()}
f=sqlite3.connect((n/'formal/proofs.db').as_uri()+'?mode=ro&immutable=1',uri=True)
formal={r[0]:r[1:] for r in f.execute('select digest,receipt,state from run')}
p=h/'open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/obl-concordance/final.json'
her=read(p)
r={'Hermes source':str(p),'Hermes index hash':sha(p.read_bytes()),'Hermes archived status':Counter(x[0]for x in her.values()),'Hermes archived passing judgment count':sum(sum(x[3].values())for x in her.values() if x[0]=='pass')}
for name,table in [('formal',formal),('meaning',goals)]:
 both=set(table)&set(her);r[name+' Hermes common sources']=len(both)
 r[name+' Hermes equal receipt IDs']=sum(her[x][0]=='pass' and her[x][2]==(table[x][0] if name=='formal' else table[x]['receipt']) for x in both)
r['formal sources']=len(formal)
roots=[h/k for k in ['Developer','ArkenOS','Downloads','YES','open-probs','Documents/Archives/Obelisk','.codex/worktrees','.gemini/antigravity/brain']]
names=subprocess.run(['rg','--files','--hidden','--no-ignore','-g','*.obl','-g','*.cert.json','-g','!**/{.git,.lake,node_modules,target,build,venv,.venv}/**',*map(str,roots)],capture_output=True)
r['enumeration diagnostics bytes']=len(names.stderr)
src=defaultdict(list);cert=defaultdict(list);c=Counter()
for path in sorted(names.stdout.decode().splitlines()):
 p=Path(path)
 if 'obl-blueprint-20261220' in path:continue
 try:
  if p.suffix=='.obl':
   c['source files']+=1;src[sha(p.read_bytes())].append(path)
  else:
   c['cert files']+=1
   j=read(p);a=j['payload'];x=a['input']['source_sha256'];k=a['result']['lean_kernel']
   if 'certificate_sha256' in k:
    c['Lean receipt files with source and certificate hashes']+=1;cert[x].append(path)
 except Exception as exc:c['unreadable or other schema '+type(exc).__name__]+=1
r.update(c);r['distinct source bytes']=len(src);r['distinct cert-referenced sources']=len(cert);r['registry matched cert sources']=len(set(cert)&set(goals));r['registry sources with more than one physical copy']=sum(len(src[x])>1 for x in goals)
r['sources outside Hermes index']=len(set(src)-set(her))
r['sources in all three indexes']=len(set(her)&set(formal)&set(goals))
print(json.dumps(r,ensure_ascii=False,indent=2))
