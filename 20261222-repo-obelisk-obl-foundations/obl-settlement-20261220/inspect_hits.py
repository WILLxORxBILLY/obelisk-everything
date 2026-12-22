from widen import *
import sys
priority,roles,old=sys.argv[1:4]
seq=collections.defaultdict(dict)
for r in csv.DictReader(open('expanded.tsv'),delimiter='\t'):
 if re.search(priority,r['concepts']) and re.search(roles,r['role']) and r['previousMatch'] in old:seq[P(r['file'])][int(r['line'])]=r
seen=set()
for path,idx in seq.items():
 z=subprocess.Popen(['zstd','-qdc',str(path)],stdout=subprocess.PIPE) if path.suffix=='.zst' else None
 with z.stdout if z else open(path,'rb') as f:
  for k,l in enumerate(f,1):
   if k not in idx:continue
   r=idx[k]
   if r['hash'] in seen:continue
   seen.add(r['hash'])
   a=json.loads(l);p=a.get('payload') if a.get('type')=='response_item' else a.get('message',{})
   v=p.get('content','');t=' '.join(z.get('text','') for z in v if isinstance(z,dict) and z.get('type') in ('input_text','output_text','text')) if isinstance(v,list) else v
   if re.search(r"cryptograph|cryptanal|semiprime|ecd[hlp]|private key|access token|password|api_key|[Pp] [Vv][Ss] [Nn][Pp]",t,re.I):continue
   for typ in r['concepts'].split(','):
    if not re.search(priority,typ):continue
    m=patterns[typ].search(t)
    print(path.name[28:36] if path.name.startswith('rollout') else path.name[:8],k,r['role'][0],len(t),t[max(0,m.start()-78):m.end()+102].replace('\n',' '))
    break
 if z:z.wait()

