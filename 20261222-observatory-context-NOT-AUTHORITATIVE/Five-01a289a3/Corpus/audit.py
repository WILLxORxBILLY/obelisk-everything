from pathlib import Path
from collections import Counter
import json,re,csv,hashlib
s=Path('Book.html').read_text()
d=json.loads(s.split('const D=')[1].split(';\nconst $=')[0])
n=0
for k,x in d['docs'].items():
 assert not re.search(r'[\x00-\x08\x0b-\x1f]',x['body']),k
 for i,l in enumerate(x['body'].splitlines(),1):
  if l.count('$')%2: print('check delimiters',k,i,l[:65])
 for tag in re.findall(r'\]\(#book/([^)/]+)',x['body']):assert tag in d['docs'],(k,tag)
for t,rs in d['turns'].items():
 for z in rs:
  if z['role']!='A':continue
  a=[p for p in d['excerpts'] if p['id']==t and p['o']==z['o']]
  raw=z['text']
  back=''.join(raw[p['a']:p['b']] for p in a)
  assert raw.strip()==back.strip(),(t,z['o'])
  n+=1
print('answers checked',n,len(d['excerpts']))
print('media',Counter(u['type'] for u in d['models'].values()))
print('sources',Counter(i.split('.')[-1] for i in d['files']))
print('editorial',sum(len(u['body'].split()) for k,u in d['docs'].items() if k.startswith(('Main','Proof','Joint'))))
print('historical direct',sum(bool(f['direct']) for f in d['files'].values()))
print('links',Counter(i['entry'] for i in csv.DictReader(open('Artifacts.tsv'),delimiter='\t')))
print('mentions',len(set(t for u in d['outline'] for t in u['refs'])))
