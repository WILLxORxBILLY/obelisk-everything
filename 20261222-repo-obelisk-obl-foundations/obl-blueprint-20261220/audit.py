"""Read-only cross-check of the saved Observatory. No engine, theorem prover or fixture invoked."""
import hashlib,json,sqlite3,zlib,base64,collections as C, pathlib, re
P=pathlib.Path
N=P(__file__).resolve().parent.parent/'house-29203/network'
def sha(b):return hashlib.sha256(b).hexdigest()
def get(s):return json.loads((N/s).read_bytes())
def db(s):return sqlite3.connect((N/s).as_uri()+'?mode=ro&immutable=1',uri=True)
def unpack(s):return zlib.decompress(base64.b64decode(s))
G=get('graph.json');R=get('meaning/registry.json');nodes=G['nodes'];edges=G['edges'];a=G['audit']
S={'snapshot':a['planThrough'],'artifacts':{s:sha((N/s).read_bytes()) for s in ['graph.json','meaning/registry.json','capture.db','formal/proofs.db','formal/contract/Record.obl','formal/contract/Link.obl','meaning/obligations/result.json']}}
rec=C.Counter(); test=C.defaultdict(list); counts=C.Counter()
for k,v in nodes.items():
 assert len(v)>5 and 0<=v[5]<32
def native(k):return (nodes[k][5]&11)==3
def kernel(k):return (nodes[k][5]&13)==5
for u,v,label,m,c in edges:
 assert u in nodes and v in nodes
 if m=='obl':
  assert v=='rule.Record' and label=='record case'
  rec[u]+=1
 if label.startswith('native test · '):test[u].append((v,label))
 assert c==int(native(u))+2*kernel(v)+8*bool((nodes[u][5]|nodes[v][5])&8 or m in ('open','limit'))
 counts[m]+=1
assert rec==C.Counter(nodes.keys())
assert G['obl']['graph']['target']=='rule.Link' and unpack(G['obl']['graph']['cases'])==bytes(e[4] for e in edges)
streams={}
for sg in ['formal','network']:
 streams[sg]={}
 for k,r in G['obl'][sg]['streams'].items():
  b=unpack(r['cases']);assert len(b)==r['count'] and max(b,default=0)<{'rule.Record':32,'rule.Link':16}[r['target']]
  streams[sg][k]=len(b)
S.update(nodes=len(nodes),edges=len(edges),edge_types=counts,map_aligned=sum(e[4]==7 for e in edges),streams=streams)
D=db('capture.db');F=db('formal/proofs.db')
cross=C.Counter(); distinct=set(); programs={}; hits=[]; n=0
for p,e in R['programs'].items():
 b=(N/'meaning'/p).read_bytes()
 assert sha(b)==e['sha256']
 n+=len(re.findall(rb'^\s*(?:prove|refute)\s+',b,re.M))
 row=F.execute('select state from run where digest=?',(sha(b),)).fetchone()
 if row:hits.append([p,row[0]])
for i,e in enumerate(R['cases']):
 row=D.execute("select text from version where uid=? and digest=?",(e['uid'],e['digest'])).fetchone()
 assert row and zlib.decompress(row[0]).decode()[e['start']:e['end']]==e['claim']
 distinct.add((e['uid'],e['digest'],e['start'],e['end']))
 p=e['path'];cross[(e['status'],bool(p))]+=1
 if p:
  meta=R['programs'][p];key='asset.'+sha(('network/meaning/'+p).encode())[:22]
  assert nodes[key][2]==meta['sha256'] and test['span.'+str(i)]==[(key,'native test · '+meta['receipt'][:12])]
 else:assert not test['span.'+str(i)]
assert n==R['judgments']
S.update(entries=len(R['cases']),unique_spans=len(distinct),programs=len(R['programs']),judgment_lines=n,registry_programs_found_by_full_digest_in_formal_runs=hits,cross={s+' '+('with program' if b else 'no program'):v for (s,b),v in sorted(cross.items())})
Q="""select a.a,a.b,j.fid,r.digest,t.fid,t.short,r.state,g.code,b.code
 from arc a join item j on a.a=j.id join item t on a.b=t.id join run r on r.fid=j.fid
 join grounding g on g.id=a.a join grounding b on b.id=a.b where a.r='judgment to generated theorem'"""
pairs=list(F.execute(Q));aligned=[r for r in pairs if (r[7]&11)==3 and (r[8]&13)==5]
for j,t,f,d,h,name,st,*_ in aligned:
 meta=get('formal/native/'+d+'.json');idx=int(j.split('.j')[1])
 assert meta['valid'] and meta['source']==d and h=='f'+meta['emitted'][:22]+'lean' and name.startswith('j_'+str(idx)+'_')
 assert sha((N/'formal/native'/(d+'.lean')).read_bytes())==meta['emitted']
 assert meta['judgments'][idx][0]==idx and meta['judgments'][idx][-1]
S['formal']={'links':len(pairs),'aligned':len(aligned),'distinct_judgments':len(set(r[0] for r in aligned)),'distinct_targets':len(set(r[1] for r in aligned)),'source_units':len(set(r[2] for r in aligned)),'status':C.Counter(r[6] for r in aligned),'all_run_statuses':dict(F.execute('select state,count(*) from run group by state'))}
O=get('meaning/obligations/result.json')
S['audit_rows']=C.Counter((j[3],j[5],j[6]).__str__() for v in O['units'] for j in v['judgments'])
S['unsatisfied']=[(F.execute('select main from file where fid=?',(v['fid'],)).fetchone()[0],j) for v in O['units'] for j in v['judgments'] if not j[6]]
print(json.dumps(S,indent=2,sort_keys=True,ensure_ascii=False))
