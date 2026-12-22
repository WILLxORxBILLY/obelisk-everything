import json,csv,hashlib,re,os,collections
from pathlib import Path
def load(n):return json.load(open('data/'+n+'.json'))
d=json.loads(Path('../Corpus/Book.html').read_text().split('const D=')[1].split(';\nconst $=')[0])
d['ledger']=load('ledger');d['meta']=load('manifest')
for k in d['meta']['threads']:
 for i,t in enumerate(load(k),1):assert d['turns'][f'{k}{i:03}']==t
a=list(csv.DictReader(open('Recovered.tsv'),delimiter='\t'))
def fix(p):return p if p.startswith(('/','../','#','http','file:','codex:')) else '../Corpus/'+p
def sub(s):return re.sub(r'\]\(([^)\n]+)\)',lambda m:']('+fix(m[1])+')',s)
for z in d['docs'].values():z.update(path=fix(z['path']),body=sub(z['body']))
for z in d['files'].values():z['stored']=fix(z['stored'])
d['models']=load('media')
for i,r in enumerate(a):
 if not r['file']:continue
 path=Path(r['file']);b=path.read_bytes()
 assert hashlib.sha256(b).hexdigest()==r['sha256']
 ext=r['extension'];ids=r['turns'].split()
 if ext in ('.svg','.glb','.pdf'):
  d['models'].setdefault(str(path.resolve()),dict(type=ext,label='Archive · '+r['member'],turns=ids))
 if ext not in ('.md','.tex','.lean','.pdf'):continue
 key=r['sha256'][:12]+ext
 s=b.decode() if ext!='.pdf' else ''
 title=next((l.strip('# ')[:132] for l in s.splitlines() if l.startswith('# ')),r['member'].split('/')[-1])
 d['files'][key]=dict(title=title,sha=r['sha256'],paths=[r['archive']+' → '+r['member']],turns=ids,direct=[],stored=str(path),bytes=len(b),body=s)
 for j,line in enumerate(s.splitlines(),1):
  if ext=='.lean':
   m=re.match(r'^\s*(?:private |noncomputable |protected )*(theorem|lemma|def|structure|inductive|abbrev|class)\s+([^\s:(]+)',line)
   if m:d['index']['decls'].append([key,j,m[1],m[2],line[:300],r['turns']])
  elif re.match('^#{1,6} ',line):d['index']['sections'].append([key,j,line.strip('# ')[:220],r['turns']])
d['archives']=a
entries=[('Whole','The synthesis'),('Optics','From triple overlap to focusing'),('Design','From one parity to a schedule'),('Law','Exact sharing between experiments')]
entries+=[('chapters/'+k,title) for k,title in zip('OJPXBC',['Otherness','Joint records','Prior art','COPY','One bit','CLOCK'])]
entries+=[('joins/'+k,k) for k in ['Algebra','Probability','Physics']]+[('Audit','Sources and limits')]
new={};outline=[]
for n,title in entries:
 f=Path(n+'.md')
 if not f.exists():continue
 key='New'+f.stem;part='Further proofs' if '/' in n else 'Reconstruction'
 def link(m):
  q=m[1].strip("<>")
  if q.startswith('archive/'):
   i=int(q[8:]);q='#file/'+a[i]['sha256'][:12]+a[i]['extension']
  elif not q.startswith(('#','http','file:','codex:')):q=os.path.relpath(f.parent/q)
  return ']('+q+')'
 body=re.sub(r'\]\(([^)\n]+)\)',link,f.read_text())
 new[key]=dict(path=str(f),title=title,part=part,body=body)
 hh=list(re.finditer(r'^#{2,3} (.+)',body,re.M))
 for j,h in enumerate(hh):
  end=hh[j+1].start() if j+1<len(hh) else len(body);refs=set()
  for k,i,b,l in re.findall(r'\b([JOCBPX])(\d{3})(?:[–—-]([JOCBPX]?)(\d{3}))?\b',body[h.start():end]):
   if not b or b==k:
    refs.update(f'{k}{ii:03}' for ii in range(int(i),int(l or i)+1) if f'{k}{ii:03}' in d['turns'])
  outline.append(dict(k=key,j=j,h=h[1],refs=sorted(refs),start=h.start(),end=end,part=part))
d['docs']={**new,**d['docs']};d['outline']=outline+d['outline']
print(len(d['docs']),sum(len(x['body'].split()) for x in d['docs'].values()),len(d['files']),len(d['models']),len(d['index']['decls']))
Path('data/files.json').write_text(json.dumps({k:{i:v for i,v in x.items() if i!='body'} for k,x in d['files'].items()}))
Path('Book.html').write_text(Path('book.in').read_text().replace('CODEHERE',Path('app.js').read_text()).replace('DATAHERE',json.dumps(d,separators=(',',':'),ensure_ascii=False).replace('<',r'\u003c')))
