from sweep import *
import collections
for k in json.load(open('work/urltable.json')):
 p=Path('work/'+k+'.html')
 if p.exists():
  t=p.read_text();print(k,len(t),collections.Counter(re.findall(r'<(\w+)[\s>]',t)).most_common(7))
  m=re.search(r'\b(Q|q)uantum',t)
  if m:print(t[m.start()-70:m.end()+75].replace('\n',' '))
  if k=='ISIT':print([l for l in re.findall('href="([^"]+)"',t) if 'program' in l or 'pdf' in l][-8:])
