import json,pathlib,re
a=json.load(open('letta.json'))
for i in range(279,288):
 r=a[i];lines=[]
 for j,x in enumerate(map(json.loads,open(r['file'])),1):
  if x['kind']not in ['user','assistant']:continue
  t=x.get('text','')
  if re.search(r'cryptograph|cryptanaly|P vs NP|ML-KEM|ECDLP|ECDH|RSA\b|sk-[\w-]{20}',t,re.I):t='[withheld]'
  lines.append(f"{len(lines)+1} L{i}.{j} {x['kind']} {t}\n")
 pathlib.Path(f'src/L{i}').write_text(''.join(lines))
 print(i,len(lines),sum(map(len,lines)))
