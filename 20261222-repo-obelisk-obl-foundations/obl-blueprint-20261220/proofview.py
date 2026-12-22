"""Read-only study of archived program / declaration joins. No execution of inputs."""
from pathlib import Path
import re,sqlite3,hashlib,json,gzip,zlib,collections
P=Path(__file__).resolve().parent
N=P.parent/'house-29203/network'
F=N/'formal'
def sha(b):return hashlib.sha256(b).hexdigest()
def canon(d):return json.dumps(d,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()
def db(path):return sqlite3.connect(path.as_uri()+'?mode=ro&immutable=1',uri=True)
# Preserve string and integer spellings. Remove space/comments outside string tokens.
lex=re.compile(rb'\s+|(?:\#|//)[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|[a-zA-Z_][a-zA-Z_0-9]*|-?\d+|[][=;,(){}]',re.S)
def tokens(b):
 a=lex.findall(b)
 assert b''.join(a)==b
 return tuple(t for t in a if not t.isspace() and not t.startswith((b'#',b'//',b'/*')))
def omit_model(t):
 return (t[0],*t[2:]) if t and t[0]==b'model' else t
def shape(t):
 # Candidate finder only. Renames all identifiers except keywords and calls in first-use order.
 reserved=set(b'model case port line word bit read prove refute compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive build encode reuse reversible decide'.split())
 d={}
 return tuple(d.setdefault(k,len(d)) if re.fullmatch(rb'[a-zA-Z_][a-zA-Z_0-9]*',k) and k not in reserved else k for k in t)
r=json.loads((N/'meaning/registry.json').read_bytes())
reg={p:tokens((N/'meaning'/p).read_bytes()) for p in r['programs']}
s=db(F/'proofs.db');c=db(P/'evidence.sqlite')
raw={};formal={};titles={};show=[]
for digest,path,b,state in s.execute("select digest,main,body,state from file join run using(fid) order by main"):
 body=zlib.decompress(b)
 assert sha(body)==digest
 raw[digest]=body;formal[digest]=tokens(body);titles[digest]=(path,state)
for func in [tuple,omit_model,shape]:
 idx=collections.defaultdict(list)
 for h,t in formal.items():idx[func(t)].append(h)
 hits={p:[titles[h] for h in idx[func(k)]] for p,k in reg.items() if func(k) in idx}
 show.append([func.__name__,len(hits),hits])
print('screen',[(i,j) for i,j,_ in show]);print(str(show[-1])[:900])
rows=c.execute("""select substr(a.subject,8),j.facts,d.facts,d.caption,assessment.verdict,a.relation_id
from steps a join steps b using(relation_id) join object j on j.id=b.subject
join object d on d.id=a.result join assessment on assessment.subject=a.relation_id
where a.predicate='aligned' and a.role='program' and b.role='command' order by 1,2,3""")
out={};same=collections.defaultdict(list);captions=collections.defaultdict(set);cmdcount=collections.Counter()
for h,a,b,name,flag,rel in rows:
 path,state=titles[h]
 assert flag==state
 j=json.loads(a);d=json.loads(b)
 idx,mode,op,verdict,ok=j['command']
 if h not in out:
  p=Path(path)
  assert sha(p.read_bytes())==h
  lean=(F/'native'/(h+'.lean')).read_bytes();lines=lean.decode().splitlines()
  unit=json.loads((F/'native'/(h+'.json')).read_bytes())
  receipt=json.loads(gzip.decompress((F/'native'/(h+'.receipt.gz')).read_bytes()))
  assert sha(canon(receipt['payload']))==receipt['sha256']==unit['receipt']
  assert receipt['payload']['input']['source_sha256']==h==unit['source']
  assert d['emitted']==unit['emitted']==sha(lean)
  out[h]=dict(name=p.name,path=path,state=state,emitted=d['emitted'],receipt=unit['receipt'],links=[])
  same[d['emitted']].append(h)
  out[h]['total']=len(unit['judgments'])
 jdg=receipt['payload']['result']['judgments'][idx]
 assert [jdg[k] for k in ['index','mode','head','verdict','satisfied']]==j['command']
 assert d['emitted']==out[h]['emitted']
 src=raw[h].decode().splitlines()[j['line']-1].strip()
 assert name.split('.')[-1] in lines[d['line']-1],(name,lines[d['line']-1])
 ax=dict(unit['ax']).get(name)
 captions[name].add((d['emitted'],d['line']))
 cmdcount[(h,idx)]+=1
 out[h]['links'].append([idx,j['line'],src,verdict,d['line'],name,ax,rel])
for v in out.values():v['links'].sort(key=lambda t:(t[0],t[4]))
check={'screen':show,'distinct_sources':len(out),'distinct_emitted':len(same),
 'shared_emissions':{k:v for k,v in same.items() if len(v)>1},
 'captions_with_multiple_locations':len([1 for v in captions.values() if len(v)>1]),
 'targets_per_command':dict(sorted(collections.Counter(cmdcount.values()).items())),
 'links':sum(cmdcount.values()),'commands':len(cmdcount),
 'unmapped_axiom_entry':sum(row[6] is None for v in out.values() for row in v['links'])}
print({k:v for k,v in check.items() if k!='screen'})
assert check['links']==684 and len(out)==124 and sum(map(len,captions.values()))==679
(P/'proof-checks.json').write_text(json.dumps(check,ensure_ascii=False,indent=2)+'\n')
(P/'proof-links.json').write_bytes(canon(out))
