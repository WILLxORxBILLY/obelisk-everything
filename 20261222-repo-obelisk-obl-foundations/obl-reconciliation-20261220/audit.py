"""Independent evaluation of the executable prefix of each Store program, then evidence and address checks."""
import json,sqlite3,csv,re,hashlib,itertools,collections,html.parser,urllib.parse
from pathlib import Path
D=Path(__file__).resolve().parent
def digest(f):return hashlib.sha256((D/f).read_bytes()).hexdigest()
def get(path):return json.loads((D/path).read_bytes())
def same(v,w):return all((a==b)==(x==y) for (a,x),(b,y) in itertools.combinations(zip(v,w),2))
def ranks(r):return [r.index(x) for x in r] # equality only
def ordered(r):
 symbols=[]
 for x in r:
  if x not in symbols:symbols.append(x)
 return [symbols.index(x) for x in r]
def run(s,model,p):
 f='proof/stores/'+s['file'];assert digest(f)==s['sha256']
 n=model['n'];names=s['available'];labels=s['release']
 assert sorted(j for g in labels for j in g['readers'])==list(range(len(p['demands'])))
 values=model['values']
 vec=lambda expr:list(zip(*(v for k in re.findall(r'[a-zA-Z_][a-zA-Z_0-9]*',expr)for v in values[k])))
 def readnum(xs):return [sum(y<<i for i,y in enumerate(row)) for row in zip(*xs)]
 # Reverse Polish evaluation, no access to Python emitter, JS, Rust, or Lean translation.
 env={};source={};dep={};observed=set()
 for line in (D/f).read_text().splitlines()[1:]:
  if line.startswith('read view0 '):break
  name,rhs=line[5:].split(' = ');assert name not in env
  if rhs.startswith('['):
   col=json.loads(rhs);assert len(col)==n and set(col)<={0,1}
   if name=='unit':assert set(col)=={1}
   else:
    i,b=map(int,re.fullmatch(r'in(\d+)b(\d+)',name).groups());field=names[i]
    observed.add(field)
    assert col==[z>>b&1 for z in ordered(vec(field))]
   used={name}
  else:
   stack=[];used=set()
   tokens=re.findall(r'\w+|[(),]',rhs);assert ''.join(tokens)==rhs
   for t in tokens:
    if t in ('(',','):continue
    if t in ('other','change'):stack.append(t)
    elif t==')':
     b,a,op=stack.pop(),stack.pop(),stack.pop();assert op in ('other','change')
     stack.append([int(x!=y) if op=='other' else x*y for x,y in zip(a,b)])
    else:used.update(dep[t]);stack.append(env[t])
   assert len(stack)==1;col=stack[0]
  env[name]=col
  dep[name]={name} if name.startswith('store') else used
  if name.startswith('out'):assert all(v=='unit' or v.startswith('store') for v in used)
 assert observed==set(s['jointMinimum'])
 state=readnum([env['store'+str(b)] for b in range((s['count']-1).bit_length())])
 assert state==s['store'] and len(set(state))==s['count']
 for h,g in enumerate(labels):
  label=readnum([env[f'out{h}b{b}']for b in range(g['bits'])])
  assert label==g['label']
  for j in g['readers']:
   a,b=[vec(e)for e in p['demands'][j]]
   for i,k in itertools.combinations(range(n),2):
    if a[i]==a[k]:assert (b[i]==b[k])==(label[i]==label[k])
 # Enumerate all smaller subsets. A counterpair must remain for each.
 for k in range(len(observed)):
  for fields in itertools.combinations(names,k):
   assert any(state[i]!=state[j] and all(vec(f)[i]==vec(f)[j] for f in fields) for i,j in itertools.combinations(range(n),2))
 return n
models=get('proof/cards.json');study=get('proof/storage.json');pr=get('proof/privacy.json')['studies']
assert len(study)==len(pr)==len(models)==62
total=sum(run(*t) for t in zip(study,models,pr))
logs={}
for f,k in [('Release',4),('Repairs',9),('check',766),('tables',24),('handoff',350),('encoders',97),('storage',542)]:
 lines=(D/'proof'/(f+'.log')).read_text().splitlines()
 assert len(lines)==k and all('axioms' in z and not any(t in z for t in ['sorryAx','error:','nativeDecide']) for z in lines)
 logs[f]=k
for i,x in enumerate(models,1):
 assert digest('../BlindSpots62/models/'+str(i)+'.obl')==x['digest']
for x in get('proof/handoff.json'):assert digest('proof/offers/'+x['program'])==x['sha256']
for x in get('proof/encoders.json'):assert digest('proof/encoders/'+x['file'])==x['sha256']
for x in get('proof/repair.json')['checks']:assert digest('proof/repairs/'+x['path'])==x['sha256']
assert set(get('graph.json')['checks']['right6'])=={'granted transfer','accepted revision','process restore','worked continuation','design recommendation'}
p=sqlite3.connect((D/'graph.sqlite').as_uri()+'?mode=ro&immutable=1',uri=True)
assert [p.execute('select count(*) from '+k).fetchone()[0] for k in ('object','operand')]==get('graph.json')['total']
assert p.execute('pragma integrity_check').fetchone()==('ok',) and not p.execute('pragma foreign_key_check').fetchall()
assert len(list(csv.DictReader(open(D/'Residuals.tsv'),delimiter='\t')))==99
a=(D/'Decisions.md').read_text()
assert len(set(re.findall(r'\bO(?:F|\d+)\.\d+',a)))==33
for d in get('grounds.json'):
 for x in d['grounds']:
  if x['file']:assert (D/x['file']).exists(),x
for r in get('../obl-settlement-20261220/bridge/links.json')['programs']:
 assert (D.parent/'house-29203/network/meaning'/r['path']).exists()
 assert (D.parent/'obl-settlement-20261220/bridge'/(r['module']+'.lean')).exists()
class Links(html.parser.HTMLParser):
 def __init__(self):
  super().__init__();self.paths=set()
 def handle_starttag(self,tag,attrs):
  if tag=='a':
   url=urllib.parse.urlparse(dict(attrs).get('href',''))
   if url.scheme in ('file','') and url.path:self.paths.add(D/urllib.parse.unquote(url.path))
links=Links();links.feed((D/'index.html').read_text());miss=[str(p) for p in links.paths if not p.exists()]
assert not miss,miss
print(dict(stores=len(study),worlds=total,groups=sum(len(s['release'])for s in study),axiom_reports=logs,links=len(links.paths),unresolved=miss))

