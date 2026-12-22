from pathlib import Path
import json,csv,collections,hashlib,re
P=Path('../obelisk-results-20261220')
def read(n):
 return list(csv.DictReader(open(P/(n+'.csv'),encoding='utf-8-sig')))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
a=read('register')
indices=json.loads(re.search(r'const shortlist=new Set\((\[.*?\])\)',(P/'template.html').read_text())[1])
assert len(indices)==len(set(indices))==57
man=a[:18]
assert [x['id'] for x in man]==[f'M{i:02}' for i in range(1,19)]
m={x['source']:x for x in read('sources')}
l=read('audit-match')
q=collections.defaultdict(list)
for x in l:
 p=Path(x['file']);q[x['id']].append((p.name,x['prior_status_and_match'],x['vacuity_flags'],sha(p)==x['sha256'] if p.exists() else None))
log=[]
for i in sorted(set(indices)|set(range(151))):
 x=a[i];k=x['id'];p=Path(x['source']);ref=m.get(str(p),{});ok=p.is_file()
 h=sha(p) if ok else ''
 log.append([i+1,k,k in [w['id'] for w in man],i in indices,x['title'],x['evidence'],x['scope'],str(p),x['line'],p.as_uri()+'#L'+x['line'],h,('match' if h==ref.get('sha256') else ('no historical hash' if not ref.get('sha256') else 'changed')) if h else 'unavailable',int(x['line'])<=len(p.read_bytes().splitlines()) if ok else False,' | '.join(f'{s} {g} {f} current match {b}' for s,g,f,b in q[k])])
with open('SourceChecks.csv','w',encoding='utf-8-sig') as f:csv.writer(f).writerows([['register data row','local id','manuscript','shortlist','title','register evidence','original caveat','file','line','link','current SHA-256','vs register','line within file','companion historical run and hash status']]+log)
print('Checks',len(log),collections.Counter(x[11] for x in log),[x[1] for x in log if x[11]!='match'],sum(x[3] for x in log),sum(x[2] for x in log))
print('lean',collections.Counter((b,g) for s,g,f,b in sum(q.values(),[])))
print('dependencies',[(x['id'],Path(x['source']).name) for x in man if re.search(r'\\(?:include|input)\{',Path(x['source']).read_text())])
seen=set()
with open('TexSources.csv','w') as f:
 w=csv.writer(f);w.writerow(['id','filename','uri','bytes','current SHA-256','old SHA-256 if recorded','comparison'])
 for x in man:
  todo=[Path(x['source'])]
  while todo:
   p=todo.pop()
   if p in seen:continue
   seen.add(p);h=sha(p);old=m.get(str(p),{}).get('sha256','')
   w.writerow([x['id'],p.name,p.as_uri(),p.stat().st_size,h,old,('match' if old==h else 'changed') if old else 'no historical hash'])
   for v in re.findall(r'\\(?:include|input)\{([^}]+)\}',p.read_text()):
    z=p.parent/v;todo.append(z if z.exists() else z.with_suffix('.tex'))
print('tex files',len(seen))
