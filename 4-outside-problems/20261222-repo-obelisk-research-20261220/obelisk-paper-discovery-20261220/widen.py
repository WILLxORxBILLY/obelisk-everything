from works import *
from localgit import getbatch
import sys
known={x['path'] for x in read('study-paths.csv')}
sha={x['sha256'] for x in read('study-paths.csv')}
for f in [O/'sources.csv',O/'studies.csv']:
 sha.update(r['sha256'] for r in read(f))
for f in [O/'register.csv','sessions/findings.csv','archives/findings.csv','manuscripts/findings.csv']:
 known.update(r['source'] for r in read(f))
def extract(p,b,origin,ref):
 h=hashlib.sha256(b).hexdigest()
 if h in sha or b'\0' in b[:500]:return
 sha.add(h)
 t=b.decode(errors='replace')
 if blocked(t) or blocked(str(p)) or re.search(r'(?i)tool_call|system_prompt|you are codex|<environment_context>|<user_message>|@\w+\.(?:com|org|net)\b|BEGIN (?:RSA |OPENSSH )?PRIVATE',t):return
 n,s,l=getpart(t,p.suffix=='.lean')
 if not s:return
 rows.append([origin,first(p,t),s,str(p),l,ref,h,n])
rows=[];g=defaultdict(dict)
where={a['sha']:a['source'] for a in read('git-files.csv')}
for x in read('leads.csv'):
 if x['via']=='git':g[where.get(x['sha'],x['repo'])][x['sha']]=x['path']
roots={r['source']:r['location'] for r in read('git-roots.csv')}
for k,v in g.items():
 if not Path(roots.get(k,k)).exists():continue
 for sh,b in getbatch(roots.get(k,k),list(v)):
  if not exc.search(v[sh]):extract(Path(v[sh]),b,'Git',k+' @ '+sh)
print(len(rows),'git',len(g))
for x in read('direct-index.csv'):
 s=x['source']
 if s in known or int(x['size'])>2000000 or (int(x['markers'])<2 and x['ext'] not in ['.tex','.qmd','.typ']):continue
 if re.search('(?i)node_modules|third.party|site.packages|/.git/|/.lake/|paper.discovery|obelisk.results.2026|/Library/(?!Mobile Documents|CloudStorage)|/raw/|zotero|/arxiv/|/(?:session[s]?|transcripts?|logs|chats?|references|literature|vendor|memory|memories|skills|tool-results)/|/tmp/[^/]+\\.txt|/tmp/.*?prompts?|rollout-',s):continue
 p=Path(s)
 try:b=p.read_bytes()
 except OSError:continue
 if not re.search(rb'(?i)\bobelisk\b|\boblsk\b|palomar',b) and not re.search('(?i)obelisk|oblsk|palomar',s):continue
 extract(p,b,'Disk','')
save('extra.csv',rows,'kind title statement source line ref sha256 markers')
print(len(rows));print(Counter('/'.join(x[3].split('/')[:6]) for x in rows).most_common(12))
