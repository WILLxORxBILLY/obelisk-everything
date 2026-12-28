from pathlib import Path
import json,re,csv,hashlib,subprocess
from urllib.parse import unquote
m=json.load(open('data/manifest.json'))
t=list(csv.DictReader(open('Turns.tsv'),delimiter='\t'))
assert sum(int(i['bodies']) for i in t)==2308 and len(t)==274
for key,v in m['threads'].items():
 a=json.load(open('data/'+key+'.json'))
 assert len(a)==v['entries'] and sum(map(len,a))==v['messages']
 assert all(r['id']==key+str(i).zfill(3) and int(r['bodies'])==len(a[i-1]) for i,r in enumerate((x for x in t if x['id'][0]==key),1))
for f in Path('receipts').glob('*.json'):
 d=json.load(open(f))
 b=subprocess.check_output(['../../obelisk-core/obelisk','run'],input=json.dumps(d['request']).encode())
 assert json.loads(b)==d['result']
s=Path('Reader.html').read_text()
assert 'KATEXMARK' not in s and 'katex-error' not in s
for link in re.findall(r'href="([^"]+)"',s):
 if link.startswith('#'):assert 'id="'+link[1:]+'"' in s,link
 elif '://' not in link:assert Path(unquote(link.split('#')[0])).exists(),link
print('PASS',len(t),sum(int(i['bodies']) for i in t),len(list(Path('receipts').glob('*.json'))),s.count('class="katex"'))
with open('SHA256SUMS','w') as out:
 for p in sorted(Path('.').rglob('*')):
  if p.is_file() and p.name!='SHA256SUMS':print(hashlib.sha256(p.read_bytes()).hexdigest(),p,sep="  ",file=out)
