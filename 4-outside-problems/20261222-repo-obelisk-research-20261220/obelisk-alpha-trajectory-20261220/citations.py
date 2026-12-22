import subprocess,json,time,pathlib
def get(k,*params):
 path=pathlib.Path(f'sources/oa{k}.json')
 if not path.exists():
  a=subprocess.run(['python3','/Users/will/.codex/skills/literature-review/scripts/scholarly.py','openalex','works',*[t for p in params for t in ('--param',p)]],capture_output=True)
  print(k,params,a.returncode,a.stdout[:130],flush=True);path.write_bytes(a.stdout);time.sleep(1.1)
 r=json.loads(path.read_text())
 if not 'data' in r or 'results' not in r['data']:raise SystemExit(1)
 return r['data']['results']
for i,t in enumerate(['A Local Characterization for Wyner Common Information','Optimal lower bounds for quantum automata and random access codes','On the Nuclear Norm and the Singular Value Decomposition of Tensors','Quantum soft-covering lemma with applications to rate-distortion coding','Compression of sources of probability distributions and density operators']):
 d=get(str(i),'filter=title.search:'+t,'select=id,doi,title,cited_by_count,publication_year','per_page=6')
 if d:
  h=max(d,key=lambda v:v['cited_by_count']); print(h)
  r=get(str(i)+'cite','filter=cites:'+h['id'].split('/')[-1]+',from_publication_date:2020-01-01','sort=publication_date:desc','select=id,doi,title,publication_year','per_page=100');print('citers',len(r))
