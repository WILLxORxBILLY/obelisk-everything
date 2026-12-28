import json,subprocess,sys
for a in json.load(open('scope.json'))['rows']:
 if a['id'].startswith(tuple(sys.argv[1:])):
  out=[]
  for p,n,h in a['segments']:
   f=subprocess.Popen(['zstd','-dc',p],stdout=subprocess.PIPE).stdout if p.endswith('.zst') else open(p,'rb')
   for j,l in enumerate(f,1):
    if b'"item_completed"' in l[:350]:
     z=json.loads(l)['payload']['item']
     if z.get('phase')=='final_answer':out.append((j,' '.join(r.get('text','')for r in z['content'])))
  if out:print(a['id'],out[-1][0],out[-1][1][:1250])
