from scans import *
from collections import defaultdict
old=list(map(json.loads,open('../full-scale-audit-2026-12-19/full_pass_results.jsonl')))
goal={r['sha256']:r['mod'] for r in old if r['mod'] in ['AdjointSewing','MomentumZeroFullTest','CarbonHelixProbe','SporadicSICs','SibsonMeasureGaussian']}
want=re.compile(rb'AdjointSewing|MomentumZeroFullTest|CarbonHelixProbe|SporadicSICs|SibsonMeasureGaussian')
def strings(obj):
 if isinstance(obj,dict):
  for k,v in obj.items():
   if k not in ['reasoning','encrypted_content','thinking']:yield from strings(v)
 elif isinstance(obj,list):
  for v in obj:yield from strings(v)
 elif isinstance(obj,str) and len(obj)>90:yield obj
f,w=rows('PriorReconstruction','thread_sha line event candidates target matched')
def test(txt):
 tried=0
 for data in [txt,txt.replace('\n+','\n')]:
  for head in re.finditer(r'(?m)^import (?:Mathlib|Obelisk|Lean)',data):
   if head.start()>10000:break
   part=data[head.start():];part=re.split(r'\n(?:\*\*\* End Patch|\*\*\* (?:Add|Update) File|EOF\b|LEAN\b|PY\b|```)',part,maxsplit=1)[0].rstrip()
   for rep in [part,part+'\n',part+'\n\n']:
    key=digest(rep.encode());tried+=1
    if key in goal:
     (base/'work'/(goal[key]+'-'+key[:12]+'.lean')).write_text(rep);return tried,key
   if tried>35:break
 return tried,''
for row in open('work/locations.tsv'):
 loc,p=row.strip().split('\t',1);p=P(p)
 if not re.search('2026-12-1[789]|2026/12/1[789]|2026-12-20|2026/12/20',str(p)) and not 1797465600<p.stat().st_mtime<1797876000:continue
 proc=None
 if p.suffix=='.zst':proc=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE);stream=proc.stdout
 else:stream=p.open('rb')
 for i,line in enumerate(stream,1):
  match=want.search(line)
  if not match:continue
  try:y=json.loads(line)
  except:continue
  if y.get('payload',{}).get('type','')=='reasoning':continue
  for t in strings(y):
   if '\nimport ' not in t and 'import Mathlib' not in t and 'import Obelisk' not in t:continue
   if excluded.search(t):continue
   n,k=test(t)
   if n:w.writerow([loc,i,y.get('type'),n,match[0].decode(),k])
 stream.close()
 if proc:proc.wait()
