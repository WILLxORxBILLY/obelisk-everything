import json
m=json.load(open('manifest.json'))
for k,s in m['sessions'].items():
 for f,n,h in s['sources'][-1:]:
  extra=[]
  for i,line in enumerate(open(f)):
   if i<n:continue
   r=json.loads(line);p=r['payload']
   if p.get('type')=='item_completed' and p['item']['type'] in ['AgentMessage','UserMessage']:
    item=p['item'];extra.append([item.get('phase',item['type']),r['ordinal'],item['content'][0].get('text','')[:85]])
  print(k,len(extra),extra[-5:])
