from scans import *
import glob
old1=base.parent/'frontier-audit-20261220'
def sha(p):return digest(p.read_bytes())
todo=defaultdict if False else {}
a=list(table('Certificates.csv'))
for r in a:
 if r['same']=='False':todo.setdefault(r['expected'],[])
for p in (P.home()/'Developer/obelisk-v7/research/v7/eight-mode-proof').rglob('*'):
 if p.is_file() and sha(p) in todo:todo[sha(p)].append(str(p))
for r in table('SourceDelta.csv'):
 if r['sha256'] in todo:todo[r['sha256']].append(r['path'])
with open('CertificateResolution.csv','w') as f:
 w=csv.writer(f);w.writerow(['member','hash','literal_path','resolved_at','status'])
 for r in a:
  if not r['same']:continue
  names=todo.get(r['expected'],[])
  if r['same']=='True':p=r['path']
  elif names:p=sorted(names,key=lambda n:('/obelisk-v7/' not in n,len(n)))[0]
  else:p=''
  if p and sha(P(p))!=r['expected']:p=''
  status='direct' if r['same']=='True' else 'relocated' if p else 'zip member only' if r['manifest'].endswith('.zip') else 'not found'
  w.writerow([r['path'],r['expected'],r['same'],p,status])
with open('Recheck.csv','w') as f:
 w=csv.writer(f);w.writerow(['ID','original file','SHA256','first review match','independently indexed','line in range'])
 manifests=[base.parent/k for k in ['Pass62/manifest.json','Observatory-01a289a3/manifest.json','obl-blueprint-20261220/pinned/coverage.tsv']]
 for r in table(old1/'SourceChecks.csv'):
  p=P(r['file']);raw=p.read_bytes();h0=digest(raw)
  idx=r['vs register'] if r['local id']!='H12' else ' '.join(m.parent.name for m in manifests if h0 in m.read_text())
  w.writerow([r['local id'],p,h0,h0==r['current SHA-256'],idx,0<int(r['line'])<=len(raw.splitlines())])
with open('Branch.csv','w') as f:
 w=csv.writer(f);w.writerow(['path','git id','now','match'])
 for r in table(old1/'BranchChecks.csv'):
  from urllib.parse import urlparse,unquote
  p=P(unquote(urlparse(r['local branch source']).path));raw=p.read_bytes();i=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
  w.writerow([r['path'],r['expected git blob'],i,i==r['expected git blob']])
