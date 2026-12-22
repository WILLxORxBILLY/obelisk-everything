from works import *
from remote import valid
def select():
 remote=read('remote.csv')+read('branch-delta.csv')+read('overflow.csv')+[x for x in read('gitlab.csv') if valid(x['repo'],x['path'])]
 old=read(O/'sources.csv')+read(O/'studies.csv')
 hs={x['sha256'] for x in old}
 local={x['sha']:x['sha256'] for x in read('git-text.csv')}
 ls={};seen=set();keep=[]
 for x in remote:
  sha=x['sha'];p=x['path'];t=Path(p).name
  if sha in seen:continue
  seen.add(sha)
  if not p.lower().endswith(('.md','.rst','.tex','.typ','.qmd','.org')) or not 360<int(x['size'] or 5000)<420000:continue
  if re.search('(?i)transcript|dialogue|sessions?/|/prior[-_ ]art/|history/session|/literature|chatgpt|/skill|prompt|/papers/\\d|arxiv|CONTRIBUT|private|handoff/|/lit/|/archive/papers|third.party|/assets|^archive/lean|/reference[s]?/|/worklogs|/log/|biosystem|/communication/|/raw/|/arxiv|admin|AGENTS|/prs?/',p) or blocked(p):continue
  if sha in local and local[sha] in hs:continue
  if 'canonicle' in x['repo'] and not re.search('(?i)obelis|oblsk',p):continue
  score=0
  if re.search(r'(?i)theorem|research-report|research-findings|proof[-.]|[._-]proof|law[-.]|no-go|rigidity|manuscript|paper[-.]|[._-]paper|preprint|sharp[-.]|conjecture[-.]|obstruction|hypothes|main-result|novelty|breakthrough|discovery|critical-|full-result|criticality|hand-proof|optimality|equivalence|price-of|characterization|independent[-_]result|\.tex$',t):score=3
  elif re.search(r'(?i)(?:^|[-_.])(?:results?|findings|frontier|bound|draft|novel|law|summary|report|synthesis|formalization|short-note|claim-map|separation|certificate|construction|derivation|mathematics|mathematical|formula|discovery|experiment|theory|research|hypothesis|exposition|note)(?:[-._]|$)',t):score=2
  elif re.search('(?i)(?:research|theory|proof|papers|review|investigations)/',p):score=1
  if not score:continue
  if re.match(r'^C-\d\d\d-',t) or 'conjectures/C-' in p or 'changes/TC-' in p:continue
  if int(x['size'] or 5000)>4800:score+=1
  if p.startswith('tree/'):score-=1
  if re.search('(?i)guidance|prior[- ]?art|[._-]ledger|timeline|decision|checklist|rollout|provenance',p):score-=1
  if score<1:continue
  keep.append([sha,x['repo'],p,x['url'],x['size'],score,'git' if sha in local else 'remote'])
 keep.sort(key=lambda x:-x[5]);save('leads.csv',keep,'sha repo path url size score via')
 print(len(keep),Counter((x[5],x[6]) for x in keep))
if __name__=='__main__':select()
