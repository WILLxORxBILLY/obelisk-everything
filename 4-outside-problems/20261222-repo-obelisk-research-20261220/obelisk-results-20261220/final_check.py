import csv,re,json
from pathlib import Path
from collections import Counter
from urllib.parse import unquote,urlparse
def table(p):return list(csv.DictReader(open(p+'.csv',encoding='utf-8-sig')))
r=table('register');files={x['source']:x for x in table('sources')}
a=table('heritage')
assert r[-1279:]==a
assert Counter(x['collection'] for x in a)['Original conjectures']==95
t=Path('index.html').read_text()
assert 'DATA_HERE' not in t and all(Path(p).exists() for p in re.findall('href="([A-Za-z0-9.-]+)"',t))
assert [row[:9] for row in json.JSONDecoder().raw_decode(t.split('const data=',1)[1])[0]]==[list(x.values()) for x in r]
print('Verified the displayed fields of all',len(r),'rows against register.csv.')
for name,count in [('Origins',232),('Third',167),('Guide',16),('Priority',30),('Acquisition',0)]:
 s=Path(name+'.md').read_text()
 n=len(re.findall(r'(?m)^## \d+ · ' if name=='Guide' else '(?m)^### ',s))
 assert n==count,(name,n,count)
 links=re.findall(r'\]\((file://[^) ]*)\)',s)
 for link in links:
  u=urlparse(link);f=unquote(u.path)
  if f not in files:assert Path(f).is_file(),f
  elif u.fragment.startswith('L'):assert int(u.fragment[1:])<=int(files[f]['lines']),f
 print(name,n,'headings and',len(links),'file links checked.')
for i in [1,2,3,4,5]:
 assert 'HY'+str(i) in {x['id'] for x in a}
print('All five October hypotheses present.')
