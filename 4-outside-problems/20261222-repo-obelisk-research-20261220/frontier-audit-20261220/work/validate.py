from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote,urlparse
from collections import Counter
import json,csv
class Checker(HTMLParser):
 def __init__(self):
  super().__init__();self.urls=[];self.ids=[];self.rows=[];self.math=0;self.inside=0
 def handle_starttag(self,tag,a):
  attrs=dict(a)
  if attrs.get('id'):self.ids.append(attrs['id'])
  if tag=='a' and 'href' in attrs:self.urls.append(attrs['href'])
  if tag=='table':self.inside+=1
  if self.inside==1:
   if tag=='tr':self.rows.append(0)
   if tag in ('td','th'):self.rows[-1]+=1
  if tag=='math':self.math+=1
p=Checker();p.feed(Path('index.html').read_text());p.close()
bad=[];external=[]
for u in p.urls:
 if u.startswith('#'):
  if u[1:] not in p.ids:bad.append(u)
 elif u.startswith('http'):external.append(u)
 else:
  path=Path(unquote(urlparse(u).path))
  if not path.exists():bad.append(u)
print('matrix table rows incl header',Counter(p.rows),'math elements',p.math,'links',len(p.urls),'distinct external link targets',len(set(external)),'broken anchors or local paths',len(bad))
for u in bad[:12]:print(u[:165])
print('forms',Counter(x['wave'] for x in csv.DictReader(open('Matrix.csv',encoding='utf-8-sig'))))
print('source hashes',Counter(r['vs register'] for r in csv.DictReader(open('SourceChecks.csv',encoding='utf-8-sig'))))
print('branch',Counter(r['verified'] for r in csv.DictReader(open('BranchChecks.csv'))))
print('possible ambiguous math',Path('index.html').read_text().count('OBEQ'))
assert p.rows==[12]*35 and not bad
