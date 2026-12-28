from importing import *
from collections import defaultdict
seeds=defaultdict(list)
for p in list(Path('../frontier-audit-20261220/field').glob('*.md'))+list(Path('notes').glob('*.md')):
 for id in set(re.findall(r'\b[012]\d[01]\d\.\d{4,5}',p.read_text())):
  if len(id)==10 and id>'2612.99999':continue
  seeds[id].append(p.stem)
keys=[r['arxiv'] for r in csv.DictReader(open('Cited2.csv')) if not r['OpenAlex']]
records={}
def batch(seq,n=50):return [seq[i:i+n] for i in range(0,len(seq),n)]
def search(f,sel,page=1):
 url='https://api.openalex.org/works?'+u.urlencode({'filter':f,'select':sel,'per_page':100,'page':page})
 t,status=get(url);time.sleep(.65)
 try:
  j=json.loads(t);ct=j['meta']['count'];print(status,ct,len(j['results']),j['meta'].get('cost_usd'),url[:65],flush=True);return ct,j['results']
 except:print(status,t[:85],flush=True);return 0,[]
with open('Cited3.csv','w') as f,open('Citing3.csv','w') as o:
 w=csv.writer(f);w.writerow(['arxiv','dossiers','OpenAlex','cited','source']);v=csv.writer(o);v.writerow(['OpenAlex','doi','date','title','seeds'])
 for b in batch(keys,10):
  _,rr=search('doi:'+'|'.join('10.48550/arxiv.'+i for i in b),'id,title,doi,cited_by_count,locations')
  for r in rr:
   for location in r['locations']:
    for i in re.findall(r'\b[012]\d[01]\d\.\d{4,5}',str(location)):
     if i in b:records[i]=r
   if "arxiv." not in r["doi"].lower():continue
   records[r['doi'].rsplit('.',2)[-2]+'.'+r['doi'].rsplit('.',1)[-1]]=r
 for i in keys:
  r=records.get(i,{});w.writerow([i,' '.join(seeds[i]),r.get('id'),r.get('cited_by_count'),r.get('title')])
 refs={r['id'].split('/')[-1]:k for k,r in records.items()};f.flush()
 for b in batch(sorted(refs,key=lambda k:-int(refs[k].replace('.',''))),10):
  for p in range(1,21):
   n,rr=search('cites:'+'|'.join(b)+',from_publication_date:2025-01-01,to_publication_date:2026-12-20','id,doi,title,publication_date,referenced_works',p)
   for r in rr:v.writerow([r['id'],r.get('doi'),r['publication_date'],r['title'],' '.join(refs[j.split('/')[-1]] for j in r.get('referenced_works',[]) if j.split('/')[-1] in refs)])
   o.flush()
   if n<=100*p:break
