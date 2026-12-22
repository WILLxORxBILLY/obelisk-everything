import json,glob,collections,re
tot=set()
for f in sorted(glob.glob('sources/*.json')):
 d=json.load(open(f)).get('data')
 if d is None:continue
 r=d['results'];c=collections.Counter(v['id'].split('/')[-1][:2] for v in r)
 tot.update(v['id'].split('/abs/')[1].split('v')[0] for v in r)
 if '/q' in f:continue
 print(f,d['total'],[c[str(i)]for i in range(22,27)])
 for x in r[:8]:
  if not x['id'].split('/')[-1].startswith('26'):continue
  print(x['id'].split('/')[-1],x['title'][:88])
print('total',len(tot))
