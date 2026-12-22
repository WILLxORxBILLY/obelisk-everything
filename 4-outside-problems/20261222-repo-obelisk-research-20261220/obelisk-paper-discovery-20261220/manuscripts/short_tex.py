from pathlib import Path
from collections import defaultdict
import csv,hashlib,re
patterns=[r'\\title(?:\[[^\]]*\])?\s*\{',r'\\(?:g|e)?def\s*\\(?:paper|not[e]?|doc|report|main|book|volume)?[tT]itle\s*\{',r'\\(?:newcommand|renewcommand|providecommand)\*?\s*\{\\(?:paper|note|report|main|book|volume)[tT]itle\}\s*\{',r'\bpdftitle\s*=\s*\{',r'\\headline\s*\{(?!#)',r'\\(?:opening|frontmatter)\s*\{',r'\\(?:chapter|part|section)\*?\s*\{']
rx=[re.compile(v,re.S) for v in patterns]
def brace(s,start):
 n=1;i=start
 while i<len(s) and n:
  n+=(s[i]=='{')-(s[i]=='}');i+=1
 return s[start:i-1]
def clean(t):
 t=re.sub(r'\\(?:vspace|hspace)\*?\{[^{}]*\}','',t)
 t=re.sub(r'\\\\(?:\[[^\]]*\])?',r' ',t)
 t=re.sub(r'\\(?:textbf|emph|textit|textrm|mathbf|mathit|MakeUppercase|large|Large|LARGE|Huge|huge|normalfont|small)\b','',t)
 t=t.replace('\\&','&').replace('\\ ', ' ').replace('{','').replace('}','')
 return re.sub(r'\s+',' ',t).strip()
groups=defaultdict(list)
for path in Path('tex-paths.txt').read_text().splitlines():
 if re.search(r'/(?:tectonic-cache|tooling|scientific-agent-skills|vendor|examples|templates|paper-templates|.pnpm|node_modules)/',path,re.I):continue
 p=Path(path)
 try:
  b=p.read_bytes();t=b[:150000].decode('utf8','replace')
 except OSError: continue
 m=next(((i,r.search(t[:32000])) for i,r in enumerate(rx) if r.search(t[:32000])),None)
 if not m:continue
 i,match=m
 if i==6 and not re.search(r'\\documentclass|\\input\{.*layout|blueprint/src|Exchange-Papers/source|Obelisk-Collected|obeli.*dropped',t[:1500]+' '+path,re.I):continue
 name=clean(brace(t,match.end()))
 if len(name)<5 or name.lower() in ('introduction','abstract','background','results','conclusion','discussion','appendix','methods','references'):continue
 if re.search(r'\b(?:cryptanalys|sha[- ]?256 attacks?|discrete logarithm|ecdlp|ffdhe|key recovery)\b',name,re.I):continue
 abstract=''
 a=re.search(r'\\begin\{abstract\}\s*(.*?)\s*\\end\{abstract\}',t,re.S)
 if a:abstract=clean(a.group(1))
 elif a:=re.search(r'\\opening\{[^{}]*\}\s*\{',t,re.S):abstract=clean(brace(t,a.end()))
 key=re.sub(r'[^a-z0-9]','',name.lower());groups[key].append([path,name,t.count('\n',0,match.start())+1,i,len(b),hashlib.sha256(b).hexdigest(),abstract[:1200]])
def order(x):
 p,n,ln,level,size,digest,abstract=x
 q=50 if '/Developer/dropped/' in p or '/archive/corpus/' in p else 10 if '/private/tmp/' in p or '/tmp/' in p else 4 if '/Developer/obelisk-v7-wt/' in p else 0
 return (q,level,not bool(abstract),-size,len(p))
with open('tex-titles.tsv','w',encoding='utf-8',newline='') as f:
 writer=csv.writer(f,delimiter='\t');writer.writerow(('source','title','line','signal_rank','bytes','sha256','synopsis_excerpt','paths','versions'))
 for k, group in sorted(groups.items(),key=lambda item:min(order(x) for x in item[1])):
  best=min(group,key=order);writer.writerow(best+[len(group),len({x[5] for x in group})])
with open('tex-versions.tsv','w',encoding='utf-8',newline='') as f:
 writer=csv.writer(f,delimiter='\t');writer.writerow(('title_key','sha256','source'))
 for k,group in sorted(groups.items()):
  for x in sorted(group,key=order):writer.writerow([k,x[5],x[0]])
print(len(groups),sum(len(g) for g in groups.values()))
