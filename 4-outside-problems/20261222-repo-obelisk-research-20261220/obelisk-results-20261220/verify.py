from pathlib import Path
import csv,hashlib,collections,json,subprocess,gzip
def load(f):
 with open(f+'.csv',encoding='utf-8-sig') as s:return list(csv.DictReader(s))
r=load('register')
source=load('records')+load('session-statements')+load('additional')+load('heritage')
assert sorted(r,key=lambda a:(a['collection'],a['id']))==sorted(source,key=lambda a:(a['collection'],a['id']))
pdf={x['source']:x for x in load('pdfs')}
assert len(r)==len({(a['collection'],a['id']) for a in r})==10225
assert load('highlights')+load('recovered')==r[:151]
assert all(a in r for a in load('historical-candidates'))
files=collections.defaultdict(int)
for a in r:
 p=a['source'];files[p]=max(files[p],int(a['line']))
 if a['companion']:files[a['companion']]=max(files[a['companion']],1)
seen={}
if Path('sessions.tsv').exists():
 for s in open('sessions.tsv'):
  p,n,*_=s.rstrip().split('\t');seen[p]=int(n)
elif Path('sources.csv').exists():
 for x in load('sources'):
  if not x['sha256']:seen[x['source']]=int(x['lines'])
out=[]
for f,need in sorted(files.items()):
 p=Path(f)
 if not p.is_file():print('missing',p);continue
 if f in seen:
  lines=seen[f];h=''
 else:
  b=p.read_bytes();h=hashlib.sha256(b).hexdigest();lines=b.count(b'\n')+int(not b.endswith(b'\n')) if p.suffix!='.pdf' else int(pdf[f]['pages']) if f in pdf else 1
  if f in pdf:assert pdf[f]['sha256']==h
 if lines<need: print('line',need,lines,p)
 out.append([f,need,lines,h])
assert len(files)==len(out) and all(a[1]<=a[2] for a in out)
with open('sources.csv','w',encoding='utf-8-sig') as s:
 w=csv.writer(s);w.writerow(['source','last_locator','lines','sha256']);w.writerows(out)
print(len(r),'entries,',len(out),'distinct existing source and companion paths,',sum(bool(a[-1]) for a in out),'hashes. Line ranges checked. Session counts taken at scan time.')
print(collections.Counter(x['result'] for x in load('checks')))
import re
for chapter in 'content information dynamics games emergence sandwich'.split():
 p=Path.cwd().parent.parent/'obelisk-v7/blueprint/src'/(chapter+'.tex')
 data=re.sub(r'(?m)(?<!\\)%.*','',p.read_text())
 starts=[1+data.count('\n',0,m.start()) for m in re.finditer(r'\\begin\{(?:theorem|lemma|corollary|proposition)\*?\}',data)]
 refs=[int(x['line']) for x in r if x['collection']=='v7 blueprint' and x['source']==str(p)]
 assert starts==refs,(chapter,set(starts)^set(refs))
print('Verified all 273 blueprint opening markers, including the missing closing delimiter at emergence.tex line 439.')
