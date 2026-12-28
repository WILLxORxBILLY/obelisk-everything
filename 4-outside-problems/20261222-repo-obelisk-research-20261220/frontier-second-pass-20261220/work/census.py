from scans import *
from collections import defaultdict
def select(p):
 s=str(p);lo=s.lower()
 if any(a in lo for a in ('/job-hunt','/private/','/personal/','job-applications','/machine-index/','discord-archive','/career-','/rsa-','/b07-','/b07_','/password','/cryptanaly')):return False
 return bool(re.search('obelisk|oblsk|open-probs|palomar|/\.codex/(worktrees|visualizations)/.*?(?:frontier|quantum|hamming|clifford|wyner|sibson|entropy)',lo))
def cleanse(n):
 a=P(n+'.csv');b=P('work/buf.csv')
 with a.open() as f,b.open('w') as g:
  rows=csv.reader(f);w=csv.writer(g);w.writerow(next(rows))
  for r in rows:
   if select(r[1]):w.writerow(r)
 b.replace(a)
for n in ['SourceDelta','NewLeads']:cleanse(n)
for n in ['SourceDelta','NewLeads']:
 a=Counter();b=Counter();c=Counter();d=Counter();samples={};real=set()
 for r in table(n+'.csv'):
  p=P(r['path']);k=r['sha256'];a[p.suffix]+=1
  if k in real:continue
  real.add(k)
  if r.get('in_prior_hash_sets')=='1':continue
  rel=str(p).replace(str(base.parent)+'/','').replace(str(h)+'/','')
  fam=rel.split('/')[0] if str(base.parent) in str(p) else '/'.join(rel.split('/')[:3])
  b[fam]+=1
  if p.suffix not in ['.lean','.md','.tex','.typ','.rst','.jl','.wl','.sage','.obl']:continue
  c[fam]+=1
  if p.suffix=='.tex' or re.search(r'(?i)/[^/]*(?:POST|THEOREM|NOVEL|PAPER|PREPRINT|SHARP|FINDING|PROOF|RESULT|CLOSURE|LOWER|UPPER|BREAKTHROUGH|FRONTIER|MAIN|CONJECTURE|RESOLV)[^/]*$',str(p)):
   d[fam]+=1;samples.setdefault(fam,p)
 print(n,sum(a.values()),len(real),sum(b.values()),sum(c.values()),sum(d.values()))
 with open(n+'Families.csv','w') as f:
  w=csv.writer(f);w.writerow(['study','distinct unmatched','source formats','priority screen','example'])
  for fam in sorted(b,key=lambda k:(-d[k],-c[k],k)):w.writerow([fam,b[fam],c[fam],d[fam],samples.get(fam,'')])
