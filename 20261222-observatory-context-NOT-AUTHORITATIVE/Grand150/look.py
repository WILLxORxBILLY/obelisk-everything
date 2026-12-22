import json,sys,re
for i in map(int,sys.argv[1:]):
 r=json.load(open('letta.json'))[i]
 a=[(j,x['kind'],x.get('text',''))for j,x in enumerate(map(json.loads,open(r['file'])),1)if x['kind']in ['user','assistant'] and not re.search(r'crypt|P vs NP|ML-KEM|ECDLP|sk-[\w-]{20}',x.get('text',''),re.I)]
 print(i,r['file'].split('/')[-2][:13],len(a))
 for j,k,s in a[:1]+a[-1:]:print(j,k,' '.join(s.split())[:170])
