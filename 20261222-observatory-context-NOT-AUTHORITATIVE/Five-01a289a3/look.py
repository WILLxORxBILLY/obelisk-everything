import json,sys
for k in sys.argv[1:]:
 for j,t in enumerate(json.load(open('source/'+k+'.json')),1):
  print(f'{k}{j:03}',t[0]['o'],t[-1]['o'],''.join(r['role'] for r in t),sum(len(r['text']) for r in t),' '.join(t[0]['text'].split())[:90],'=>',' '.join(t[-1]['text'].split())[:110])
