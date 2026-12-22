import json,itertools,collections,re
for k,m in json.load(open('data/manifest.json'))['threads'].items():
 a=[z for t in json.load(open('data/'+k+'.json')) for z in t]
 c=collections.Counter();missing=[];pools={x['text'].strip() for x in a}
 for f,n,h in m['sources']:
  for line in itertools.islice(open(f),n):
   z=json.loads(line)
   p=z['payload']
   if z['type']=='response_item' and p.get('type')=='message' and p['role'] in ['user','assistant']:
    s='\n'.join(v.get('text','') for v in p['content']).strip()
    c[p['role'],s in pools]+=1
    if s not in pools:missing.append((p['role'],s[:45]));c['tail only']+=int(s.split('<oai-mem-citation>')[0].strip() in pools)
 print(k,c)
